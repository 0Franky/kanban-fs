import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:path/path.dart' as p;
import 'package:intl/intl.dart';

/// Log levels for the application
enum LogLevel {
  debug,
  info,
  warning,
  error,
  fatal,
}

/// Custom log output that writes to both console and file
class MultiOutput extends LogOutput {
  final List<LogOutput> outputs;

  MultiOutput(this.outputs);

  @override
  void output(OutputEvent event) {
    for (final output in outputs) {
      output.output(event);
    }
  }
}

/// File output for logs with rotation support
class FileLogOutput extends LogOutput {
  final String logDirectory;
  final int maxFileSizeBytes;
  final int maxFiles;

  File? _currentLogFile;
  IOSink? _sink;
  int _currentSize = 0;
  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');
  final DateFormat _timeFormat = DateFormat('HH:mm:ss.SSS');

  FileLogOutput({
    required this.logDirectory,
    this.maxFileSizeBytes = 5 * 1024 * 1024, // 5MB default
    this.maxFiles = 10,
  });

  Future<void> init() async {
    final dir = Directory(logDirectory);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    await _rotateIfNeeded();
    await _openCurrentLogFile();
  }

  Future<void> _openCurrentLogFile() async {
    final today = _dateFormat.format(DateTime.now());
    final logPath = p.join(logDirectory, 'kanban-ai-$today.log');
    _currentLogFile = File(logPath);

    if (await _currentLogFile!.exists()) {
      _currentSize = await _currentLogFile!.length();
    } else {
      _currentSize = 0;
    }

    _sink = _currentLogFile!.openWrite(mode: FileMode.append);
  }

  Future<void> _rotateIfNeeded() async {
    final dir = Directory(logDirectory);
    if (!await dir.exists()) return;

    final logFiles = await dir
        .list()
        .where((f) => f.path.endsWith('.log'))
        .toList();

    // Sort by modification time (oldest first)
    logFiles.sort((a, b) {
      final aStat = (a as File).statSync();
      final bStat = (b as File).statSync();
      return aStat.modified.compareTo(bStat.modified);
    });

    // Delete old files if we have too many
    while (logFiles.length >= maxFiles) {
      final oldest = logFiles.removeAt(0);
      await oldest.delete();
    }
  }

  @override
  void output(OutputEvent event) {
    if (_sink == null) return;

    final timestamp = _timeFormat.format(DateTime.now());
    for (final line in event.lines) {
      // Strip ANSI color codes for file output
      final cleanLine = line.replaceAll(RegExp(r'\x1B\[[0-9;]*m'), '');
      final logLine = '[$timestamp] $cleanLine\n';
      _sink!.write(logLine);
      _currentSize += logLine.length;
    }

    // Check if we need to rotate
    if (_currentSize > maxFileSizeBytes) {
      _sink!.close();
      _rotateIfNeeded().then((_) => _openCurrentLogFile());
    }
  }

  Future<void> close() async {
    await _sink?.flush();
    await _sink?.close();
    _sink = null;
  }
}

/// Custom printer with better formatting
class KanbanLogPrinter extends LogPrinter {
  static final levelPrefixes = {
    Level.trace: 'TRACE',
    Level.debug: 'DEBUG',
    Level.info: 'INFO ',
    Level.warning: 'WARN ',
    Level.error: 'ERROR',
    Level.fatal: 'FATAL',
  };

  static final levelColors = {
    Level.trace: AnsiColor.fg(AnsiColor.grey(0.5)),
    Level.debug: AnsiColor.fg(12), // Light blue
    Level.info: AnsiColor.fg(10),  // Green
    Level.warning: AnsiColor.fg(208), // Orange
    Level.error: AnsiColor.fg(196), // Red
    Level.fatal: AnsiColor.fg(199), // Magenta
  };

  final bool printTime;
  final bool colors;
  final DateFormat _timeFormat = DateFormat('HH:mm:ss.SSS');

  KanbanLogPrinter({
    this.printTime = true,
    this.colors = true,
  });

  @override
  List<String> log(LogEvent event) {
    final prefix = levelPrefixes[event.level] ?? 'LOG  ';
    final color = colors ? levelColors[event.level] : null;
    final time = printTime ? '[${_timeFormat.format(event.time)}]' : '';

    final messageStr = event.message.toString();
    final errorStr = event.error != null ? '\n  Error: ${event.error}' : '';
    final stackStr = event.stackTrace != null
        ? '\n  Stack:\n${event.stackTrace.toString().split('\n').map((l) => '    $l').join('\n')}'
        : '';

    final output = '$time [$prefix] $messageStr$errorStr$stackStr';

    if (color != null && colors) {
      return [color(output)];
    }
    return [output];
  }
}

/// Centralized logging service for Kanban-FS
class LoggingService {
  static LoggingService? _instance;
  static Logger? _logger;
  static FileLogOutput? _fileOutput;

  LoggingService._();

