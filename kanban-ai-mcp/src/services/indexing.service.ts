/**
 * Indexing Service
 * Handles file discovery, chunking, and indexing for RAG
 */

import * as fs from 'fs/promises';
import * as path from 'path';
import { createHash } from 'crypto';
import type {
  IndexingConfig,
  ChunkMetadata,
  SourceType,
  CollectionType,
  IndexProgress,
} from '../types.js';
import { EmbeddingService } from './embedding.service.js';
import { QdrantService, type UpsertPoint } from './qdrant.service.js';

export interface IndexableFile {
  path: string;
  relativePath: string;
  content: string;
  sourceType: SourceType;
  language?: string;
  lastModified: string;
}

export interface IndexOptions {
  /** Enable incremental indexing - skip files that haven't changed */
  incremental?: boolean;
  /** Minimum age in seconds before a file is eligible for indexing (avoid indexing files being edited) */
  minAgeSeconds?: number;
}

export class IndexingService {
  private config: IndexingConfig;
  private embeddingService: EmbeddingService;
  private qdrantService: QdrantService;
  private progressCallback?: (progress: IndexProgress) => void;

  constructor(
    config: IndexingConfig,
    embeddingService: EmbeddingService,
    qdrantService: QdrantService
  ) {
    this.config = config;
    this.embeddingService = embeddingService;
    this.qdrantService = qdrantService;
  }

  /**
   * Set progress callback
   */
  onProgress(callback: (progress: IndexProgress) => void): void {
    this.progressCallback = callback;
  }

  /**
   * Index a repository
   * @param repoPath - Path to the repository
   * @param repoName - Name of the repository
   * @param collection - Collection type (default: 'codebase')
   * @param options - Indexing options (incremental, minAgeSeconds)
   */
  async indexRepository(
    repoPath: string,
    repoName: string,
    collection: CollectionType = 'codebase',
    options: IndexOptions = {}
  ): Promise<IndexProgress> {
    const { incremental = true, minAgeSeconds = 0 } = options;
    const now = Date.now();

    const progress: IndexProgress = {
      repo: repoName,
      totalFiles: 0,
      processedFiles: 0,
      skippedFiles: 0,
      status: 'indexing',
    };

    try {
      // Discover files
      const files = await this.discoverFiles(repoPath);
      progress.totalFiles = files.length;
      this.progressCallback?.(progress);

      // Process files in batches
      const batchSize = 10;
      for (let i = 0; i < files.length; i += batchSize) {
        const batch = files.slice(i, i + batchSize);

        for (const file of batch) {
          progress.currentFile = file.relativePath;
          this.progressCallback?.(progress);

          try {
            // Check if file is too recent (still being edited)
            if (minAgeSeconds > 0) {
              const fileAge = (now - new Date(file.lastModified).getTime()) / 1000;
              if (fileAge < minAgeSeconds) {
                progress.skippedFiles++;
                continue;
              }
            }

            // Check if file needs re-indexing (incremental mode)
            if (incremental) {
              const indexedLastModified = await this.qdrantService.getFileLastModified(
                collection,
                repoName,
                file.relativePath
              );

              if (indexedLastModified === file.lastModified) {
                // File hasn't changed, skip
                progress.skippedFiles++;
                continue;
              }
            }

            await this.indexFile(file, repoName, collection);
            progress.processedFiles++;
          } catch (error) {
            console.error(`Error indexing ${file.relativePath}:`, error);
          }

          this.progressCallback?.(progress);
        }
      }

      progress.status = 'completed';
      progress.currentFile = undefined;
      this.progressCallback?.(progress);

      return progress;
    } catch (error) {
      progress.status = 'error';
      progress.error = error instanceof Error ? error.message : 'Unknown error';
      this.progressCallback?.(progress);
      return progress;
    }
  }

  /**
   * Discover indexable files in a directory
   */
  private async discoverFiles(dirPath: string): Promise<IndexableFile[]> {
    const files: IndexableFile[] = [];
    await this.walkDirectory(dirPath, dirPath, files);
    return files;
  }

