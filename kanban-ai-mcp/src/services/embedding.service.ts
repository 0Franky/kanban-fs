/**
 * Embedding Service
 * Uses OpenAI SDK with configurable baseURL to support multiple providers:
 * - Ollama (local)
 * - OpenAI API (cloud)
 * - LM Studio (local)
 * - Any OpenAI-compatible endpoint
 */

import OpenAI from 'openai';
import type { EmbeddingConfig } from '../types.js';

export class EmbeddingService {
  private client: OpenAI;
  private config: EmbeddingConfig;

  constructor(config: EmbeddingConfig) {
    this.config = config;
    this.client = new OpenAI({
      apiKey: config.apiKey || 'ollama', // Ollama doesn't require a key
      baseURL: config.baseUrl,
    });
  }

  /**
   * Generate embeddings for a single text
   */
  async embed(text: string): Promise<number[]> {
    const response = await this.client.embeddings.create({
      model: this.config.model,
      input: text,
    });
    const firstResult = response.data[0];
    if (!firstResult) {
      throw new Error('No embedding returned from service');
    }
    return firstResult.embedding;
  }

  /**
   * Generate embeddings for multiple texts (batch)
   */
  async embedBatch(texts: string[]): Promise<number[][]> {
    if (texts.length === 0) return [];

    // Ollama doesn't support batch embeddings well, so we process one by one
    if (this.config.provider === 'ollama') {
      const embeddings: number[][] = [];
      for (const text of texts) {
        const embedding = await this.embed(text);
        embeddings.push(embedding);
      }
      return embeddings;
    }

    // For OpenAI and others that support batch
    const response = await this.client.embeddings.create({
      model: this.config.model,
      input: texts,
    });
    return response.data.map(d => d.embedding);
  }

  /**
   * Get the dimension of embeddings for this model
   */
  getDimensions(): number {
    return this.config.dimensions;
  }

  /**
   * Get the model name
   */
  getModel(): string {
    return this.config.model;
  }

  /**
   * Test connection to the embedding service
   */
  async testConnection(): Promise<{ success: boolean; error?: string }> {
    try {
      await this.embed('test');
      return { success: true };
    } catch (error) {
      return {
        success: false,
        error: error instanceof Error ? error.message : 'Unknown error',
      };
    }
  }
}

/**
 * Default configurations for common providers
 */
export const DEFAULT_EMBEDDING_CONFIGS: Record<string, EmbeddingConfig> = {
  ollama: {
    provider: 'ollama',
    baseUrl: 'http://localhost:11434/v1',
    model: 'nomic-embed-text',
    dimensions: 768,
  },
  openai: {
    provider: 'openai',
    baseUrl: 'https://api.openai.com/v1',
    model: 'text-embedding-3-small',
    dimensions: 1536,
  },
  lmstudio: {
    provider: 'lmstudio',
    baseUrl: 'http://localhost:1234/v1',
    model: 'nomic-embed-text-v1.5',
    dimensions: 768,
  },
};