  /// Initialize the logging service
  static Future<LoggingService> initialize({
    String? logDirectory,
    LogLevel minLevel = LogLevel.debug,
    bool enableFileLogging = true,
    bool enableConsoleLogging = true,
  }) async {
    if (_instance != null) return _instance!;

    _instance = LoggingService._();

    final outputs = <LogOutput>[];

    // Console output (only in debug mode or explicitly enabled)
    if (enableConsoleLogging && (kDebugMode || !kReleaseMode)) {
      outputs.add(ConsoleOutput());
    }

    // File output
    if (enableFileLogging && logDirectory != null) {
      _fileOutput = FileLogOutput(logDirectory: logDirectory);
      await _fileOutput!.init();
      outputs.add(_fileOutput!);
    }

    final level = switch (minLevel) {
      LogLevel.debug => Level.debug,
      LogLevel.info => Level.info,
      LogLevel.warning => Level.warning,
      LogLevel.error => Level.error,
      LogLevel.fatal => Level.fatal,
    };

    _logger = Logger(
      printer: KanbanLogPrinter(
        printTime: true,
        colors: !Platform.isWindows || enableConsoleLogging,
      ),
      output: outputs.isEmpty ? ConsoleOutput() : MultiOutput(outputs),
      level: level,
      filter: ProductionFilter(),
    );

    _instance!.info('LoggingService initialized', context: {
      'logDirectory': logDirectory,
      'minLevel': minLevel.name,
      'fileLogging': enableFileLogging,
      'consoleLogging': enableConsoleLogging,
    });

    return _instance!;
  }

  /// Get the singleton instance
  static LoggingService get instance {
    if (_instance == null) {
      throw StateError('LoggingService not initialized. Call initialize() first.');
    }
    return _instance!;
  }

  /// Check if service is initialized
  static bool get isInitialized => _instance != null;

  // ═══════════════════════════════════════════════════════════════════
  // LOGGING METHODS
  // ═══════════════════════════════════════════════════════════════════

  /// Log a debug message
  void debug(String message, {Map<String, dynamic>? context}) {
    _log(Level.debug, message, context: context);
  }

  /// Log an info message
  void info(String message, {Map<String, dynamic>? context}) {
    _log(Level.info, message, context: context);
  }

  /// Log a warning message
  void warning(String message, {Map<String, dynamic>? context, Object? error}) {
    _log(Level.warning, message, context: context, error: error);
  }

  /// Log an error message
  void error(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace}) {
    _log(Level.error, message, context: context, error: error, stackTrace: stackTrace);
  }

  /// Log a fatal message
  void fatal(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace}) {
    _log(Level.fatal, message, context: context, error: error, stackTrace: stackTrace);
  }

  void _log(
    Level level,
    String message, {
    Map<String, dynamic>? context,
    Object? error,
    StackTrace? stackTrace,
  }) {
    if (_logger == null) return;

    String fullMessage = message;
    if (context != null && context.isNotEmpty) {
      final contextStr = context.entries.map((e) => '${e.key}=${e.value}').join(', ');
      fullMessage = '$message | $contextStr';
    }

    _logger!.log(level, fullMessage, error: error, stackTrace: stackTrace);
  }

  // ═══════════════════════════════════════════════════════════════════
  // SCOPED LOGGERS
  // ═══════════════════════════════════════════════════════════════════

  /// Create a logger with a specific scope/tag
  ScopedLogger scope(String name) {
    return ScopedLogger(this, name);
  }

  // ═══════════════════════════════════════════════════════════════════
  // LIFECYCLE
  // ═══════════════════════════════════════════════════════════════════

  /// Close the logging service and flush all outputs
  Future<void> close() async {
    info('LoggingService shutting down');
    await _fileOutput?.close();
    _logger = null;
    _instance = null;
  }
}

/// Scoped logger with a specific tag/name prefix
class ScopedLogger {
  final LoggingService _service;
  final String _scope;

  ScopedLogger(this._service, this._scope);

  void debug(String message, {Map<String, dynamic>? context}) {
    _service.debug('[$_scope] $message', context: context);
  }

  void info(String message, {Map<String, dynamic>? context}) {
    _service.info('[$_scope] $message', context: context);
  }

  void warning(String message, {Map<String, dynamic>? context, Object? error}) {
    _service.warning('[$_scope] $message', context: context, error: error);
  }

  void error(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace}) {
    _service.error('[$_scope] $message', context: context, error: error, stackTrace: stackTrace);
  }

  void fatal(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace}) {
    _service.fatal('[$_scope] $message', context: context, error: error, stackTrace: stackTrace);
  }
}

/// Global logging functions for convenience
class Log {
  static void d(String message, {Map<String, dynamic>? context}) {
    if (LoggingService.isInitialized) {
      LoggingService.instance.debug(message, context: context);
    }
  }

  static void i(String message, {Map<String, dynamic>? context}) {
    if (LoggingService.isInitialized) {
      LoggingService.instance.info(message, context: context);
    }
  }

  static void w(String message, {Map<String, dynamic>? context, Object? error}) {
    if (LoggingService.isInitialized) {
      LoggingService.instance.warning(message, context: context, error: error);
    }
  }

  static void e(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace}) {
    if (LoggingService.isInitialized) {
      LoggingService.instance.error(message, context: context, error: error, stackTrace: stackTrace);
    }
  }

  static void f(String message, {Map<String, dynamic>? context, Object? error, StackTrace? stackTrace}) {
    if (LoggingService.isInitialized) {
      LoggingService.instance.fatal(message, context: context, error: error, stackTrace: stackTrace);
    }
  }

  static ScopedLogger scope(String name) {
    return LoggingService.instance.scope(name);
  }
}
