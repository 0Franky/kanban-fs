/**
 * RAG MCP Tools Implementation
 * Tools for semantic search and codebase indexing
 */

import { z } from 'zod';
import type {
  RagConfig,
  RagQuery,
  RagSearchResponse,
  CollectionStats,
  IndexProgress,
  CollectionType,
} from '../types.js';
import {
  EmbeddingService,
  QdrantService,
  IndexingService,
  DEFAULT_EMBEDDING_CONFIGS,
} from '../services/index.js';
import type { JsonStorage } from '../storage/json-storage.js';

// ═══════════════════════════════════════════════════════════════════
// TOOL SCHEMAS (Zod)
// ═══════════════════════════════════════════════════════════════════

export const SearchCodeSchema = z.object({
  query: z.string().describe('Natural language search query'),
  collections: z.array(z.enum(['codebase', 'documentation', 'lessons'])).optional()
    .describe('Collections to search (default: all)'),
  limit: z.number().min(1).max(50).optional().describe('Max results to return (default: 10)'),
  min_score: z.number().min(0).max(1).optional().describe('Minimum similarity score (default: 0.5)'),
  filter_repos: z.array(z.string()).optional().describe('Filter by repository names'),
  filter_languages: z.array(z.string()).optional().describe('Filter by programming languages'),
  filter_tags: z.array(z.string()).optional().describe('Filter by tags'),
});

export const IndexRepositorySchema = z.object({
  repo_name: z.string().describe('Name of the repository to index'),
  repo_path: z.string().describe('Absolute path to the repository'),
  collection: z.enum(['codebase', 'documentation']).optional()
    .describe('Target collection (default: codebase)'),
  incremental: z.boolean().optional()
    .describe('Skip files that have not changed since last index (default: true)'),
  min_age_seconds: z.number().min(0).optional()
    .describe('Minimum file age in seconds before indexing (default: 0)'),
});

export const GetRagStatusSchema = z.object({});

export const GetCollectionStatsSchema = z.object({
  collection: z.enum(['codebase', 'documentation', 'lessons']).optional()
    .describe('Specific collection to get stats for'),
});

export const DeleteCollectionSchema = z.object({
  collection: z.enum(['codebase', 'documentation', 'lessons']).describe('Collection to delete'),
  repo: z.string().optional().describe('For codebase, specific repo to delete'),
});

export const GetContextForTaskSchema = z.object({
  task_prompt: z.string().describe('The task prompt to find context for'),
  repo: z.string().optional().describe('Specific repo to search'),
  limit: z.number().optional().describe('Max context items (default: 5)'),
});

// ═══════════════════════════════════════════════════════════════════
// TOOL DEFINITIONS
// ═══════════════════════════════════════════════════════════════════

