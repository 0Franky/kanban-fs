import pino, { Logger, LoggerOptions } from 'pino';
import { createStream, RotatingFileStream } from 'rotating-file-stream';
import * as fs from 'node:fs';
import * as path from 'node:path';

export type LogLevel = 'trace' | 'debug' | 'info' | 'warn' | 'error' | 'fatal';

export interface LoggerConfig {
  level: LogLevel;
  pretty: boolean;
  logDir?: string;
  name?: string;
}

/**
 * Professional logging service using Pino
 * Features:
 * - Structured JSON logging
 * - Pretty console output in development
 * - File rotation
 * - Child loggers with context
 */
class LoggerService {
  private _logger: Logger;
  private _fileStream?: RotatingFileStream;
  private _config: LoggerConfig;

  constructor(config: Partial<LoggerConfig> = {}) {
    this._config = {
      level: config.level ?? 'info',
      pretty: config.pretty ?? process.env.NODE_ENV !== 'production',
      logDir: config.logDir,
      name: config.name ?? 'kanban-mcp',
    };

    this._logger = this._createLogger();
  }

  private _createLogger(): Logger {
    const targets: pino.TransportTargetOptions[] = [];

    // Console transport (pretty in dev, JSON in prod)
    if (this._config.pretty) {
      targets.push({
        target: 'pino-pretty',
        options: {
          colorize: true,
          translateTime: 'HH:MM:ss.l',
          ignore: 'pid,hostname',
          messageFormat: '{if scope}[{scope}] {end}{msg}',
        },
        level: this._config.level,
      });
    } else {
      targets.push({
        target: 'pino/file',
        options: { destination: 1 }, // stdout
        level: this._config.level,
      });
    }

    // File transport with rotation
    if (this._config.logDir) {
      this._ensureLogDir(this._config.logDir);

      targets.push({
        target: 'pino/file',
        options: {
          destination: path.join(this._config.logDir, 'kanban-mcp.log'),
          mkdir: true,
        },
        level: this._config.level,
      });
    }

    const transport = pino.transport({ targets });

    const options: LoggerOptions = {
      name: this._config.name,
      level: this._config.level,
      timestamp: pino.stdTimeFunctions.isoTime,
      formatters: {
        level: (label) => ({ level: label }),
        bindings: (bindings) => ({
          pid: bindings.pid,
          host: bindings.hostname,
          name: bindings.name,
        }),
      },
      // Redact sensitive fields
      redact: {
        paths: ['password', 'token', 'apiKey', 'secret', 'authorization'],
        censor: '[REDACTED]',
      },
    };

    return pino(options, transport);
  }

