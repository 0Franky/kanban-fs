#!/usr/bin/env node
/**
 * Kanban-FS HTTP API Server
 * Exposes RAG functionality and Terminal streaming via HTTP/WebSocket for Flutter UI
 */

import * as http from 'http';
import { spawn, exec } from 'child_process';
import { promisify } from 'util';
import { WebSocketServer, WebSocket } from 'ws';
import { JsonStorage } from './storage/json-storage.js';
import { RagTools } from './tools/rag-tools.js';
import { SchedulerService, type SchedulerConfig, initLogger, log, terminalService } from './services/index.js';
import type {
  CollectionType,
  TerminalConfig,
  TerminalMessage,
  TerminalStartRequest,
  TerminalInputMessage,
  TerminalResizeMessage,
  TerminalKillMessage,
  TerminalOutputMessage,
  TerminalStartedMessage,
  TerminalExitMessage,
  TerminalErrorMessage,
} from './types.js';

const execAsync = promisify(exec);

// ═══════════════════════════════════════════════════════════════════
// CONFIGURATION
// ═══════════════════════════════════════════════════════════════════

const PORT = parseInt(process.env['RAG_HTTP_PORT'] ?? '3333', 10);
const KANBAN_DIR = process.env['KANBAN_DIR'] ?? process.cwd() + '/.kanban-ai';
const LOG_LEVEL = (process.env['LOG_LEVEL'] ?? 'info') as 'trace' | 'debug' | 'info' | 'warn' | 'error' | 'fatal';

// Scheduler config from environment
const SCHEDULER_ENABLED = process.env['SCHEDULER_ENABLED'] !== 'false';
const SCHEDULER_INTERVAL = parseInt(process.env['SCHEDULER_INTERVAL_MINUTES'] ?? '5', 10);
const SCHEDULER_MIN_AGE = parseInt(process.env['SCHEDULER_MIN_FILE_AGE_SECONDS'] ?? '60', 10);

// ═══════════════════════════════════════════════════════════════════
// INITIALIZE LOGGING
// ═══════════════════════════════════════════════════════════════════

const logger = initLogger({
  level: LOG_LEVEL,
  pretty: process.env['NODE_ENV'] !== 'production',
  logDir: KANBAN_DIR + '/logs',
  name: 'kanban-http',
});

const httpLog = log('HTTP');
const ragLog = log('RAG');
const schedulerLog = log('Scheduler');
const wsLog = log('WebSocket');

// ═══════════════════════════════════════════════════════════════════
// INITIALIZE SERVICES
// ═══════════════════════════════════════════════════════════════════

const storage = new JsonStorage(KANBAN_DIR);
const ragTools = new RagTools(storage);
let scheduler: SchedulerService | null = null;

await storage.initialize();

