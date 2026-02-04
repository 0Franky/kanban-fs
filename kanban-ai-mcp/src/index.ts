#!/usr/bin/env node
/**
 * Kanban-FS MCP Server
 * Smart Multi-Repo Agent Orchestration Server for Claude Code
 *
 * This server exposes tools for managing Problems, Issues, and Tasks
 * in a Kanban-style workflow for AI-assisted multi-repository development.
 */

import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import {
  CallToolRequestSchema,
  ListToolsRequestSchema,
  ListResourcesRequestSchema,
  ReadResourceRequestSchema,
} from '@modelcontextprotocol/sdk/types.js';
import { JsonStorage } from './storage/json-storage.js';
import { KanbanTools, toolDefinitions } from './tools/kanban-tools.js';
import { RagTools, ragToolDefinitions } from './tools/rag-tools.js';
import { initLogger, log, getLogger } from './services/index.js';

// ═══════════════════════════════════════════════════════════════════
// CONFIGURATION
// ═══════════════════════════════════════════════════════════════════

const KANBAN_DIR = process.env['KANBAN_DIR'] ?? process.cwd() + '/.kanban-ai';
const SERVER_NAME = 'kanban-ai';
const SERVER_VERSION = '1.0.0';
const RAG_ENABLED = process.env['RAG_ENABLED'] !== 'false'; // Enabled by default
const LOG_LEVEL = (process.env['LOG_LEVEL'] ?? 'info') as 'trace' | 'debug' | 'info' | 'warn' | 'error' | 'fatal';

// ═══════════════════════════════════════════════════════════════════
// INITIALIZE LOGGING
// ═══════════════════════════════════════════════════════════════════

// Note: MCP uses stdio, so we log to file only (no console transport)
// Console.error is used for stderr messages to Claude Code
initLogger({
  level: LOG_LEVEL,
  pretty: false, // JSON format for MCP server logs
  logDir: KANBAN_DIR + '/logs',
  name: 'kanban-mcp',
});

const mcpLog = log('MCP');
const toolsLog = log('Tools');
const ragLog = log('RAG');

// ═══════════════════════════════════════════════════════════════════
// INITIALIZE STORAGE AND TOOLS
// ═══════════════════════════════════════════════════════════════════

const storage = new JsonStorage(KANBAN_DIR);
const tools = new KanbanTools(storage);
const ragTools = new RagTools(storage);

// Initialize storage directories
await storage.initialize();

// Initialize RAG system if enabled
if (RAG_ENABLED) {
  try {
    await ragTools.initialize();
    ragLog.info('RAG system initialized successfully');
    console.error('[RAG] initialized successfully');
  } catch (error) {
    ragLog.error('RAG system initialization failed (non-fatal)', error);
    console.error('[RAG] initialization failed (non-fatal):', error instanceof Error ? error.message : error);
  }
}

// ═══════════════════════════════════════════════════════════════════
// CREATE MCP SERVER
// ═══════════════════════════════════════════════════════════════════

const server = new Server(
  {
    name: SERVER_NAME,
    version: SERVER_VERSION,
  },
  {
    capabilities: {
      tools: {},
      resources: {},
    },
  }
);

// ═══════════════════════════════════════════════════════════════════
// TOOL HANDLERS
// ═══════════════════════════════════════════════════════════════════

// Combine all tool definitions
const allToolDefinitions = [
  ...toolDefinitions,
  ...(RAG_ENABLED ? ragToolDefinitions : []),
];

server.setRequestHandler(ListToolsRequestSchema, async () => ({
  tools: allToolDefinitions,
}));

