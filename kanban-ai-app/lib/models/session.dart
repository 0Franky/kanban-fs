import 'package:freezed_annotation/freezed_annotation.dart';

part 'session.freezed.dart';
part 'session.g.dart';

/// Event types in a session timeline
enum SessionEventType {
  @JsonValue('context_gathered')
  contextGathered,
  @JsonValue('analysis_started')
  analysisStarted,
  @JsonValue('analysis_complete')
  analysisComplete,
  @JsonValue('solution_proposed')
  solutionProposed,
  @JsonValue('code_generated')
  codeGenerated,
  @JsonValue('file_modified')
  fileModified,
  @JsonValue('file_created')
  fileCreated,
  @JsonValue('file_deleted')
  fileDeleted,
  @JsonValue('tests_started')
  testsStarted,
  @JsonValue('tests_completed')
  testsCompleted,
  @JsonValue('fix_applied')
  fixApplied,
  @JsonValue('error_occurred')
  errorOccurred,
  @JsonValue('checkpoint_reached')
  checkpointReached,
  @JsonValue('user_input')
  userInput,
  @JsonValue('agent_message')
  agentMessage,
}

/// Single event in the session timeline
@freezed
class SessionEvent with _$SessionEvent {
  const factory SessionEvent({
    required String id,
    @JsonKey(name: 'timestamp') required String timestamp,
    @JsonKey(name: 'type') required SessionEventType type,
    required String description,
    @JsonKey(name: 'offsetSeconds') @Default(0) int offsetSeconds,
    String? file,
    String? diff,
    Map<String, dynamic>? metadata,
  }) = _SessionEvent;

  factory SessionEvent.fromJson(Map<String, dynamic> json) =>
      _$SessionEventFromJson(json);
}

/// Test results summary in a session
@freezed
class SessionTestResults with _$SessionTestResults {
  const factory SessionTestResults({
    @Default(0) int passed,
    @Default(0) int failed,
    @Default(0) int skipped,
    @Default(0) int total,
    @JsonKey(name: 'durationMs') int? durationMs,
    @JsonKey(name: 'failedTests') @Default([]) List<String> failedTests,
  }) = _SessionTestResults;

  factory SessionTestResults.fromJson(Map<String, dynamic> json) =>
      _$SessionTestResultsFromJson(json);
}

/// File change recorded in a session
@freezed
class SessionFileChange with _$SessionFileChange {
  const factory SessionFileChange({
    required String path,
    required String action, // 'created', 'modified', 'deleted'
    @JsonKey(name: 'linesAdded') @Default(0) int linesAdded,
    @JsonKey(name: 'linesRemoved') @Default(0) int linesRemoved,
    String? diff,
    String? before,
    String? after,
  }) = _SessionFileChange;

  factory SessionFileChange.fromJson(Map<String, dynamic> json) =>
      _$SessionFileChangeFromJson(json);
}

/// Transcript message in a session
@freezed
class TranscriptMessage with _$TranscriptMessage {
  const factory TranscriptMessage({
    required String id,
    @JsonKey(name: 'timestamp') required String timestamp,
    required String role, // 'user', 'assistant', 'system'
    required String content,
    @JsonKey(name: 'toolCalls') @Default([]) List<String> toolCalls,
  }) = _TranscriptMessage;

  factory TranscriptMessage.fromJson(Map<String, dynamic> json) =>
      _$TranscriptMessageFromJson(json);
}

/// Session status
enum SessionStatus {
  @JsonValue('recording')
  recording,
  @JsonValue('completed')
  completed,
  @JsonValue('failed')
  failed,
  @JsonValue('cancelled')
  cancelled,
}

/// Complete session recording
@freezed
class Session with _$Session {
  const factory Session({
    required String id,
    @JsonKey(name: 'taskId') required String taskId,
    @JsonKey(name: 'problemId') String? problemId,
    @JsonKey(name: 'issueId') String? issueId,
    required String title,
    @Default(SessionStatus.recording) SessionStatus status,
    @JsonKey(name: 'startedAt') required String startedAt,
    @JsonKey(name: 'completedAt') String? completedAt,
    @JsonKey(name: 'durationSeconds') int? durationSeconds,
    @Default('claude-code') String agent,
    @Default([]) List<SessionEvent> events,
    @Default([]) List<TranscriptMessage> transcript,
    @JsonKey(name: 'fileChanges') @Default([]) List<SessionFileChange> fileChanges,
    @JsonKey(name: 'testResults') SessionTestResults? testResults,
    @JsonKey(name: 'filesGathered') @Default([]) List<String> filesGathered,
    String? summary,
    String? error,
    Map<String, dynamic>? metadata,
  }) = _Session;

  factory Session.fromJson(Map<String, dynamic> json) =>
      _$SessionFromJson(json);
}
