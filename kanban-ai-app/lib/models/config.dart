import 'package:freezed_annotation/freezed_annotation.dart';

part 'config.freezed.dart';
part 'config.g.dart';

/// Repository type
enum RepoType {
  service,
  library,
  docs,
  infrastructure,
  frontend,
  mobile,
}

/// Repository configuration
@freezed
class RepoConfig with _$RepoConfig {
  const factory RepoConfig({
    required String path,
    @Default([]) List<String> tags,
    @Default(RepoType.service) RepoType type,
    @Default('') String description,
    @JsonKey(name: 'descriptionUpdated') String? descriptionUpdated,
    @JsonKey(name: 'criticalFiles') List<String>? criticalFiles,
    @JsonKey(name: 'testCommand') String? testCommand,
    @JsonKey(name: 'buildCommand') String? buildCommand,
    @JsonKey(name: 'readonly') @Default(false) bool readonly,
  }) = _RepoConfig;

  factory RepoConfig.fromJson(Map<String, dynamic> json) =>
      _$RepoConfigFromJson(json);
}

/// Execution configuration for Claude terminal
@freezed
class ExecutionConfig with _$ExecutionConfig {
  const factory ExecutionConfig({
    /// Enable YOLO mode (skip permissions)
    @JsonKey(name: 'yoloMode') @Default(false) bool yoloMode,
    /// Run Claude in Docker sandbox
    @JsonKey(name: 'useDocker') @Default(false) bool useDocker,
    /// Docker image to use (when useDocker is true)
    @JsonKey(name: 'dockerImage') @Default('anthropic/claude-code:latest') String dockerImage,
    /// Path to MCP config file
    @JsonKey(name: 'mcpConfigPath') String? mcpConfigPath,
    /// Network mode for Docker (none, host, bridge)
    @JsonKey(name: 'networkMode') @Default('none') String networkMode,
    /// Timeout in seconds (0 = no timeout)
    @JsonKey(name: 'timeoutSeconds') @Default(0) int timeoutSeconds,
  }) = _ExecutionConfig;

  factory ExecutionConfig.fromJson(Map<String, dynamic> json) =>
      _$ExecutionConfigFromJson(json);
}

/// Checkpoint configuration
@freezed
class CheckpointConfig with _$CheckpointConfig {
  const factory CheckpointConfig({
    required String stage,
    @JsonKey(name: 'requireApproval') @Default(false) bool requireApproval,
    String? description,
    String? trigger,
    @JsonKey(name: 'showWarning') @Default(false) bool showWarning,
    String? condition,
    List<String>? roles,
  }) = _CheckpointConfig;

  factory CheckpointConfig.fromJson(Map<String, dynamic> json) =>
      _$CheckpointConfigFromJson(json);
}

/// Main Kanban configuration
@freezed
class KanbanConfig with _$KanbanConfig {
  const factory KanbanConfig({
    @Default('1.0.0') String version,
    @JsonKey(name: 'projectName') @Default('') String projectName,
    @Default({}) Map<String, RepoConfig> repos,
    @Default([]) List<CheckpointConfig> checkpoints,
    @JsonKey(name: 'kanbanColumns')
    @Default(['Backlog', 'Todo', 'In Progress', 'Review', 'Done'])
    List<String> kanbanColumns,
    @JsonKey(name: 'defaultAgent') @Default('claude-code') String defaultAgent,
    /// Execution configuration for Claude terminal
    @JsonKey(name: 'execution') @Default(ExecutionConfig()) ExecutionConfig execution,
  }) = _KanbanConfig;

  factory KanbanConfig.fromJson(Map<String, dynamic> json) =>
      _$KanbanConfigFromJson(json);
}