server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args } = request.params;

  try {
    switch (name) {
      case 'kanban_get_next_task': {
        const result = await tools.getNextTask();
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_get_task': {
        const taskId = (args as { task_id: string }).task_id;
        const result = await tools.getTask(taskId);
        if (!result) {
          return {
            content: [{ type: 'text', text: `Task ${taskId} not found` }],
            isError: true,
          };
        }
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_update_task_status': {
        const { task_id, status, result: taskResult } = args as {
          task_id: string;
          status: string;
          result?: {
            success?: boolean;
            files_modified?: Array<{ path: string; diff?: string; action: string }>;
            tests_run?: number;
            tests_passed?: number;
            commit_hash?: string;
            error?: string;
          };
        };

        const mappedResult = taskResult
          ? {
              success: taskResult.success,
              filesModified: taskResult.files_modified?.map((f) => ({
                path: f.path,
                diff: f.diff,
                action: f.action as 'created' | 'modified' | 'deleted',
              })),
              testsRun: taskResult.tests_run,
              testsPassed: taskResult.tests_passed,
              commitHash: taskResult.commit_hash,
              error: taskResult.error,
            }
          : undefined;

        const result = await tools.updateTaskStatus(
          task_id,
          status as Parameters<typeof tools.updateTaskStatus>[1],
          mappedResult
        );

        if (!result) {
          return {
            content: [{ type: 'text', text: `Task ${task_id} not found` }],
            isError: true,
          };
        }
        return {
          content: [
            {
              type: 'text',
              text: `Task ${task_id} updated to status: ${status}\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_get_lessons': {
        const { tags, repos } = (args ?? {}) as { tags?: string[]; repos?: string[] };
        const result = await tools.getLessons(tags, repos);
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_add_lesson': {
        const { problem, solution, repos, tags } = args as {
          problem: string;
          solution: string;
          repos?: string[];
          tags?: string[];
        };
        const result = await tools.addLesson(problem, solution, repos, tags);
        return {
          content: [
            {
              type: 'text',
              text: `Lesson ${result.id} added successfully:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_list_problems': {
        const result = await tools.listProblems();
        return {
          content: [
            {
              type: 'text',
              text: `Found ${result.length} problems:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_get_problem': {
        const problemId = (args as { problem_id: string }).problem_id;
        const result = await tools.getProblem(problemId);
        if (!result) {
          return {
            content: [{ type: 'text', text: `Problem ${problemId} not found` }],
            isError: true,
          };
        }
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_update_issue_status': {
        const { issue_id, status } = args as { issue_id: string; status: string };
        const result = await tools.updateIssueStatus(
          issue_id,
          status as Parameters<typeof tools.updateIssueStatus>[1]
        );
        if (!result) {
          return {
            content: [{ type: 'text', text: `Issue ${issue_id} not found` }],
            isError: true,
          };
        }
        return {
          content: [
            {
              type: 'text',
              text: `Issue ${issue_id} updated to status: ${status}\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_update_problem_status': {
        const { problem_id, status } = args as { problem_id: string; status: string };
        const result = await tools.updateProblemStatus(
          problem_id,
          status as Parameters<typeof tools.updateProblemStatus>[1]
        );
        if (!result) {
          return {
            content: [{ type: 'text', text: `Problem ${problem_id} not found` }],
            isError: true,
          };
        }
        return {
          content: [
            {
              type: 'text',
              text: `Problem ${problem_id} updated to status: ${status}\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_create_task': {
        const input = args as {
          issue_id: string;
          title: string;
          prompt: string;
          context_files?: string[];
          acceptance_criteria?: string[];
          tdd_enabled?: boolean;
        };
        const result = await tools.createTask(input);
        return {
          content: [
            {
              type: 'text',
              text: `Task ${result.id} created successfully:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_create_issue': {
        const input = args as {
          problem_id: string;
          title: string;
          repo: string;
          description: string;
          target_files?: string[];
          acceptance_criteria?: string[];
          dependencies?: string[];
          complexity?: 'XS' | 'S' | 'M' | 'L' | 'XL';
        };
        const result = await tools.createIssue(input);
        return {
          content: [
            {
              type: 'text',
              text: `Issue ${result.id} created successfully:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_list_tasks': {
        const { status } = (args ?? {}) as { status?: string };
        const result = await tools.listTasks(
          status as Parameters<typeof tools.listTasks>[0]
        );
        return {
          content: [
            {
              type: 'text',
              text: `Found ${result.length} tasks:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_list_issues': {
        const { problem_id } = (args ?? {}) as { problem_id?: string };
        const result = await tools.listIssues(problem_id);
        return {
          content: [
            {
              type: 'text',
              text: `Found ${result.length} issues:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      // ═══════════════════════════════════════════════════════════════════
      // RAG TOOLS
      // ═══════════════════════════════════════════════════════════════════

      case 'kanban_search_code': {
        const input = args as {
          query: string;
          collections?: Array<'codebase' | 'documentation' | 'lessons'>;
          limit?: number;
          min_score?: number;
          filter_repos?: string[];
          filter_languages?: string[];
          filter_tags?: string[];
        };
        const result = await ragTools.searchCode(input);
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_index_repository': {
        const input = args as {
          repo_name: string;
          repo_path: string;
          collection?: 'codebase' | 'documentation';
        };
        const result = await ragTools.indexRepository(input);
        return {
          content: [
            {
              type: 'text',
              text: `Repository indexing ${result.status}:\n\n${JSON.stringify(result, null, 2)}`,
            },
          ],
        };
      }

      case 'kanban_get_rag_status': {
        const result = await ragTools.getStatus();
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_get_collection_stats': {
        const { collection } = (args ?? {}) as {
          collection?: 'codebase' | 'documentation' | 'lessons';
        };
        const result = await ragTools.getCollectionStats(collection);
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      case 'kanban_delete_collection': {
        const { collection, repo } = args as {
          collection: 'codebase' | 'documentation' | 'lessons';
          repo?: string;
        };
        await ragTools.deleteCollection(collection, repo);
        return {
          content: [
            {
              type: 'text',
              text: `Collection ${collection}${repo ? ` (repo: ${repo})` : ''} deleted successfully`,
            },
          ],
        };
      }

      case 'kanban_get_context_for_task': {
        const input = args as {
          task_prompt: string;
          repo?: string;
          limit?: number;
        };
        const result = await ragTools.getContextForTask(input);
        return {
          content: [{ type: 'text', text: JSON.stringify(result, null, 2) }],
        };
      }

      default:
        toolsLog.warn('Unknown tool requested', { name });
        return {
          content: [{ type: 'text', text: `Unknown tool: ${name}` }],
          isError: true,
        };
    }
  } catch (error) {
    const errorMessage = error instanceof Error ? error.message : String(error);
    toolsLog.error('Tool execution failed', error, { tool: name, args });
    return {
      content: [{ type: 'text', text: `Error executing tool ${name}: ${errorMessage}` }],
      isError: true,
    };
  }
});

// ═══════════════════════════════════════════════════════════════════
// RESOURCE HANDLERS
// ═══════════════════════════════════════════════════════════════════

server.setRequestHandler(ListResourcesRequestSchema, async () => ({
  resources: [
    {
      uri: 'kanban://problems',
      name: 'All Problems',
      description: 'List of all problems in the Kanban system',
      mimeType: 'application/json',
    },
    {
      uri: 'kanban://tasks/pending',
      name: 'Pending Tasks Queue',
      description: 'Queue of pending tasks ready for execution',
      mimeType: 'application/json',
    },
    {
      uri: 'kanban://lessons',
      name: 'Lessons Learned Database',
      description: 'Collection of lessons learned from past task executions',
      mimeType: 'application/json',
    },
    {
      uri: 'kanban://config',
      name: 'Kanban Configuration',
      description: 'Current Kanban-FS configuration including repositories',
      mimeType: 'application/json',
    },
    ...(RAG_ENABLED
      ? [
          {
            uri: 'kanban://rag/status',
            name: 'RAG System Status',
            description: 'Status of RAG system (embedding service and vector database)',
            mimeType: 'application/json',
          },
          {
            uri: 'kanban://rag/collections',
            name: 'RAG Collections',
            description: 'Statistics for all indexed collections',
            mimeType: 'application/json',
          },
        ]
      : []),
  ],
}));

server.setRequestHandler(ReadResourceRequestSchema, async (request) => {
  const { uri } = request.params;

  try {
    switch (uri) {
      case 'kanban://problems': {
        const problems = await tools.listProblems();
        return {
          contents: [
            {
              uri,
              mimeType: 'application/json',
              text: JSON.stringify(problems, null, 2),
            },
          ],
        };
      }

      case 'kanban://tasks/pending': {
        const tasks = await tools.listTasks('pending');
        return {
          contents: [
            {
              uri,
              mimeType: 'application/json',
              text: JSON.stringify(tasks, null, 2),
            },
          ],
        };
      }

      case 'kanban://lessons': {
        const lessons = await tools.getLessons();
        return {
          contents: [
            {
              uri,
              mimeType: 'application/json',
              text: JSON.stringify(lessons, null, 2),
            },
          ],
        };
      }

      case 'kanban://config': {
        const config = await storage.getConfig();
        return {
          contents: [
            {
              uri,
              mimeType: 'application/json',
              text: JSON.stringify(config ?? {}, null, 2),
            },
          ],
        };
      }

      case 'kanban://rag/status': {
        const status = await ragTools.getStatus();
        return {
          contents: [
            {
              uri,
              mimeType: 'application/json',
              text: JSON.stringify(status, null, 2),
            },
          ],
        };
      }

      case 'kanban://rag/collections': {
        const collections = await ragTools.getCollectionStats();
        return {
          contents: [
            {
              uri,
              mimeType: 'application/json',
              text: JSON.stringify(collections, null, 2),
            },
          ],
        };
      }

      default:
        mcpLog.warn('Unknown resource requested', { uri });
        throw new Error(`Unknown resource: ${uri}`);
    }
  } catch (error) {
    const errorMessage = error instanceof Error ? error.message : String(error);
    mcpLog.error('Resource read failed', error, { uri });
    throw new Error(`Error reading resource ${uri}: ${errorMessage}`);
  }
});

// ═══════════════════════════════════════════════════════════════════
// START SERVER
// ═══════════════════════════════════════════════════════════════════

async function main() {
  const transport = new StdioServerTransport();
  await server.connect(transport);

  mcpLog.info('MCP Server started', {
    version: SERVER_VERSION,
    dataDir: KANBAN_DIR,
    ragEnabled: RAG_ENABLED,
    logLevel: LOG_LEVEL,
  });

  // Stderr messages for Claude Code visibility
  console.error(`Kanban-FS MCP Server v${SERVER_VERSION} started`);
  console.error(`Using data directory: ${KANBAN_DIR}`);
}

main().catch((error) => {
  mcpLog.fatal('Server failed to start', error);
  console.error('Server error:', error);
  process.exit(1);
});
