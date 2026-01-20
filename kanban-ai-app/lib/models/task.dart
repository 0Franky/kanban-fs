import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';
part 'task.g.dart';

/// Task status enum
enum TaskStatus {
  pending,
  running,
  completed,
  failed,
  @JsonValue('rolled_back')
  rolledBack,
  @JsonValue('waiting_approval')
  waitingApproval,
}

/// TDD information
@freezed
class TDDInfo with _$TDDInfo {
  const factory TDDInfo({
    @Default(false) bool enabled,
    @JsonKey(name: 'testFilesCreated') @Default([]) List<String> testFilesCreated,
    @JsonKey(name: 'testResults') TestResults? testResults,
    @JsonKey(name: 'fixAttempts') @Default(0) int fixAttempts,
  }) = _TDDInfo;

  factory TDDInfo.fromJson(Map<String, dynamic> json) => _$TDDInfoFromJson(json);
}

/// Test results tracking
@freezed
class TestResults with _$TestResults {
  const factory TestResults({
    @JsonKey(name: 'initialRun') TestRun? initialRun,
    @JsonKey(name: 'afterImplementation') TestRun? afterImplementation,
    @JsonKey(name: 'fullSuite') TestRun? fullSuite,
  }) = _TestResults;

  factory TestResults.fromJson(Map<String, dynamic> json) =>
      _$TestResultsFromJson(json);
}

/// Individual test run
@freezed
class TestRun with _$TestRun {
  const factory TestRun({
    @Default(0) int passed,
    @Default(0) int failed,
    @Default(0) int total,
  }) = _TestRun;

  factory TestRun.fromJson(Map<String, dynamic> json) => _$TestRunFromJson(json);
}

/// Task execution tracking
@freezed
class TaskExecution with _$TaskExecution {
  const factory TaskExecution({
    @JsonKey(name: 'startedAt') String? startedAt,
    @JsonKey(name: 'completedAt') String? completedAt,
    @JsonKey(name: 'durationSeconds') int? durationSeconds,
    @Default('claude-code') String agent,
    @JsonKey(name: 'sessionFile') String? sessionFile,
  }) = _TaskExecution;

  factory TaskExecution.fromJson(Map<String, dynamic> json) =>
      _$TaskExecutionFromJson(json);
}

/// File modification tracking
@freezed
class FileModification with _$FileModification {
  const factory FileModification({
    required String path,
    String? diff,
    required String action,
  }) = _FileModification;

  factory FileModification.fromJson(Map<String, dynamic> json) =>
      _$FileModificationFromJson(json);
}

/// Task execution result
@freezed
class TaskResult with _$TaskResult {
  const factory TaskResult({
    @Default(false) bool success,
    @JsonKey(name: 'filesModified') @Default([]) List<FileModification> filesModified,
    @JsonKey(name: 'testsRun') int? testsRun,
    @JsonKey(name: 'testsPassed') int? testsPassed,
    @JsonKey(name: 'commitHash') String? commitHash,
    String? error,
  }) = _TaskResult;

  factory TaskResult.fromJson(Map<String, dynamic> json) =>
      _$TaskResultFromJson(json);
}

/// Rollback information
@freezed
class TaskRollback with _$TaskRollback {
  const factory TaskRollback({
    @Default(false) bool available,
    @JsonKey(name: 'filesBackup') @Default([]) List<String> filesBackup,
  }) = _TaskRollback;

  factory TaskRollback.fromJson(Map<String, dynamic> json) =>
      _$TaskRollbackFromJson(json);
}

/// Structural change warning
@freezed
class StructuralChangeWarning with _$StructuralChangeWarning {
  const factory StructuralChangeWarning({
    required String type,
    required String severity,
    required String description,
    @JsonKey(name: 'affectedFiles') @Default([]) List<String> affectedFiles,
    @JsonKey(name: 'suggestedApproach') required String suggestedApproach,
  }) = _StructuralChangeWarning;

  factory StructuralChangeWarning.fromJson(Map<String, dynamic> json) =>
      _$StructuralChangeWarningFromJson(json);
}

/// Main Task model
@freezed
class Task with _$Task {
  const factory Task({
    required String id,
    @JsonKey(name: 'issueId') required String issueId,
    @JsonKey(name: 'problemId') required String problemId,
    required String title,
    required TaskStatus status,
    required String repo,
    @JsonKey(name: 'workingDirectory') required String workingDirectory,
    required String prompt,
    @JsonKey(name: 'contextFiles') @Default([]) List<String> contextFiles,
    @JsonKey(name: 'acceptanceCriteria') List<String>? acceptanceCriteria,
    TDDInfo? tdd,
    TaskExecution? execution,
    TaskResult? result,
    TaskRollback? rollback,
    @JsonKey(name: 'structuralWarning') StructuralChangeWarning? structuralWarning,
    required String created,
    String? updated,
  }) = _Task;

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}
