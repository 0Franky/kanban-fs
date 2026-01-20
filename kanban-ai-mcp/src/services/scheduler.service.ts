/**
 * Scheduler Service
 * Handles automatic background indexing with configurable intervals
 */

import type { CollectionType } from '../types.js';
import { IndexingService, type IndexOptions } from './indexing.service.js';

export interface SchedulerConfig {
  /** Enable the scheduler */
  enabled: boolean;
  /** Interval in minutes between index runs */
  intervalMinutes: number;
  /** Minimum file age in seconds before indexing (avoid files being edited) */
  minFileAgeSeconds: number;
  /** Repositories to index: { repoName: repoPath } */
  repositories: Record<string, string>;
  /** Collection type for indexing */
  collection: CollectionType;
}

export interface SchedulerStatus {
  enabled: boolean;
  running: boolean;      // Scheduler timer is active (intervalId set)
  indexing: boolean;     // Currently indexing files
  lastRun?: string;
  nextRun?: string;
  lastResults?: {
    repo: string;
    totalFiles: number;
    processedFiles: number;
    skippedFiles: number;
    durationMs: number;
  }[];
}

export class SchedulerService {
  private config: SchedulerConfig;
  private indexingService: IndexingService;
  private intervalId: NodeJS.Timeout | null = null;
  private isRunning = false;
  private lastRun?: Date;
  private lastResults?: SchedulerStatus['lastResults'];

  constructor(config: SchedulerConfig, indexingService: IndexingService) {
    this.config = config;
    this.indexingService = indexingService;
  }

  /**
   * Start the scheduler
   */
  start(): void {
    if (this.intervalId) {
      console.log('[Scheduler] Already running');
      return;
    }

    if (!this.config.enabled) {
      console.log('[Scheduler] Disabled in config');
      return;
    }

    const intervalMs = this.config.intervalMinutes * 60 * 1000;

    console.log(`[Scheduler] Starting with ${this.config.intervalMinutes} minute interval`);
    console.log(`[Scheduler] Min file age: ${this.config.minFileAgeSeconds} seconds`);
    console.log(`[Scheduler] Repositories: ${Object.keys(this.config.repositories).join(', ')}`);

    // Run immediately on start
    this.runIndexing();

    // Then run on interval
    this.intervalId = setInterval(() => {
      this.runIndexing();
    }, intervalMs);
  }

  /**
   * Stop the scheduler
   */
  stop(): void {
    if (this.intervalId) {
      clearInterval(this.intervalId);
      this.intervalId = null;
      console.log('[Scheduler] Stopped');
    }
  }

  /**
   * Update configuration
   */
  updateConfig(config: Partial<SchedulerConfig>): void {
    const wasRunning = this.intervalId !== null;

    if (wasRunning) {
      this.stop();
    }

    this.config = { ...this.config, ...config };

    if (wasRunning && this.config.enabled) {
      this.start();
    }
  }

  /**
   * Get scheduler status
   */
  getStatus(): SchedulerStatus {
    const nextRun = this.lastRun && this.intervalId
      ? new Date(this.lastRun.getTime() + this.config.intervalMinutes * 60 * 1000)
      : undefined;

    return {
      enabled: this.config.enabled,
      running: this.intervalId !== null,  // Timer is active
      indexing: this.isRunning,            // Currently indexing
      lastRun: this.lastRun?.toISOString(),
      nextRun: nextRun?.toISOString(),
      lastResults: this.lastResults,
    };
  }

  /**
   * Manually trigger indexing
   */
  async triggerNow(): Promise<SchedulerStatus['lastResults']> {
    return this.runIndexing();
  }

  /**
   * Run indexing for all repositories
   */
  private async runIndexing(): Promise<SchedulerStatus['lastResults']> {
    if (this.isRunning) {
      console.log('[Scheduler] Already running, skipping');
      return this.lastResults || [];
    }

    this.isRunning = true;
    this.lastRun = new Date();
    const results: SchedulerStatus['lastResults'] = [];

    console.log(`[Scheduler] Starting incremental index at ${this.lastRun.toISOString()}`);

    const options: IndexOptions = {
      incremental: true,
      minAgeSeconds: this.config.minFileAgeSeconds,
    };

    for (const [repoName, repoPath] of Object.entries(this.config.repositories)) {
      const startTime = Date.now();

      try {
        console.log(`[Scheduler] Indexing ${repoName}...`);

        const progress = await this.indexingService.indexRepository(
          repoPath,
          repoName,
          this.config.collection,
          options
        );

        const durationMs = Date.now() - startTime;

        results.push({
          repo: repoName,
          totalFiles: progress.totalFiles,
          processedFiles: progress.processedFiles,
          skippedFiles: progress.skippedFiles,
          durationMs,
        });

        console.log(
          `[Scheduler] ${repoName}: ${progress.processedFiles} indexed, ` +
          `${progress.skippedFiles} skipped, ${durationMs}ms`
        );
      } catch (error) {
        console.error(`[Scheduler] Error indexing ${repoName}:`, error);
        results.push({
          repo: repoName,
          totalFiles: 0,
          processedFiles: 0,
          skippedFiles: 0,
          durationMs: Date.now() - startTime,
        });
      }
    }

    this.lastResults = results;
    this.isRunning = false;

    const totalProcessed = results.reduce((sum, r) => sum + r.processedFiles, 0);
    const totalSkipped = results.reduce((sum, r) => sum + r.skippedFiles, 0);
    console.log(`[Scheduler] Completed: ${totalProcessed} indexed, ${totalSkipped} skipped`);

    return results;
  }
}
