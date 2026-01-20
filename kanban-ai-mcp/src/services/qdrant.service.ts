/**
 * Qdrant Service
 * Vector database operations for RAG system
 */

import { QdrantClient } from '@qdrant/js-client-rest';
import type {
  CollectionType,
  ChunkMetadata,
  SearchResult,
  CollectionStats,
  VectorDbConfig,
} from '../types.js';

export interface UpsertPoint {
  id: string;
  vector: number[];
  payload: {
    content: string;
    metadata: ChunkMetadata;
    indexedAt: string;
  };
}

export class QdrantService {
  private client: QdrantClient;
  private dimensions: number;

  constructor(config: VectorDbConfig, dimensions: number) {
    this.client = new QdrantClient({ url: config.url });
    this.dimensions = dimensions;
  }

  /**
   * Get collection name for a given type
   */
  private getCollectionName(type: CollectionType, repo?: string): string {
    if (type === 'codebase' && repo) {
      return `codebase_${repo.replace(/[^a-zA-Z0-9]/g, '_')}`;
    }
    return type;
  }

  /**
   * Create a collection if it doesn't exist
   */
  async ensureCollection(type: CollectionType, repo?: string): Promise<void> {
    const collectionName = this.getCollectionName(type, repo);

    try {
      await this.client.getCollection(collectionName);
    } catch {
      // Collection doesn't exist, create it
      await this.client.createCollection(collectionName, {
        vectors: {
          size: this.dimensions,
          distance: 'Cosine',
        },
      });

      // Create payload indexes for filtering
      await this.client.createPayloadIndex(collectionName, {
        field_name: 'metadata.repo',
        field_schema: 'keyword',
      });
      await this.client.createPayloadIndex(collectionName, {
        field_name: 'metadata.language',
        field_schema: 'keyword',
      });
      await this.client.createPayloadIndex(collectionName, {
        field_name: 'metadata.sourceType',
        field_schema: 'keyword',
      });
      await this.client.createPayloadIndex(collectionName, {
        field_name: 'metadata.tags',
        field_schema: 'keyword',
      });
    }
  }

  /**
   * Upsert vectors into collection
   */
  async upsert(
    type: CollectionType,
    points: UpsertPoint[],
    repo?: string
  ): Promise<void> {
    const collectionName = this.getCollectionName(type, repo);
    await this.ensureCollection(type, repo);

    // Batch upsert (Qdrant handles this efficiently)
    await this.client.upsert(collectionName, {
      wait: true,
      points: points.map(p => ({
        id: p.id,
        vector: p.vector,
        payload: p.payload,
      })),
    });
  }

  /**
   * Search for similar vectors
   */
  async search(
    queryVector: number[],
    collections: CollectionType[],
    options: {
      limit?: number;
      minScore?: number;
      filterRepos?: string[];
      filterLanguages?: string[];
      filterTags?: string[];
    } = {}
  ): Promise<SearchResult[]> {
    const { limit = 10, minScore = 0.5, filterRepos, filterLanguages, filterTags } = options;
    const results: SearchResult[] = [];

    // Build filter conditions
    const mustConditions: any[] = [];
    if (filterRepos?.length) {
      mustConditions.push({
        key: 'metadata.repo',
        match: { any: filterRepos },
      });
    }
    if (filterLanguages?.length) {
      mustConditions.push({
        key: 'metadata.language',
        match: { any: filterLanguages },
      });
    }
    if (filterTags?.length) {
      mustConditions.push({
        key: 'metadata.tags',
        match: { any: filterTags },
      });
    }

    const filter = mustConditions.length > 0 ? { must: mustConditions } : undefined;

    // Search each collection
    for (const collectionType of collections) {
      try {
        // For codebase, we might have multiple collections per repo
        const collectionsToSearch: string[] = [];

        if (collectionType === 'codebase') {
          // Get all codebase collections
          const allCollections = await this.client.getCollections();
          const codebaseCollections = allCollections.collections
            .filter(c => c.name.startsWith('codebase_'))
            .map(c => c.name);

          // Filter by repo if specified
          if (filterRepos?.length) {
            collectionsToSearch.push(
              ...codebaseCollections.filter(name =>
                filterRepos.some(repo => name.includes(repo.replace(/[^a-zA-Z0-9]/g, '_')))
              )
            );
          } else {
            collectionsToSearch.push(...codebaseCollections);
          }
        } else {
          collectionsToSearch.push(collectionType);
        }

        for (const collectionName of collectionsToSearch) {
          try {
            const searchResult = await this.client.search(collectionName, {
              vector: queryVector,
              limit,
              filter,
              with_payload: true,
              score_threshold: minScore,
            });

            for (const hit of searchResult) {
              const payload = hit.payload as {
                content: string;
                metadata: ChunkMetadata;
              };

              results.push({
                id: String(hit.id),
                score: hit.score,
                content: payload.content,
                metadata: payload.metadata,
              });
            }
          } catch {
            // Collection might not exist, skip
          }
        }
      } catch {
        // Collection type doesn't exist, skip
      }
    }

    // Sort by score and return top results
    return results.sort((a, b) => b.score - a.score).slice(0, limit);
  }

