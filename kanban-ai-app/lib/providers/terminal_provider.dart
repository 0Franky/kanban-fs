import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import '../models/terminal_config.dart';
import '../services/terminal_service.dart';
import 'storage_provider.dart';

/// Provider for Docker availability check
final dockerAvailableProvider = FutureProvider<bool>((ref) async {
  return TerminalService.isDockerAvailable();
});

/// Provider for MCP config path
final mcpConfigPathProvider = Provider<String>((ref) {
  final kanbanDir = ref.watch(kanbanDirProvider);
  // MCP config is at kanban-ai project root (two levels up from .kanban-ai)
  final projectRoot = p.dirname(p.dirname(kanbanDir));
  return p.join(projectRoot, '.mcp.json');
});

/// Manager for multiple terminal sessions.
/// Each session is identified by a unique sessionId.
class TerminalManager extends StateNotifier<Map<String, TerminalService>> {
  final Ref _ref;

  TerminalManager(this._ref) : super({});

  /// Get or create a terminal service for a session
  TerminalService getOrCreate(String sessionId) {
    if (state.containsKey(sessionId)) {
      return state[sessionId]!;
    }

    final service = TerminalService();
    state = {...state, sessionId: service};
    return service;
  }

  /// Get terminal service if exists
  TerminalService? get(String sessionId) => state[sessionId];

  /// Check if terminal exists
  bool exists(String sessionId) => state.containsKey(sessionId);

  /// Start a new terminal session
  Future<TerminalService> startSession(TerminalConfig config) async {
    // Dispose existing session if any
    if (state.containsKey(config.sessionId)) {
      await stopSession(config.sessionId);
    }

    final service = TerminalService();
    state = {...state, config.sessionId: service};

    // await service.start(config);
    return service;
  }

  /// Stop a terminal session
  Future<void> stopSession(String sessionId) async {
    final service = state[sessionId];
    if (service != null) {
      // await service.stop();
      service.dispose();
      state = Map.from(state)..remove(sessionId);
    }
  }

  /// Kill a terminal session forcefully
  Future<void> killSession(String sessionId) async {
    final service = state[sessionId];
    if (service != null) {
      // await service.kill();
      service.dispose();
      state = Map.from(state)..remove(sessionId);
    }
  }

  /// Dispose a terminal without stopping (for cleanup)
  void disposeSession(String sessionId) {
    final service = state[sessionId];
    if (service != null) {
      service.dispose();
      state = Map.from(state)..remove(sessionId);
    }
  }

  /// Get all active session IDs
  List<String> get activeSessionIds => state.keys.toList();

  /// Dispose all terminals
  @override
  void dispose() {
    for (final service in state.values) {
      service.dispose();
    }
    super.dispose();
  }
}

/// Global terminal manager provider
final terminalManagerProvider =
    StateNotifierProvider<TerminalManager, Map<String, TerminalService>>((ref) {
  final manager = TerminalManager(ref);
  ref.onDispose(() => manager.dispose());
  return manager;
});

/// Provider for a specific terminal's state stream
/// Usage: ref.watch(terminalStateProvider('problem-P001'))
final terminalStateProvider =
    StreamProvider.family<TerminalSessionState?, String>((ref, sessionId) {
  final manager = ref.watch(terminalManagerProvider.notifier);
  final service = manager.get(sessionId);

  if (service == null) {
    return Stream.value(null);
  }

  // Return current state immediately, then stream updates
  return service.stateStream.map((state) => state as TerminalSessionState?);
});

/// Provider for checking if a terminal session is running
final terminalRunningProvider = Provider.family<bool, String>((ref, sessionId) {
  final terminals = ref.watch(terminalManagerProvider);
  final service = terminals[sessionId];
  return service?.isRunning ?? false;
});

/// Provider for terminal service (direct access)
/// Usage: ref.read(terminalServiceProvider('task-T001'))
final terminalServiceProvider =
    Provider.family<TerminalService?, String>((ref, sessionId) {
  final terminals = ref.watch(terminalManagerProvider);
  return terminals[sessionId];
});

/// Extension methods for easy terminal operations
extension TerminalManagerExtension on WidgetRef {
  /// Start a problem analysis terminal
  Future<TerminalService> startProblemAnalysis({
    required String problemId,
    required String workingDirectory,
    required String prompt,
  }) async {
    final manager = read(terminalManagerProvider.notifier);
    final mcpPath = read(mcpConfigPathProvider);

    final config = TerminalConfigFactory.forProblemAnalysis(
      problemId: problemId,
      workingDirectory: workingDirectory,
      prompt: prompt,
      mcpConfigPath: mcpPath,
    );

    return manager.startSession(config);
  }

  /// Start a task execution terminal
  Future<TerminalService> startTaskExecution({
    required String taskId,
    required String workingDirectory,
    required String prompt,
    bool yoloMode = false,
    bool useDocker = false,
  }) async {
    final manager = read(terminalManagerProvider.notifier);
    final mcpPath = read(mcpConfigPathProvider);

    final config = TerminalConfigFactory.forTaskExecution(
      taskId: taskId,
      workingDirectory: workingDirectory,
      prompt: prompt,
      mcpConfigPath: mcpPath,
      yoloMode: yoloMode,
      useDocker: useDocker,
    );

    return manager.startSession(config);
  }

  /// Stop a terminal session
  Future<void> stopTerminal(String sessionId) async {
    final manager = read(terminalManagerProvider.notifier);
    await manager.stopSession(sessionId);
  }

  /// Kill a terminal session
  Future<void> killTerminal(String sessionId) async {
    final manager = read(terminalManagerProvider.notifier);
    await manager.killSession(sessionId);
  }

  /// Get terminal service for a session
  TerminalService? getTerminal(String sessionId) {
    final manager = read(terminalManagerProvider.notifier);
    return manager.get(sessionId);
  }
}
