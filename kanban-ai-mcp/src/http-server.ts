#!/usr/bin/env node
/**
 * Kanban-FS HTTP API Server
 * Exposes RAG functionality via HTTP for Flutter UI
 */

import * as http from 'http';
import { JsonStorage } from './storage/json-storage.js';
import { RagTools } from './tools/rag-tools.js';
import { SchedulerService, type SchedulerConfig } from './services/scheduler.service.js';
import type { CollectionType } from './types.js';

// ═══════════════════════════════════════════════════════════════════
// CONFIGURATION
// ═══════════════════════════════════════════════════════════════════

const PORT = parseInt(process.env['RAG_HTTP_PORT'] ?? '3333', 10);
const KANBAN_DIR = process.env['KANBAN_DIR'] ?? process.cwd() + '/.kanban-ai';

// Scheduler config from environment
const SCHEDULER_ENABLED = process.env['SCHEDULER_ENABLED'] !== 'false';
const SCHEDULER_INTERVAL = parseInt(process.env['SCHEDULER_INTERVAL_MINUTES'] ?? '5', 10);
const SCHEDULER_MIN_AGE = parseInt(process.env['SCHEDULER_MIN_FILE_AGE_SECONDS'] ?? '60', 10);

// ═══════════════════════════════════════════════════════════════════
// INITIALIZE SERVICES
// ═══════════════════════════════════════════════════════════════════

const storage = new JsonStorage(KANBAN_DIR);
const ragTools = new RagTools(storage);
let scheduler: SchedulerService | null = null;

await storage.initialize();

try {
  await ragTools.initialize();
  console.log('RAG system initialized successfully');

  // Initialize scheduler if RAG is ready
  const indexingService = ragTools.getIndexingService();
  if (indexingService) {
    // Load repos from config
    const config = await storage.getConfig();
    const repositories: Record<string, string> = {};

    if (config?.repos) {
      for (const [name, repoConfig] of Object.entries(config.repos)) {
        repositories[name] = repoConfig.path;
      }
    }

    const schedulerConfig: SchedulerConfig = {
      enabled: SCHEDULER_ENABLED && Object.keys(repositories).length > 0,
      intervalMinutes: SCHEDULER_INTERVAL,
      minFileAgeSeconds: SCHEDULER_MIN_AGE,
      repositories,
      collection: 'codebase',
    };

    scheduler = new SchedulerService(schedulerConfig, indexingService);

    if (schedulerConfig.enabled) {
      scheduler.start();
      console.log(`Scheduler started: every ${SCHEDULER_INTERVAL} min, min file age ${SCHEDULER_MIN_AGE}s`);
    } else if (Object.keys(repositories).length === 0) {
      console.log('Scheduler disabled: no repositories configured');
    } else {
      console.log('Scheduler disabled via environment');
    }
  }
} catch (error) {
  console.error('RAG system initialization failed:', error);
}

// ═══════════════════════════════════════════════════════════════════
// HTTP SERVER
// ═══════════════════════════════════════════════════════════════════

interface RequestBody {
  query?: string;
  collections?: Array<'codebase' | 'documentation' | 'lessons'>;
  limit?: number;
  min_score?: number;
  filter_repos?: string[];
  filter_languages?: string[];
  filter_tags?: string[];
  repo_name?: string;
  repo_path?: string;
  collection?: 'codebase' | 'documentation' | 'lessons';
  task_prompt?: string;
  repo?: string;
  // Indexing options
  incremental?: boolean;
  min_age_seconds?: number;
  // Scheduler options
  enabled?: boolean;
  interval_minutes?: number;
  min_file_age_seconds?: number;
  repositories?: Record<string, string>;
}