export const ragToolDefinitions = [
  {
    name: 'kanban_search_code',
    description: 'Search codebase, documentation, and lessons using natural language. Returns semantically similar code chunks and documentation.',
    inputSchema: {
      type: 'object',
      properties: {
        query: { type: 'string', description: 'Natural language search query' },
        collections: {
          type: 'array',
          items: { type: 'string', enum: ['codebase', 'documentation', 'lessons'] },
          description: 'Collections to search (default: all)',
        },
        limit: { type: 'number', description: 'Max results (default: 10)' },
        min_score: { type: 'number', description: 'Min similarity score 0-1 (default: 0.5)' },
        filter_repos: { type: 'array', items: { type: 'string' }, description: 'Filter by repos' },
        filter_languages: { type: 'array', items: { type: 'string' }, description: 'Filter by languages' },
        filter_tags: { type: 'array', items: { type: 'string' }, description: 'Filter by tags' },
      },
      required: ['query'],
    },
  },
  {
    name: 'kanban_index_repository',
    description: 'Index a repository for semantic search. Processes all code files and creates embeddings. Supports incremental indexing.',
    inputSchema: {
      type: 'object',
      properties: {
        repo_name: { type: 'string', description: 'Repository name' },
        repo_path: { type: 'string', description: 'Absolute path to repository' },
        collection: { type: 'string', enum: ['codebase', 'documentation'], description: 'Target collection' },
        incremental: { type: 'boolean', description: 'Skip unchanged files (default: true)' },
        min_age_seconds: { type: 'number', description: 'Min file age in seconds before indexing (default: 0)' },
      },
      required: ['repo_name', 'repo_path'],
    },
  },
  {
    name: 'kanban_get_rag_status',
    description: 'Get RAG system status including connection to embedding service and vector database.',
    inputSchema: { type: 'object', properties: {} },
  },
  {
    name: 'kanban_get_collection_stats',
    description: 'Get statistics for indexed collections (chunk count, file count, etc.).',
    inputSchema: {
      type: 'object',
      properties: {
        collection: { type: 'string', enum: ['codebase', 'documentation', 'lessons'] },
      },
    },
  },
  {
    name: 'kanban_delete_collection',
    description: 'Delete an indexed collection or specific repository from codebase.',
    inputSchema: {
      type: 'object',
      properties: {
        collection: { type: 'string', enum: ['codebase', 'documentation', 'lessons'] },
        repo: { type: 'string', description: 'For codebase, specific repo to delete' },
      },
      required: ['collection'],
    },
  },
  {
    name: 'kanban_get_context_for_task',
    description: 'Get relevant code context for a task. Searches codebase and lessons for similar content.',
    inputSchema: {
      type: 'object',
      properties: {
        task_prompt: { type: 'string', description: 'Task prompt to find context for' },
        repo: { type: 'string', description: 'Specific repo to search' },
        limit: { type: 'number', description: 'Max context items (default: 5)' },
      },
      required: ['task_prompt'],
    },
  },
];

// ═══════════════════════════════════════════════════════════════════
// RAG TOOLS CLASS
// ═══════════════════════════════════════════════════════════════════

export class RagTools {
  private storage: JsonStorage;
  private embeddingService: EmbeddingService | null = null;
  private qdrantService: QdrantService | null = null;
  private indexingService: IndexingService | null = null;
  private config: RagConfig | null = null;

  constructor(storage: JsonStorage) {
    this.storage = storage;
  }

  /**
   * Initialize RAG services with configuration
   */
  async initialize(config?: RagConfig): Promise<void> {
    // Use provided config or load from storage
    this.config = config || await this.loadConfig();

    if (!this.config?.enabled) {
      return;
    }

    // Initialize embedding service
    this.embeddingService = new EmbeddingService(this.config.embedding);

    // Initialize Qdrant service
    this.qdrantService = new QdrantService(
      this.config.vectorDb,
      this.config.embedding.dimensions
    );

    // Initialize indexing service
    this.indexingService = new IndexingService(
      this.config.indexing,
      this.embeddingService,
      this.qdrantService
    );
  }

  /**
   * Load RAG config from storage
   */
  private async loadConfig(): Promise<RagConfig> {
    const ollamaConfig = DEFAULT_EMBEDDING_CONFIGS['ollama'];
    if (!ollamaConfig) {
      throw new Error('Default Ollama embedding config not found');
    }

    // Default config with Ollama
    return {
      enabled: true,
      embedding: ollamaConfig,
      vectorDb: {
        type: 'qdrant',
        url: 'http://localhost:6333',
      },
      indexing: {
        chunkSize: 500,
        chunkOverlap: 50,
        excludePatterns: ['node_modules', '.git', 'dist', 'build', '__pycache__', '.venv'],
        includeExtensions: ['.ts', '.tsx', '.js', '.jsx', '.py', '.dart', '.go', '.rs', '.md', '.java', '.kt'],
      },
    };
  }

