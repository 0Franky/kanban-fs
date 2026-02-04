/**
 * Services Index
 * Export all services for RAG system, terminal, and logging
 */

export { EmbeddingService, DEFAULT_EMBEDDING_CONFIGS } from './embedding.service.js';
export { QdrantService, type UpsertPoint } from './qdrant.service.js';
export { IndexingService, type IndexableFile, type IndexOptions } from './indexing.service.js';
export { SchedulerService, type SchedulerConfig, type SchedulerStatus } from './scheduler.service.js';
export { TerminalService, terminalService, type TerminalCallbacks } from './terminal.service.js';

// Logging
export {
  initLogger,
  getLogger,
  log,
  ScopedLogger,
  type LogLevel,
  type LoggerConfig,
} from './logger.service.js';