  private _ensureLogDir(logDir: string): void {
    if (!fs.existsSync(logDir)) {
      fs.mkdirSync(logDir, { recursive: true });
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // MAIN LOGGER
  // ═══════════════════════════════════════════════════════════════════

  get logger(): Logger {
    return this._logger;
  }

  // ═══════════════════════════════════════════════════════════════════
  // LOG METHODS
  // ═══════════════════════════════════════════════════════════════════

  trace(msg: string, context?: object): void {
    this._logger.trace(context ?? {}, msg);
  }

  debug(msg: string, context?: object): void {
    this._logger.debug(context ?? {}, msg);
  }

  info(msg: string, context?: object): void {
    this._logger.info(context ?? {}, msg);
  }

  warn(msg: string, context?: object): void {
    this._logger.warn(context ?? {}, msg);
  }

  error(msg: string, error?: Error | unknown, context?: object): void {
    if (error instanceof Error) {
      this._logger.error({ ...context, err: error }, msg);
    } else if (error) {
      this._logger.error({ ...context, error: String(error) }, msg);
    } else {
      this._logger.error(context ?? {}, msg);
    }
  }

  fatal(msg: string, error?: Error | unknown, context?: object): void {
    if (error instanceof Error) {
      this._logger.fatal({ ...context, err: error }, msg);
    } else if (error) {
      this._logger.fatal({ ...context, error: String(error) }, msg);
    } else {
      this._logger.fatal(context ?? {}, msg);
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // CHILD LOGGERS
  // ═══════════════════════════════════════════════════════════════════

  /**
   * Create a scoped child logger
   */
  scope(name: string): ScopedLogger {
    const child = this._logger.child({ scope: name });
    return new ScopedLogger(child, name);
  }

  // ═══════════════════════════════════════════════════════════════════
  // REQUEST LOGGING
  // ═══════════════════════════════════════════════════════════════════

  /**
   * Log an HTTP request (for the HTTP server)
   */
  logRequest(req: { method: string; url: string; headers?: object }, context?: object): void {
    this._logger.info(
      {
        ...context,
        req: {
          method: req.method,
          url: req.url,
        },
      },
      'HTTP Request'
    );
  }

  /**
   * Log an HTTP response
   */
  logResponse(
    req: { method: string; url: string },
    res: { statusCode: number },
    durationMs: number,
    context?: object
  ): void {
    const level = res.statusCode >= 500 ? 'error' : res.statusCode >= 400 ? 'warn' : 'info';
    this._logger[level](
      {
        ...context,
        req: { method: req.method, url: req.url },
        res: { statusCode: res.statusCode },
        durationMs,
      },
      'HTTP Response'
    );
  }

  /**
   * Log an MCP tool call
   */
  logToolCall(tool: string, args: object, context?: object): void {
    this._logger.info(
      {
        ...context,
        tool,
        args,
      },
      'MCP Tool Call'
    );
  }

  /**
   * Log an MCP tool result
   */
  logToolResult(tool: string, success: boolean, durationMs: number, context?: object): void {
    const level = success ? 'info' : 'error';
    this._logger[level](
      {
        ...context,
        tool,
        success,
        durationMs,
      },
      'MCP Tool Result'
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  // LIFECYCLE
  // ═══════════════════════════════════════════════════════════════════

  /**
   * Flush logs and close streams
   */
  async close(): Promise<void> {
    this._logger.flush();
    if (this._fileStream) {
      this._fileStream.end();
    }
  }
}

/**
 * Scoped logger with a fixed context name
 */
export class ScopedLogger {
  constructor(
    private readonly _logger: Logger,
    private readonly _scope: string
  ) {}

  trace(msg: string, context?: object): void {
    this._logger.trace(context ?? {}, msg);
  }

  debug(msg: string, context?: object): void {
    this._logger.debug(context ?? {}, msg);
  }

  info(msg: string, context?: object): void {
    this._logger.info(context ?? {}, msg);
  }

  warn(msg: string, context?: object): void {
    this._logger.warn(context ?? {}, msg);
  }

  error(msg: string, error?: Error | unknown, context?: object): void {
    if (error instanceof Error) {
      this._logger.error({ ...context, err: error }, msg);
    } else if (error) {
      this._logger.error({ ...context, error: String(error) }, msg);
    } else {
      this._logger.error(context ?? {}, msg);
    }
  }

  fatal(msg: string, error?: Error | unknown, context?: object): void {
    if (error instanceof Error) {
      this._logger.fatal({ ...context, err: error }, msg);
    } else if (error) {
      this._logger.fatal({ ...context, error: String(error) }, msg);
    } else {
      this._logger.fatal(context ?? {}, msg);
    }
  }
}

// ═══════════════════════════════════════════════════════════════════
// SINGLETON INSTANCE
// ═══════════════════════════════════════════════════════════════════

let _instance: LoggerService | null = null;

/**
 * Initialize the logger service
 */
export function initLogger(config: Partial<LoggerConfig> = {}): LoggerService {
  if (_instance) {
    return _instance;
  }
  _instance = new LoggerService(config);
  return _instance;
}

/**
 * Get the logger instance
 */
export function getLogger(): LoggerService {
  if (!_instance) {
    // Auto-initialize with defaults
    _instance = new LoggerService();
  }
  return _instance;
}

/**
 * Create a scoped logger
 */
export function log(scope: string): ScopedLogger {
  return getLogger().scope(scope);
}

// Export default instance getter
export default {
  init: initLogger,
  get: getLogger,
  scope: log,
};