  /**
   * Get the lastModified timestamp for a file from the index
   * Returns null if the file is not indexed
   */
  async getFileLastModified(
    type: CollectionType,
    repo: string,
    filePath: string
  ): Promise<string | null> {
    const collectionName = this.getCollectionName(type, repo);

    try {
      const result = await this.client.scroll(collectionName, {
        limit: 1,
        filter: {
          must: [
            { key: 'metadata.repo', match: { value: repo } },
            { key: 'metadata.filePath', match: { value: filePath } },
          ],
        },
        with_payload: ['metadata.lastModified'],
      });

      if (result.points.length > 0 && result.points[0]) {
        const payload = result.points[0].payload as {
          metadata?: { lastModified?: string }
        };
        return payload.metadata?.lastModified ?? null;
      }
      return null;
    } catch {
      return null;
    }
  }

  /**
   * Delete all vectors for a file
   */
  async deleteByFile(
    type: CollectionType,
    repo: string,
    filePath: string
  ): Promise<void> {
    const collectionName = this.getCollectionName(type, repo);

    try {
      await this.client.delete(collectionName, {
        filter: {
          must: [
            { key: 'metadata.repo', match: { value: repo } },
            { key: 'metadata.filePath', match: { value: filePath } },
          ],
        },
      });
    } catch {
      // Collection might not exist
    }
  }

  /**
   * Delete entire collection
   */
  async deleteCollection(type: CollectionType, repo?: string): Promise<void> {
    const collectionName = this.getCollectionName(type, repo);
    try {
      await this.client.deleteCollection(collectionName);
    } catch {
      // Collection might not exist
    }
  }

  /**
   * Get collection statistics
   */
  async getStats(type: CollectionType, repo?: string): Promise<CollectionStats | null> {
    const collectionName = this.getCollectionName(type, repo);

    try {
      const info = await this.client.getCollection(collectionName);

      // Get unique repos count
      const repoScroll = await this.client.scroll(collectionName, {
        limit: 1,
        with_payload: ['metadata.repo'],
      });

      const repos = new Set<string>();
      const files = new Set<string>();

      // This is a simplified count - for large collections you'd use aggregations
      let offset: string | number | Record<string, unknown> | null | undefined = undefined;
      do {
        const result = await this.client.scroll(collectionName, {
          limit: 100,
          offset,
          with_payload: ['metadata.repo', 'metadata.filePath'],
        });

        for (const point of result.points) {
          const payload = point.payload as { metadata?: { repo?: string; filePath?: string } };
          if (payload.metadata?.repo) repos.add(payload.metadata.repo);
          if (payload.metadata?.filePath) files.add(payload.metadata.filePath);
        }

        offset = result.next_page_offset;
      } while (offset);

      return {
        collection: type,
        chunkCount: info.points_count ?? 0,
        fileCount: files.size,
        repoCount: repos.size,
      };
    } catch {
      return null;
    }
  }

  /**
   * Get all collection stats
   */
  async getAllStats(): Promise<CollectionStats[]> {
    const stats: CollectionStats[] = [];
    const collections = await this.client.getCollections();

    for (const collection of collections.collections) {
      try {
        const info = await this.client.getCollection(collection.name);

        // Determine collection type
        let type: CollectionType = 'codebase';
        if (collection.name === 'documentation') type = 'documentation';
        else if (collection.name === 'lessons') type = 'lessons';

        stats.push({
          collection: type,
          chunkCount: info.points_count ?? 0,
          fileCount: 0, // Would need to aggregate
          repoCount: 0, // Would need to aggregate
        });
      } catch {
        // Skip collections we can't access
      }
    }

    return stats;
  }

  /**
   * Test connection to Qdrant
   */
  async testConnection(): Promise<{ success: boolean; error?: string }> {
    try {
      await this.client.getCollections();
      return { success: true };
    } catch (error) {
      return {
        success: false,
        error: error instanceof Error ? error.message : 'Unknown error',
      };
    }
  }
}