try {
  await ragTools.initialize();
  ragLog.info('RAG system initialized successfully');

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
      schedulerLog.info('Scheduler started', {
        intervalMinutes: SCHEDULER_INTERVAL,
        minFileAgeSeconds: SCHEDULER_MIN_AGE,
        repoCount: Object.keys(repositories).length,
      });
    } else if (Object.keys(repositories).length === 0) {
      schedulerLog.info('Scheduler disabled: no repositories configured');
    } else {
      schedulerLog.info('Scheduler disabled via environment');
    }
  }
} catch (error) {
  ragLog.error('RAG system initialization failed', error);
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
  // Claude proxy options
  prompt?: string;
  continue_session?: boolean;
  session_id?: string;
  timeout?: number;
  working_directory?: string;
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
      // DIAGNOSTIC ENDPOINTS (for testing Claude CLI)
      // ═══════════════════════════════════════════════════════════════

      case '/api/diagnostic/claude': {
        const isWindows = process.platform === 'win32';
        const results: Record<string, { success: boolean; exitCode?: number | string; stdout?: string; stderr?: string; error?: string; duration?: number }> = {};

        // Detect environment
        results['0_environment'] = {
          success: true,
          stdout: JSON.stringify({
            platform: process.platform,
            isWindows,
            cwd: process.cwd(),
            shell: process.env['SHELL'] || process.env['ComSpec'] || 'unknown',
          })
        };

        // Test 1: node --version (control - should always work)
        try {
          const start = Date.now();
          const { stdout, stderr } = await execAsync('node --version', { timeout: 10000, shell: isWindows ? 'cmd.exe' : '/bin/sh' });
          results['1_node_control'] = { success: true, exitCode: 0, stdout: stdout.trim(), stderr: stderr.trim(), duration: Date.now() - start };
        } catch (e: unknown) {
          const err = e as { code?: number | string; stdout?: string; stderr?: string; message?: string };
          results['1_node_control'] = { success: false, exitCode: err.code, error: err.message };
        }

        // Test 2: npx claude --version (cross-platform)
        try {
          const start = Date.now();
          const { stdout, stderr } = await execAsync('npx @anthropic-ai/claude-code --version', { timeout: 60000, shell: isWindows ? 'cmd.exe' : '/bin/sh' });
          results['2_npx_claude'] = { success: true, exitCode: 0, stdout: stdout.trim(), stderr: stderr.trim(), duration: Date.now() - start };
        } catch (e: unknown) {
          const err = e as { code?: number | string; stdout?: string; stderr?: string; message?: string };
          results['2_npx_claude'] = { success: false, exitCode: err.code, stdout: err.stdout?.substring(0, 300), stderr: err.stderr?.substring(0, 300), error: err.message?.substring(0, 300) };
        }

        // Test 3: Docker check
        try {
          const start = Date.now();
          const { stdout } = await execAsync('docker --version', { timeout: 10000 });
          results['3_docker'] = { success: true, exitCode: 0, stdout: stdout.trim(), duration: Date.now() - start };
        } catch (e: unknown) {
          const err = e as { message?: string };
          results['3_docker'] = { success: false, error: err.message };
        }

        // Test 4: Check if claude is installed via npm globally
        try {
          const start = Date.now();
          const cmd = isWindows ? 'where claude' : 'which claude';
          const { stdout } = await execAsync(cmd, { timeout: 10000 });
          results['4_claude_installed'] = { success: true, exitCode: 0, stdout: stdout.trim(), duration: Date.now() - start };
        } catch (e: unknown) {
          const err = e as { message?: string };
          results['4_claude_installed'] = { success: false, error: 'claude not found in PATH' };
        }

        // Test 5: If on Linux, try wsl interop to Windows
        if (!isWindows) {
          try {
            const start = Date.now();
            // Try to call Windows claude.exe from WSL
            const { stdout, stderr } = await execAsync('/mnt/c/Users/frhae/.local/bin/claude.exe --version 2>&1 || cmd.exe /c "C:\\Users\\frhae\\.local\\bin\\claude.exe --version"', { timeout: 30000 });
            results['5_wsl_claude'] = { success: true, exitCode: 0, stdout: stdout.trim(), stderr: stderr.trim(), duration: Date.now() - start };
          } catch (e: unknown) {
            const err = e as { code?: number | string; stdout?: string; stderr?: string; message?: string };
            results['5_wsl_claude'] = { success: false, exitCode: err.code, error: 'WSL interop not available or claude.exe not found' };
          }
        }

        // Test 6: Try docker run with node (as a proxy to test if we could run Claude in container)
        try {
          const start = Date.now();
          const { stdout, stderr } = await execAsync('docker run --rm node:20-slim node --version', { timeout: 60000 });
          results['6_docker_node'] = { success: true, exitCode: 0, stdout: stdout.trim(), stderr: stderr.trim(), duration: Date.now() - start };
        } catch (e: unknown) {
          const err = e as { code?: number | string; stdout?: string; stderr?: string; message?: string };
          results['6_docker_node'] = { success: false, exitCode: err.code, error: err.message?.substring(0, 200) };
        }

        // Test 7: Check npm global packages
        try {
          const start = Date.now();
          const { stdout } = await execAsync('npm list -g --depth=0 2>/dev/null | grep -i claude || echo "No claude package"', { timeout: 15000 });
          results['7_npm_global'] = { success: true, stdout: stdout.trim(), duration: Date.now() - start };
        } catch (e: unknown) {
          const err = e as { stdout?: string; message?: string };
          results['7_npm_global'] = { success: false, stdout: err.stdout, error: err.message };
        }

        // Test 8: Actual Claude prompt test
        if (results['4_claude_installed']?.success || results['2_npx_claude']?.success) {
          try {
            const start = Date.now();
            const claudeCmd = results['4_claude_installed']?.success ? 'claude' : 'npx @anthropic-ai/claude-code';
            const { stdout, stderr } = await execAsync(`${claudeCmd} -p "respond with exactly: BACKEND_TEST_OK" --no-input`, { timeout: 120000 });
            results['8_claude_prompt_test'] = {
              success: stdout.includes('BACKEND_TEST_OK') || stdout.length > 0,
              exitCode: 0,
              stdout: stdout.trim().substring(0, 500),
              stderr: stderr.trim().substring(0, 200),
              duration: Date.now() - start
            };
          } catch (e: unknown) {
            const err = e as { code?: number | string; stdout?: string; stderr?: string; message?: string };
            results['8_claude_prompt_test'] = { success: false, exitCode: err.code, stdout: err.stdout?.substring(0, 500), stderr: err.stderr?.substring(0, 200), error: err.message?.substring(0, 300) };
          }
        }

        const summary = {
          passed: Object.values(results).filter(r => r.success).length,
          failed: Object.values(results).filter(r => !r.success).length,
          total: Object.keys(results).length,
        };

        // Recommendations based on results
        const recommendations: string[] = [];
        if (results['3_docker']?.success) {
          recommendations.push('Docker available - could run Claude in container');
        }
        if (results['2_npx_claude']?.success) {
          recommendations.push('npx claude works - use this for cross-platform');
        }
        if (!isWindows && !results['5_wsl_claude']?.success) {
          recommendations.push('Backend runs on Linux - restart with Windows node for direct claude.exe access');
        }

        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({
          timestamp: new Date().toISOString(),
          platform: process.platform,
          results,
          summary,
          recommendations,
        }, null, 2));
        break;
      }

      // ═══════════════════════════════════════════════════════════════
      // CLAUDE CLI PROXY ENDPOINTS
      // ═══════════════════════════════════════════════════════════════

      case '/api/claude/prompt': {
        if (req.method !== 'POST' || !body.prompt) {
          res.writeHead(400, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: 'POST with prompt required' }));
          return;
        }

        try {
          const start = Date.now();
          // Build command args: -p for print mode (non-interactive)
          const args: string[] = ['-p'];

          // Add --continue flag to maintain session (unless explicitly disabled)
          if (body.continue_session !== false) {
            args.push('--continue');
          }

          // Add --resume if session ID provided
          if (body.session_id) {
            args.push('--resume', body.session_id);
          }

          // The prompt goes at the end
          args.push(body.prompt);

          // Build command string with proper escaping
          const cmd = `claude ${args.map(a => a.startsWith('-') ? a : `"${a.replace(/"/g, '\\"')}"`).join(' ')}`;
          httpLog.debug('Executing Claude command', { cmd: cmd.substring(0, 200) });

          const { stdout, stderr } = await execAsync(cmd, {
            timeout: body.timeout || 300000,  // 5 min default
            cwd: body.working_directory || process.cwd(),
            maxBuffer: 10 * 1024 * 1024,  // 10MB buffer for large responses
          });

          res.writeHead(200, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({
            success: true,
            response: stdout.trim(),
            stderr: stderr.trim(),
            duration: Date.now() - start,
          }));
        } catch (e: unknown) {
          const err = e as { code?: number | string; stdout?: string; stderr?: string; message?: string };
          httpLog.error('Claude command failed', err);
          res.writeHead(500, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({
            success: false,
            error: err.message,
            stdout: err.stdout,
            stderr: err.stderr,
            exitCode: err.code,
          }));
        }
        break;
      }

      case '/api/claude/version': {
        try {
          const { stdout } = await execAsync('claude --version', { timeout: 30000 });
          res.writeHead(200, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ version: stdout.trim() }));
        } catch (e: unknown) {
          const err = e as { message?: string };
          res.writeHead(500, { 'Content-Type': 'application/json' });
          res.end(JSON.stringify({ error: err.message }));
        }
        break;
      }

      // ═══════════════════════════════════════════════════════════════
      // TERMINAL ENDPOINTS (HTTP - for status only, streaming via WebSocket)
      // ═══════════════════════════════════════════════════════════════

      case '/api/terminal/sessions': {
        const sessions = terminalService.getSessions();
        res.writeHead(200, { 'Content-Type': 'application/json' });
        res.end(JSON.stringify({ sessions, count: sessions.length }));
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
    httpLog.error('Request error', error, { method: req.method, path });
    res.writeHead(500, { 'Content-Type': 'application/json' });
    res.end(JSON.stringify({
      error: error instanceof Error ? error.message : 'Internal server error',
    }));
  }
});