  /**
   * Recursively walk directory
   */
  private async walkDirectory(
    basePath: string,
    currentPath: string,
    files: IndexableFile[]
  ): Promise<void> {
    const entries = await fs.readdir(currentPath, { withFileTypes: true });

    for (const entry of entries) {
      const fullPath = path.join(currentPath, entry.name);
      const relativePath = path.relative(basePath, fullPath);

      // Check exclude patterns
      if (this.shouldExclude(relativePath)) {
        continue;
      }

      if (entry.isDirectory()) {
        await this.walkDirectory(basePath, fullPath, files);
      } else if (entry.isFile()) {
        const ext = path.extname(entry.name).toLowerCase();

        if (this.config.includeExtensions.includes(ext)) {
          try {
            const content = await fs.readFile(fullPath, 'utf-8');
            const stats = await fs.stat(fullPath);

            files.push({
              path: fullPath,
              relativePath,
              content,
              sourceType: this.getSourceType(ext),
              language: this.getLanguage(ext),
              lastModified: stats.mtime.toISOString(),
            });
          } catch {
            // Skip files that can't be read
          }
        }
      }
    }
  }

  /**
   * Check if path should be excluded
   */
  private shouldExclude(relativePath: string): boolean {
    const normalizedPath = relativePath.replace(/\\/g, '/');
    return this.config.excludePatterns.some(pattern => {
      if (pattern.includes('*')) {
        // Simple glob matching
        const regex = new RegExp(pattern.replace(/\*/g, '.*'));
        return regex.test(normalizedPath);
      }
      return normalizedPath.includes(pattern);
    });
  }

  /**
   * Get source type from file extension
   */
  private getSourceType(ext: string): SourceType {
    switch (ext) {
      case '.md':
      case '.mdx':
        return 'markdown';
      case '.json':
        return 'json';
      case '.yaml':
      case '.yml':
        return 'yaml';
      case '.txt':
        return 'text';
      default:
        return 'code';
    }
  }

  /**
   * Get language from file extension
   */
  private getLanguage(ext: string): string | undefined {
    const languageMap: Record<string, string> = {
      '.ts': 'typescript',
      '.tsx': 'typescript',
      '.js': 'javascript',
      '.jsx': 'javascript',
      '.py': 'python',
      '.dart': 'dart',
      '.go': 'go',
      '.rs': 'rust',
      '.java': 'java',
      '.kt': 'kotlin',
      '.swift': 'swift',
      '.c': 'c',
      '.cpp': 'cpp',
      '.h': 'c',
      '.hpp': 'cpp',
      '.cs': 'csharp',
      '.rb': 'ruby',
      '.php': 'php',
      '.sql': 'sql',
      '.sh': 'bash',
      '.bash': 'bash',
      '.zsh': 'zsh',
      '.ps1': 'powershell',
      '.vue': 'vue',
      '.svelte': 'svelte',
    };
    return languageMap[ext];
  }

  /**
   * Index a single file
   */
  private async indexFile(
    file: IndexableFile,
    repoName: string,
    collection: CollectionType
  ): Promise<void> {
    // Delete existing vectors for this file
    await this.qdrantService.deleteByFile(collection, repoName, file.relativePath);

    // Chunk the content
    const chunks = this.chunkContent(file.content, file.sourceType);

    // Create points for upsert
    const points: UpsertPoint[] = [];

    for (const [i, chunk] of chunks.entries()) {
      const chunkId = this.generateChunkId(repoName, file.relativePath, i);

      // Generate embedding
      const vector = await this.embeddingService.embed(chunk.content);

      const metadata: ChunkMetadata = {
        repo: repoName,
        filePath: file.relativePath,
        sourceType: file.sourceType,
        language: file.language,
        lineStart: chunk.lineStart,
        lineEnd: chunk.lineEnd,
        lastModified: file.lastModified,
        tags: [],
      };

      points.push({
        id: chunkId,
        vector,
        payload: {
          content: chunk.content,
          metadata,
          indexedAt: new Date().toISOString(),
        },
      });
    }

    // Upsert to Qdrant
    if (points.length > 0) {
      await this.qdrantService.upsert(collection, points, repoName);
    }
  }

