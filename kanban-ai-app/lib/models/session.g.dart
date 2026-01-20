// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SessionEventImpl _$$SessionEventImplFromJson(Map<String, dynamic> json) =>
    _$SessionEventImpl(
      id: json['id'] as String,
      timestamp: json['timestamp'] as String,
      type: $enumDecode(_$SessionEventTypeEnumMap, json['type']),
      description: json['description'] as String,
      offsetSeconds: (json['offsetSeconds'] as num?)?.toInt() ?? 0,
      file: json['file'] as String?,
      diff: json['diff'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$SessionEventImplToJson(_$SessionEventImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timestamp': instance.timestamp,
      'type': _$SessionEventTypeEnumMap[instance.type]!,
      'description': instance.description,
      'offsetSeconds': instance.offsetSeconds,
      'file': instance.file,
      'diff': instance.diff,
      'metadata': instance.metadata,
    };

const _$SessionEventTypeEnumMap = {
  SessionEventType.contextGathered: 'context_gathered',
  SessionEventType.analysisStarted: 'analysis_started',
  SessionEventType.analysisComplete: 'analysis_complete',
  SessionEventType.solutionProposed: 'solution_proposed',
  SessionEventType.codeGenerated: 'code_generated',
  SessionEventType.fileModified: 'file_modified',
  SessionEventType.fileCreated: 'file_created',
  SessionEventType.fileDeleted: 'file_deleted',
  SessionEventType.testsStarted: 'tests_started',
  SessionEventType.testsCompleted: 'tests_completed',
  SessionEventType.fixApplied: 'fix_applied',
  SessionEventType.errorOccurred: 'error_occurred',
  SessionEventType.checkpointReached: 'checkpoint_reached',
  SessionEventType.userInput: 'user_input',
  SessionEventType.agentMessage: 'agent_message',
};

_$SessionTestResultsImpl _$$SessionTestResultsImplFromJson(
  Map<String, dynamic> json,
) => _$SessionTestResultsImpl(
  passed: (json['passed'] as num?)?.toInt() ?? 0,
  failed: (json['failed'] as num?)?.toInt() ?? 0,
  skipped: (json['skipped'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
  durationMs: (json['durationMs'] as num?)?.toInt(),
  failedTests:
      (json['failedTests'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$$SessionTestResultsImplToJson(
  _$SessionTestResultsImpl instance,
) => <String, dynamic>{
  'passed': instance.passed,
  'failed': instance.failed,
  'skipped': instance.skipped,
  'total': instance.total,
  'durationMs': instance.durationMs,
  'failedTests': instance.failedTests,
};

_$SessionFileChangeImpl _$$SessionFileChangeImplFromJson(
  Map<String, dynamic> json,
) => _$SessionFileChangeImpl(
  path: json['path'] as String,
  action: json['action'] as String,
  linesAdded: (json['linesAdded'] as num?)?.toInt() ?? 0,
  linesRemoved: (json['linesRemoved'] as num?)?.toInt() ?? 0,
  diff: json['diff'] as String?,
  before: json['before'] as String?,
  after: json['after'] as String?,
);

Map<String, dynamic> _$$SessionFileChangeImplToJson(
  _$SessionFileChangeImpl instance,
) => <String, dynamic>{
  'path': instance.path,
  'action': instance.action,
  'linesAdded': instance.linesAdded,
  'linesRemoved': instance.linesRemoved,
  'diff': instance.diff,
  'before': instance.before,
  'after': instance.after,
};

_$TranscriptMessageImpl _$$TranscriptMessageImplFromJson(
  Map<String, dynamic> json,
) => _$TranscriptMessageImpl(
  id: json['id'] as String,
  timestamp: json['timestamp'] as String,
  role: json['role'] as String,
  content: json['content'] as String,
  toolCalls:
      (json['toolCalls'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$TranscriptMessageImplToJson(
  _$TranscriptMessageImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'timestamp': instance.timestamp,
  'role': instance.role,
  'content': instance.content,
  'toolCalls': instance.toolCalls,
};

_$SessionImpl _$$SessionImplFromJson(
  Map<String, dynamic> json,
) => _$SessionImpl(
  id: json['id'] as String,
  taskId: json['taskId'] as String,
  problemId: json['problemId'] as String?,
  issueId: json['issueId'] as String?,
  title: json['title'] as String,
  status:
      $enumDecodeNullable(_$SessionStatusEnumMap, json['status']) ??
      SessionStatus.recording,
  startedAt: json['startedAt'] as String,
  completedAt: json['completedAt'] as String?,
  durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
  agent: json['agent'] as String? ?? 'claude-code',
  events:
      (json['events'] as List<dynamic>?)
          ?.map((e) => SessionEvent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  transcript:
      (json['transcript'] as List<dynamic>?)
          ?.map((e) => TranscriptMessage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  fileChanges:
      (json['fileChanges'] as List<dynamic>?)
          ?.map((e) => SessionFileChange.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  testResults: json['testResults'] == null
      ? null
      : SessionTestResults.fromJson(
          json['testResults'] as Map<String, dynamic>,
        ),
  filesGathered:
      (json['filesGathered'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  summary: json['summary'] as String?,
  error: json['error'] as String?,
  metadata: json['metadata'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$$SessionImplToJson(_$SessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taskId': instance.taskId,
      'problemId': instance.problemId,
      'issueId': instance.issueId,
      'title': instance.title,
      'status': _$SessionStatusEnumMap[instance.status]!,
      'startedAt': instance.startedAt,
      'completedAt': instance.completedAt,
      'durationSeconds': instance.durationSeconds,
      'agent': instance.agent,
      'events': instance.events,
      'transcript': instance.transcript,
      'fileChanges': instance.fileChanges,
      'testResults': instance.testResults,
      'filesGathered': instance.filesGathered,
      'summary': instance.summary,
      'error': instance.error,
      'metadata': instance.metadata,
    };

const _$SessionStatusEnumMap = {
  SessionStatus.recording: 'recording',
  SessionStatus.completed: 'completed',
  SessionStatus.failed: 'failed',
  SessionStatus.cancelled: 'cancelled',
};
