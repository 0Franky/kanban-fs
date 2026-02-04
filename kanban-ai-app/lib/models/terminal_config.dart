import 'package:freezed_annotation/freezed_annotation.dart';

part 'terminal_config.freezed.dart';
part 'terminal_config.g.dart';

/// Execution mode for Claude terminal
enum ExecutionMode {
  /// Normal interactive mode with permission prompts
  safe,
  /// YOLO mode in Docker container (recommended for autonomous execution)
  @JsonValue('yolo_sandbox')
  yoloSandbox,
  /// YOLO mode native (dangerous - expert users only)
  @JsonValue('yolo_native')
  yoloNative,
}

/// Network mode for Docker containers
enum NetworkMode {
  /// No network access
  none,
  /// Host network (full access)
  host,
  /// Isolated bridge network
  bridge,
}

/// Terminal session status
enum TerminalStatus {
  /// Terminal created but not started
  idle,
  /// Process starting up
  starting,
  /// Process running
  running,
  /// Process completed successfully
  completed,
  /// Process failed with error
  failed,
  /// Process was killed by user
  killed,
}

/// Terminal session type - determines context and behavior
enum TerminalSessionType {
  /// Problem analysis session
  @JsonValue('problem_analysis')
  problemAnalysis,
  /// Task execution session
  @JsonValue('task_execution')
  taskExecution,
  /// Generic Claude session
  generic,
}

/// Configuration for a terminal execution session
@freezed
class TerminalConfig with _$TerminalConfig {
  const factory TerminalConfig({
    /// Unique session ID (e.g., "problem-P001", "task-T001")
    required String sessionId,

    /// Type of session
    @Default(TerminalSessionType.generic) TerminalSessionType sessionType,

    /// Associated entity ID (problemId or taskId)
    String? entityId,

    /// Working directory for the process
    required String workingDirectory,

    /// Initial prompt to send to Claude
    String? initialPrompt,

    /// Execution mode
    @Default(ExecutionMode.safe) ExecutionMode mode,

    /// Use Docker container
    @Default(false) bool useDocker,

    /// Docker image to use (if useDocker is true)
    String? dockerImage,

    /// Volume mounts for Docker
    @Default([]) List<VolumeMount> volumeMounts,

    /// Network mode for Docker
    @Default(NetworkMode.bridge) NetworkMode networkMode,

    /// Environment variables
    @Default({}) Map<String, String> environment,

    /// MCP config file path
    String? mcpConfigPath,

    /// Timeout duration in seconds (0 = no timeout)
    @Default(0) int timeoutSeconds,

    /// Terminal columns
    @Default(120) int columns,

    /// Terminal rows
    @Default(30) int rows,

    /// Scrollback buffer lines
    @Default(10000) int scrollbackLines,
  }) = _TerminalConfig;

  factory TerminalConfig.fromJson(Map<String, dynamic> json) =>
      _$TerminalConfigFromJson(json);
}

/// Docker volume mount configuration
@freezed
class VolumeMount with _$VolumeMount {
  const factory VolumeMount({
    /// Host path
    required String hostPath,

    /// Container path
    required String containerPath,

    /// Read-only mount
    @Default(false) bool readOnly,
  }) = _VolumeMount;

  factory VolumeMount.fromJson(Map<String, dynamic> json) =>
      _$VolumeMountFromJson(json);
}

/// Current state of a terminal session
/// Named TerminalSessionState to avoid conflict with xterm's TerminalState
@freezed
class TerminalSessionState with _$TerminalSessionState {
  const factory TerminalSessionState({
    /// Terminal configuration
    required TerminalConfig config,

    /// Current status
    @Default(TerminalStatus.idle) TerminalStatus status,

    /// Process exit code (null if still running)
    int? exitCode,

    /// Error message if failed
    String? errorMessage,

    /// Start timestamp
    String? startedAt,

    /// End timestamp
    String? completedAt,
  }) = _TerminalSessionState;

  factory TerminalSessionState.fromJson(Map<String, dynamic> json) =>
      _$TerminalSessionStateFromJson(json);
}

/// Factory methods for common terminal configurations
extension TerminalConfigFactory on TerminalConfig {
  /// Create config for problem analysis
  static TerminalConfig forProblemAnalysis({
    required String problemId,
    required String workingDirectory,
    required String prompt,
    String? mcpConfigPath,
  }) {
    return TerminalConfig(
      sessionId: 'problem-$problemId',
      sessionType: TerminalSessionType.problemAnalysis,
      entityId: problemId,
      workingDirectory: workingDirectory,
      initialPrompt: prompt,
      mcpConfigPath: mcpConfigPath,
      mode: ExecutionMode.safe,
    );
  }

  /// Create config for task execution
  static TerminalConfig forTaskExecution({
    required String taskId,
    required String workingDirectory,
    required String prompt,
    String? mcpConfigPath,
    bool yoloMode = false,
    bool useDocker = false,
  }) {
    return TerminalConfig(
      sessionId: 'task-$taskId',
      sessionType: TerminalSessionType.taskExecution,
      entityId: taskId,
      workingDirectory: workingDirectory,
      initialPrompt: prompt,
      mcpConfigPath: mcpConfigPath,
      mode: yoloMode
          ? (useDocker ? ExecutionMode.yoloSandbox : ExecutionMode.yoloNative)
          : ExecutionMode.safe,
      useDocker: useDocker,
    );
  }
}