  /**
   * Chunk content based on source type
   */
  private chunkContent(
    content: string,
    sourceType: SourceType
  ): Array<{ content: string; lineStart: number; lineEnd: number }> {
    const chunks: Array<{ content: string; lineStart: number; lineEnd: number }> = [];
    const lines = content.split('\n');

    let currentChunk = '';
    let chunkStartLine = 1;
    let currentLine = 1;

    for (const line of lines) {
      const potentialChunk = currentChunk + (currentChunk ? '\n' : '') + line;

      if (potentialChunk.length > this.config.chunkSize && currentChunk) {
        // Save current chunk
        chunks.push({
          content: currentChunk,
          lineStart: chunkStartLine,
          lineEnd: currentLine - 1,
        });

        // Start new chunk with overlap
        const overlapLines = this.getOverlapLines(currentChunk);
        currentChunk = overlapLines + (overlapLines ? '\n' : '') + line;
        chunkStartLine = Math.max(1, currentLine - this.countLines(overlapLines));
      } else {
        currentChunk = potentialChunk;
      }

      currentLine++;
    }

    // Add remaining content
    if (currentChunk.trim()) {
      chunks.push({
        content: currentChunk,
        lineStart: chunkStartLine,
        lineEnd: currentLine - 1,
      });
    }

    return chunks;
  }

  /**
   * Get overlap content from chunk
   */
  private getOverlapLines(chunk: string): string {
    const lines = chunk.split('\n');
    const overlapLineCount = Math.ceil(this.config.chunkOverlap / 50); // Approximate lines
    return lines.slice(-overlapLineCount).join('\n');
  }

  /**
   * Count lines in text
   */
  private countLines(text: string): number {
    return text.split('\n').length;
  }

  /**
   * Generate unique chunk ID (UUID format for Qdrant compatibility)
   */
  private generateChunkId(repo: string, filePath: string, chunkIndex: number): string {
    const hash = createHash('sha256')
      .update(`${repo}:${filePath}:${chunkIndex}`)
      .digest('hex')
      .substring(0, 32);
    // Format as UUID: xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
    return `${hash.slice(0, 8)}-${hash.slice(8, 12)}-${hash.slice(12, 16)}-${hash.slice(16, 20)}-${hash.slice(20, 32)}`;
  }

  /**
   * Generate UUID from string (for Qdrant compatibility)
   */
  private stringToUuid(input: string): string {
    const hash = createHash('sha256')
      .update(input)
      .digest('hex')
      .substring(0, 32);
    return `${hash.slice(0, 8)}-${hash.slice(8, 12)}-${hash.slice(12, 16)}-${hash.slice(16, 20)}-${hash.slice(20, 32)}`;
  }

  /**
   * Index lessons from lessons store
   */
  async indexLessons(lessons: Array<{ id: string; problem: string; solution: string; tags: string[] }>): Promise<void> {
    const points: UpsertPoint[] = [];

    for (const lesson of lessons) {
      const content = `Problem: ${lesson.problem}\n\nSolution: ${lesson.solution}`;
      const vector = await this.embeddingService.embed(content);

      const metadata: ChunkMetadata = {
        repo: 'lessons',
        filePath: lesson.id,
        sourceType: 'text',
        tags: lesson.tags,
      };

      points.push({
        id: this.stringToUuid(`lesson_${lesson.id}`),
        vector,
        payload: {
          content,
          metadata,
          indexedAt: new Date().toISOString(),
        },
      });
    }

    if (points.length > 0) {
      await this.qdrantService.upsert('lessons', points);
    }
  }
}
