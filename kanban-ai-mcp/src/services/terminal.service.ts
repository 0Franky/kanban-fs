/**
 * Terminal Service
 * Manages PTY sessions for streaming terminal I/O to clients
 * Supports native, Docker, and WSL modes for Claude CLI
 */

import * as pty from 'node-pty';
import { randomUUID } from 'crypto';
import { log } from './logger.service.js';
import type {
  TerminalConfig,
  TerminalMode,
  TerminalSession,
} from '../types.js';

const termLog = log('Terminal');

// ═══════════════════════════════════════════════════════════════════
// TYPES
// ═══════════════════════════════════════════════════════════════════

export interface TerminalCallbacks {
  onOutput: (sessionId: string, data: string) => void;
  onExit: (sessionId: string, exitCode: number) => void;
  onError: (sessionId: string, error: string, code?: string) => void;
}

interface ActiveSession {
  session: TerminalSession;
  pty: pty.IPty;
  callbacks: TerminalCallbacks;
}

// Default terminal dimensions
const DEFAULT_COLS = 120;
const DEFAULT_ROWS = 24;

// Claude-specific environment variables
const CLAUDE_ENV: Record<string, string> = {
  TERM: 'xterm-256color',
  COLORTERM: 'truecolor',
  FORCE_COLOR: '1',
  CI: 'false',
};

// ═══════════════════════════════════════════════════════════════════
// TERMINAL SERVICE
// ═══════════════════════════════════════════════════════════════════

export class TerminalService {
  private sessions: Map<string, ActiveSession> = new Map();

  /**
   * Get all active sessions
   */
  getSessions(): TerminalSession[] {
    return Array.from(this.sessions.values()).map((s) => s.session);
  }

  /**
   * Get a specific session
   */
  getSession(sessionId: string): TerminalSession | undefined {
    return this.sessions.get(sessionId)?.session;
  }

  /**
   * Start a new terminal session
   */
  start(config: TerminalConfig, callbacks: TerminalCallbacks): TerminalSession {
    const sessionId = randomUUID();
    const cols = config.cols ?? DEFAULT_COLS;
    const rows = config.rows ?? DEFAULT_ROWS;

    termLog.info('Starting terminal session', {
      sessionId,
      mode: config.mode,
      cols,
      rows,
    });

    // Build command based on mode
    const { shell, args, cwd, env } = this.buildCommand(config);

    termLog.debug('Spawning PTY', { shell, args, cwd });

    try {
      // Spawn the PTY process
      const ptyProcess = pty.spawn(shell, args, {
        name: 'xterm-256color',
        cols,
        rows,
        cwd,
        env: {
          ...process.env,
          ...CLAUDE_ENV,
          ...config.environment,
          ...env,
        },
      });

      const session: TerminalSession = {
        id: sessionId,
        pid: ptyProcess.pid,
        mode: config.mode,
        startedAt: new Date().toISOString(),
        config,
      };

      // Store active session
      this.sessions.set(sessionId, {
        session,
        pty: ptyProcess,
        callbacks,
      });

      // Handle PTY output
      ptyProcess.onData((data: string) => {
        callbacks.onOutput(sessionId, data);
      });

      // Handle PTY exit
      ptyProcess.onExit(({ exitCode }: { exitCode: number }) => {
        termLog.info('Terminal session exited', { sessionId, exitCode });
        callbacks.onExit(sessionId, exitCode);
        this.sessions.delete(sessionId);
      });

      termLog.info('Terminal session started', { sessionId, pid: ptyProcess.pid });

      return session;
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : String(error);
      termLog.error('Failed to start terminal', error, { sessionId, config });
      callbacks.onError(sessionId, errorMessage, 'START_FAILED');
      throw error;
    }
  }

  /**
   * Send input to a terminal session
   */
  write(sessionId: string, data: string): boolean {
    const active = this.sessions.get(sessionId);
    if (!active) {
      termLog.warn('Write to unknown session', { sessionId });
      return false;
    }

    active.pty.write(data);
    return true;
  }