  /**
   * Ensure services are initialized
   */
  private ensureInitialized(): void {
    if (!this.embeddingService || !this.qdrantService) {
      throw new Error('RAG system not initialized. Call initialize() first or enable RAG in config.');
    }
  }

  /**
   * Search code using natural language
   */
  async searchCode(input: z.infer<typeof SearchCodeSchema>): Promise<RagSearchResponse> {
    this.ensureInitialized();

    const startTime = Date.now();

    // Generate query embedding
    const queryVector = await this.embeddingService!.embed(input.query);

    // Determine collections to search
    const collections: CollectionType[] = input.collections || ['codebase', 'documentation', 'lessons'];

    // Search
    const results = await this.qdrantService!.search(queryVector, collections, {
      limit: input.limit || 10,
      minScore: input.min_score || 0.5,
      filterRepos: input.filter_repos,
      filterLanguages: input.filter_languages,
      filterTags: input.filter_tags,
    });

    return {
      query: input.query,
      results,
      totalFound: results.length,
      searchTimeMs: Date.now() - startTime,
    };
  }

  /**
   * Index a repository
   */
  async indexRepository(input: z.infer<typeof IndexRepositorySchema>): Promise<IndexProgress> {
    this.ensureInitialized();

    const collection: CollectionType = input.collection || 'codebase';

    return await this.indexingService!.indexRepository(
      input.repo_path,
      input.repo_name,
      collection,
      {
        incremental: input.incremental ?? true,
        minAgeSeconds: input.min_age_seconds ?? 0,
      }
    );
  }

  /**
   * Get the indexing service (for scheduler)
   */
  getIndexingService(): IndexingService | null {
    return this.indexingService;
  }

  /**
   * Get RAG system status
   */
  async getStatus(): Promise<{
    enabled: boolean;
    embedding: { connected: boolean; model: string; error?: string };
    vectorDb: { connected: boolean; url: string; error?: string };
  }> {
    if (!this.config?.enabled) {
      return {
        enabled: false,
        embedding: { connected: false, model: 'none' },
        vectorDb: { connected: false, url: 'none' },
      };
    }

    const embeddingStatus = this.embeddingService
      ? await this.embeddingService.testConnection()
      : { success: false, error: 'Not initialized' };

    const qdrantStatus = this.qdrantService
      ? await this.qdrantService.testConnection()
      : { success: false, error: 'Not initialized' };

    return {
      enabled: true,
      embedding: {
        connected: embeddingStatus.success,
        model: this.config.embedding.model,
        error: embeddingStatus.error,
      },
      vectorDb: {
        connected: qdrantStatus.success,
        url: this.config.vectorDb.url,
        error: qdrantStatus.error,
      },
    };
  }

  /**
   * Get collection statistics
   */
  async getCollectionStats(collection?: CollectionType): Promise<CollectionStats[]> {
    this.ensureInitialized();

    if (collection) {
      const stats = await this.qdrantService!.getStats(collection);
      return stats ? [stats] : [];
    }

    return await this.qdrantService!.getAllStats();
  }

  /**
   * Delete a collection
   */
  async deleteCollection(collection: CollectionType, repo?: string): Promise<void> {
    this.ensureInitialized();
    await this.qdrantService!.deleteCollection(collection, repo);
  }

  /**
   * Get context for a task
   */
  async getContextForTask(input: z.infer<typeof GetContextForTaskSchema>): Promise<RagSearchResponse> {
    return this.searchCode({
      query: input.task_prompt,
      collections: ['codebase', 'lessons'],
      limit: input.limit || 5,
      min_score: 0.6,
      filter_repos: input.repo ? [input.repo] : undefined,
    });
  }

  /**
   * Index lessons from storage
   */
  async indexLessons(): Promise<void> {
    this.ensureInitialized();

    const lessonsStore = await this.storage.getLessons();
    const lessons = lessonsStore.lessons;
    if (lessons.length > 0) {
      await this.indexingService!.indexLessons(lessons);
    }
  }
}