server.listen(PORT, () => {
  httpLog.info('Kanban-FS HTTP API Server started', {
    port: PORT,
    dataDir: KANBAN_DIR,
    logLevel: LOG_LEVEL,
  });

  // Print endpoints info in pretty mode
  if (process.env['NODE_ENV'] !== 'production') {
    console.log('\nRAG Endpoints:');
    console.log('  GET  /api/rag/status      - RAG system status');
    console.log('  POST /api/rag/search      - Semantic search');
    console.log('  POST /api/rag/index       - Index repository');
    console.log('  GET  /api/rag/collections - Collection stats');
    console.log('  POST /api/rag/delete      - Delete collection');
    console.log('  POST /api/rag/context     - Get context for task');
    console.log('\nScheduler Endpoints:');
    console.log('  GET  /api/scheduler/status  - Scheduler status');
    console.log('  POST /api/scheduler/start   - Start scheduler');
    console.log('  POST /api/scheduler/stop    - Stop scheduler');
    console.log('  POST /api/scheduler/trigger - Trigger immediate index');
    console.log('  POST /api/scheduler/config  - Update scheduler config');
    console.log('\nTerminal Endpoints:');
    console.log('  WS   /ws/terminal         - WebSocket terminal streaming');
    console.log('  GET  /api/terminal/sessions - List active terminal sessions');
    console.log('\nHealth:');
    console.log('  GET  /health              - Health check');
  }
});