const server = http.createServer(async (req, res) => {
  // CORS headers
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type');

  if (req.method === 'OPTIONS') {
    res.writeHead(204);
    res.end();
    return;
  }

  const url = new URL(req.url ?? '/', `http://localhost:${PORT}`);
  const path = url.pathname;

  // Parse JSON body for POST requests
  let body: RequestBody = {};
  if (req.method === 'POST') {
    try {
      const chunks: Buffer[] = [];
      for await (const chunk of req) {
        chunks.push(chunk);
      }
      const rawBody = Buffer.concat(chunks).toString();
      body = rawBody ? JSON.parse(rawBody) : {};
    } catch {
      res.writeHead(400, { 'Content-Type': 'application/json' });
      res.end(JSON.stringify({ error: 'Invalid JSON' }));
      return;
    }
  }

  try {
    switch (path) {
      // ═══════════════════════════════════════════════════════════════
      // RAG ENDPOINTS
      // ═══════════════════════════════════════════════════════════════

      case '/api/rag/status': {
        const result = await ragTools.getStatus();
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(result));
        break;
      }

      case '/api/rag/search': {
        if (req.method !== 'POST' || !body.query) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST with query required' }));
          return;
        }

        const result = await ragTools.searchCode({
          query: body.query,
          collections: body.collections,
          limit: body.limit,
          min_score: body.min_score,
          filter_repos: body.filter_repos,
          filter_languages: body.filter_languages,
          filter_tags: body.filter_tags,
        });
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(result));
        break;
      }

      case '/api/rag/index': {
        if (req.method !== 'POST' || !body.repo_name || !body.repo_path) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST with repo_name and repo_path required' }));
          return;
        }

        const result = await ragTools.indexRepository({
          repo_name: body.repo_name,
          repo_path: body.repo_path,
          collection: body.collection as 'codebase' | 'documentation' | undefined,
          incremental: body.incremental,
          min_age_seconds: body.min_age_seconds,
        });
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(result));
        break;
      }

      case '/api/rag/collections': {
        const collection = url.searchParams.get('collection') as CollectionType | null;
        const result = await ragTools.getCollectionStats(collection ?? undefined);
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(result));
        break;
      }

      case '/api/rag/delete': {
        if (req.method !== 'POST' || !body.collection) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST with collection required' }));
          return;
        }

        await ragTools.deleteCollection(body.collection, body.repo);
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: true }));
        break;
      }

      case '/api/rag/context': {
        if (req.method !== 'POST' || !body.task_prompt) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST with task_prompt required' }));
          return;
        }

        const result = await ragTools.getContextForTask({
          task_prompt: body.task_prompt,
          repo: body.repo,
          limit: body.limit,
        });
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(result));
        break;
      }

      // ═══════════════════════════════════════════════════════════════
      // SCHEDULER ENDPOINTS
      // ═══════════════════════════════════════════════════════════════

      case '/api/scheduler/status': {
        if (!scheduler) {
          res.writeHead(200, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ enabled: false, running: false, message: 'Scheduler not initialized' }));
          return;
        }
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify(scheduler.getStatus()));
        break;
      }

      case '/api/scheduler/start': {
        if (req.method !== 'POST') {
          res.writeHead(405, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST required' }));
          return;
        }
        if (!scheduler) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'Scheduler not initialized' }));
          return;
        }
        scheduler.start();
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: true, status: scheduler.getStatus() }));
        break;
      }

      case '/api/scheduler/stop': {
        if (req.method !== 'POST') {
          res.writeHead(405, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST required' }));
          return;
        }
        if (!scheduler) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'Scheduler not initialized' }));
          return;
        }
        scheduler.stop();
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: true, status: scheduler.getStatus() }));
        break;
      }

      case '/api/scheduler/trigger': {
        if (req.method !== 'POST') {
          res.writeHead(405, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST required' }));
          return;
        }
        if (!scheduler) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'Scheduler not initialized' }));
          return;
        }
        const results = await scheduler.triggerNow();
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: true, results }));
        break;
      }

      case '/api/scheduler/config': {
        if (req.method !== 'POST') {
          res.writeHead(405, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST required' }));
          return;
        }
        if (!scheduler) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'Scheduler not initialized' }));
          return;
        }
        scheduler.updateConfig({
          enabled: body.enabled,
          intervalMinutes: body.interval_minutes,
          minFileAgeSeconds: body.min_file_age_seconds,
          repositories: body.repositories,
        });
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ success: true, status: scheduler.getStatus() }));
        break;
      }

      // ═══════════════════════════════════════════════════════════════
      // HEALTH CHECK
      // ═══════════════════════════════════════════════════════════════

      case '/health': {
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ status: 'ok', version: '1.0.0' }));
        break;
      }

      default:
        res.writeHead(404, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ error: 'Not found' }));
    }
  } catch (error) {
    console.error('Request error:', error);
    res.writeHead(500, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({
      error: error instanceof Error ? error.message : 'Internal server error',
    }));
  }
});

server.listen(PORT, () => {
  console.log(`Kanban-FS HTTP API Server running at http://localhost:${PORT}`);
  console.log(`Using data directory: ${KANBAN_DIR}`);
  console.log('\nRAG Endpoints:');
  console.log('  GET  /api/rag/status      - RAG system status');
  console.log('  POST /api/rag/search      - Semantic search');
  console.log('  POST /api/rag/index       - Index repository (incremental, min_age_seconds)');
  console.log('  GET  /api/rag/collections - Collection stats');
  console.log('  POST /api/rag/delete      - Delete collection');
  console.log('  POST /api/rag/context     - Get context for task');
  console.log('\nScheduler Endpoints:');
  console.log('  GET  /api/scheduler/status  - Scheduler status');
  console.log('  POST /api/scheduler/start   - Start scheduler');
  console.log('  POST /api/scheduler/stop    - Stop scheduler');
  console.log('  POST /api/scheduler/trigger - Trigger immediate index');
  console.log('  POST /api/scheduler/config  - Update scheduler config');
  console.log('\nHealth:');
  console.log('  GET  /health              - Health check');
});