  /**
   * Resize a terminal session
   */
  resize(sessionId: string, cols: number, rows: number): boolean {
    const active = this.sessions.get(sessionId);
    if (!active) {
      termLog.warn('Resize unknown session', { sessionId });
      return false;
    }

    termLog.debug('Resizing terminal', { sessionId, cols, rows });
    active.pty.resize(cols, rows);

    // Update session config
    active.session.config.cols = cols;
    active.session.config.rows = rows;

    return true;
  }

  /**
   * Kill a terminal session
   */
  kill(sessionId: string): boolean {
    const active = this.sessions.get(sessionId);
    if (!active) {
      termLog.warn('Kill unknown session', { sessionId });
      return false;
    }

    termLog.info('Killing terminal session', { sessionId, pid: active.session.pid });
    active.pty.kill();
    this.sessions.delete(sessionId);

    return true;
  }

  /**
   * Kill all terminal sessions
   */
  killAll(): number {
    const count = this.sessions.size;
    termLog.info('Killing all terminal sessions', { count });

    for (const [sessionId, active] of this.sessions) {
      try {
        active.pty.kill();
      } catch (error) {
        termLog.warn('Error killing session', { sessionId, error });
      }
    }

    this.sessions.clear();
    return count;
  }

  /**
   * Build shell command based on terminal mode
   */
  private buildCommand(config: TerminalConfig): {
    shell: string;
    args: string[];
    cwd: string;
    env: Record<string, string>;
  } {
    const isWindows = process.platform === 'win32';
    const cwd = config.workingDirectory ?? process.cwd();
    const env: Record<string, string> = {};

    switch (config.mode) {
      case 'docker': {
        // Docker sandbox mode: docker sandbox run claude
        // Or custom: docker run -it ...
        if (config.executable) {
          // Custom command
          return {
            shell: config.executable,
            args: config.arguments ?? [],
            cwd,
            env,
          };
        }

        // Default docker sandbox command
        const dockerArgs = ['sandbox', 'run'];

        // Add working directory mount if specified
        if (config.workingDirectory) {
          dockerArgs.push('-w', config.workingDirectory);
        }

        dockerArgs.push('claude');

        // Add any additional arguments (like -c for continue)
        if (config.arguments?.length) {
          dockerArgs.push(...config.arguments);
        }

        return {
          shell: 'docker',
          args: dockerArgs,
          cwd,
          env,
        };
      }

      case 'wsl': {
        // WSL mode: wsl.exe -e claude or wsl.exe with custom command
        const wslArgs: string[] = [];

        if (config.executable) {
          // Custom command inside WSL
          wslArgs.push('-e', config.executable);
          if (config.arguments?.length) {
            wslArgs.push(...config.arguments);
          }
        } else {
          // Default: run claude inside WSL
          wslArgs.push('-e', 'claude');
          if (config.arguments?.length) {
            wslArgs.push(...config.arguments);
          }
        }

        return {
          shell: 'wsl.exe',
          args: wslArgs,
          cwd,
          env,
        };
      }

      case 'native':
      default: {
        // Native mode: run claude directly
        if (config.executable) {
          return {
            shell: config.executable,
            args: config.arguments ?? [],
            cwd,
            env,
          };
        }

        if (isWindows) {
          // Windows: try claude.exe from common paths
          const userProfile = process.env['USERPROFILE'] ?? 'C:\\Users\\Default';
          const claudePath = `${userProfile}\\.local\\bin\\claude.exe`;

          return {
            shell: claudePath,
            args: config.arguments ?? [],
            cwd,
            env,
          };
        } else {
          // Unix: use claude from PATH
          return {
            shell: 'claude',
            args: config.arguments ?? [],
            cwd,
            env,
          };
        }
      }
    }
  }
}

// Export singleton instance
export const terminalService = new TerminalService();