// ═══════════════════════════════════════════════════════════════════
// WEBSOCKET SERVER FOR TERMINAL STREAMING
// ═══════════════════════════════════════════════════════════════════

const wss = new WebSocketServer({ server, path: '/ws/terminal' });

// Track WebSocket -> Session mapping for cleanup
const wsSessionMap = new Map<WebSocket, Set<string>>();

wss.on('connection', (ws: WebSocket) => {
  wsLog.info('WebSocket client connected');

  // Track sessions for this connection
  wsSessionMap.set(ws, new Set());

  // Helper to send typed messages
  const sendMessage = <T extends TerminalMessage>(message: T) => {
    if (ws.readyState === WebSocket.OPEN) {
      ws.send(JSON.stringify(message));
    }
  };

  // Handle incoming messages
  ws.on('message', (data: Buffer) => {
    try {
      const message = JSON.parse(data.toString()) as TerminalMessage;

      switch (message.type) {
        case 'start': {
          const startMsg = message as TerminalStartRequest;
          wsLog.info('Starting terminal session', { config: startMsg.config });

          try {
            const session = terminalService.start(startMsg.config, {
              onOutput: (sessionId, outputData) => {
                sendMessage<TerminalOutputMessage>({
                  type: 'output',
                  sessionId,
                  data: outputData,
                  timestamp: new Date().toISOString(),
                });
              },
              onExit: (sessionId, exitCode) => {
                sendMessage<TerminalExitMessage>({
                  type: 'exit',
                  sessionId,
                  exitCode,
                  timestamp: new Date().toISOString(),
                });
                // Remove from tracking
                wsSessionMap.get(ws)?.delete(sessionId);
              },
              onError: (sessionId, error, code) => {
                sendMessage<TerminalErrorMessage>({
                  type: 'error',
                  sessionId,
                  error,
                  code,
                  timestamp: new Date().toISOString(),
                });
              },
            });

            // Track session for cleanup
            wsSessionMap.get(ws)?.add(session.id);

            // Send started confirmation
            sendMessage<TerminalStartedMessage>({
              type: 'started',
              sessionId: session.id,
              session,
              timestamp: new Date().toISOString(),
            });

            wsLog.info('Terminal session started', { sessionId: session.id, pid: session.pid });
          } catch (error) {
            const errorMessage = error instanceof Error ? error.message : String(error);
            wsLog.error('Failed to start terminal', error);
            sendMessage<TerminalErrorMessage>({
              type: 'error',
              error: errorMessage,
              code: 'START_FAILED',
              timestamp: new Date().toISOString(),
            });
          }
          break;
        }

        case 'input': {
          const inputMsg = message as TerminalInputMessage;
          const success = terminalService.write(inputMsg.sessionId, inputMsg.data);
          if (!success) {
            wsLog.warn('Write to unknown session', { sessionId: inputMsg.sessionId });
            sendMessage<TerminalErrorMessage>({
              type: 'error',
              sessionId: inputMsg.sessionId,
              error: 'Session not found',
              code: 'SESSION_NOT_FOUND',
              timestamp: new Date().toISOString(),
            });
          }
          break;
        }

        case 'resize': {
          const resizeMsg = message as TerminalResizeMessage;
          const success = terminalService.resize(resizeMsg.sessionId, resizeMsg.cols, resizeMsg.rows);
          if (!success) {
            wsLog.warn('Resize unknown session', { sessionId: resizeMsg.sessionId });
          }
          break;
        }

        case 'kill': {
          const killMsg = message as TerminalKillMessage;
          wsLog.info('Killing terminal session', { sessionId: killMsg.sessionId });
          const success = terminalService.kill(killMsg.sessionId);
          if (success) {
            wsSessionMap.get(ws)?.delete(killMsg.sessionId);
          }
          break;
        }

        default:
          wsLog.warn('Unknown message type', { type: message.type });
      }
    } catch (error) {
      wsLog.error('Failed to parse WebSocket message', error);
      sendMessage<TerminalErrorMessage>({
        type: 'error',
        error: 'Invalid message format',
        code: 'PARSE_ERROR',
        timestamp: new Date().toISOString(),
      });
    }
  });

  // Handle disconnect - clean up sessions
  ws.on('close', () => {
    wsLog.info('WebSocket client disconnected');

    // Kill all sessions owned by this connection
    const sessions = wsSessionMap.get(ws);
    if (sessions) {
      for (const sessionId of sessions) {
        wsLog.info('Cleaning up orphaned session', { sessionId });
        terminalService.kill(sessionId);
      }
      wsSessionMap.delete(ws);
    }
  });

  ws.on('error', (error: Error) => {
    wsLog.error('WebSocket error', error);
  });
});

wsLog.info('WebSocket server started', { path: '/ws/terminal' });

// Graceful shutdown
process.on('SIGINT', () => {
  httpLog.info('Shutting down...');

  // Kill all terminal sessions
  const killed = terminalService.killAll();
  if (killed > 0) {
    termLog.info('Killed terminal sessions on shutdown', { count: killed });
  }

  // Stop scheduler
  scheduler?.stop();

  // Close servers
  wss.close();
  server.close();

  process.exit(0);
});

const termLog = log('Terminal');
