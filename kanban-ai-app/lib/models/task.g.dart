// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TDDInfoImpl _$$TDDInfoImplFromJson(Map<String, dynamic> json) =>
    _$TDDInfoImpl(
      enabled: json['enabled'] as bool? ?? false,
      testFilesCreated:
          (json['testFilesCreated'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      testResults: json['testResults'] == null
          ? null
          : TestResults.fromJson(json['testResults'] as Map<String, dynamic>),
      fixAttempts: (json['fixAttempts'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TDDInfoImplToJson(_$TDDInfoImpl instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'testFilesCreated': instance.testFilesCreated,
      'testResults': instance.testResults,
      'fixAttempts': instance.fixAttempts,
    };

_$TestResultsImpl _$$TestResultsImplFromJson(Map<String, dynamic> json) =>
    _$TestResultsImpl(
      initialRun: json['initialRun'] == null
          ? null
          : TestRun.fromJson(json['initialRun'] as Map<String, dynamic>),
      afterImplementation: json['afterImplementation'] == null
          ? null
          : TestRun.fromJson(
              json['afterImplementation'] as Map<String, dynamic>,
            ),
      fullSuite: json['fullSuite'] == null
          ? null
          : TestRun.fromJson(json['fullSuite'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$TestResultsImplToJson(_$TestResultsImpl instance) =>
    <String, dynamic>{
      'initialRun': instance.initialRun,
      'afterImplementation': instance.afterImplementation,
      'fullSuite': instance.fullSuite,
    };

_$TestRunImpl _$$TestRunImplFromJson(Map<String, dynamic> json) =>
    _$TestRunImpl(
      passed: (json['passed'] as num?)?.toInt() ?? 0,
      failed: (json['failed'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$TestRunImplToJson(_$TestRunImpl instance) =>
    <String, dynamic>{
      'passed': instance.passed,
      'failed': instance.failed,
      'total': instance.total,
    };

_$TaskExecutionImpl _$$TaskExecutionImplFromJson(Map<String, dynamic> json) =>
    _$TaskExecutionImpl(
      startedAt: json['startedAt'] as String?,
      completedAt: json['completedAt'] as String?,
      durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
      agent: json['agent'] as String? ?? 'claude-code',
      sessionFile: json['sessionFile'] as String?,
    );

Map<String, dynamic> _$$TaskExecutionImplToJson(_$TaskExecutionImpl instance) =>
    <String, dynamic>{
      'startedAt': instance.startedAt,
      'completedAt': instance.completedAt,
      'durationSeconds': instance.durationSeconds,
      'agent': instance.agent,
      'sessionFile': instance.sessionFile,
    };

_$FileModificationImpl _$$FileModificationImplFromJson(
  Map<String, dynamic> json,
) => _$FileModificationImpl(
  path: json['path'] as String,
  diff: json['diff'] as String?,
  action: json['action'] as String,
);

Map<String, dynamic> _$$FileModificationImplToJson(
  _$FileModificationImpl instance,
) => <String, dynamic>{
  'path': instance.path,
  'diff': instance.diff,
  'action': instance.action,
};

_$TaskResultImpl _$$TaskResultImplFromJson(Map<String, dynamic> json) =>
    _$TaskResultImpl(
      success: json['success'] as bool? ?? false,
      filesModified:
          (json['filesModified'] as List<dynamic>?)
              ?.map((e) => FileModification.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      testsRun: (json['testsRun'] as num?)?.toInt(),
      testsPassed: (json['testsPassed'] as num?)?.toInt(),
      commitHash: json['commitHash'] as String?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$TaskResultImplToJson(_$TaskResultImpl instance) =>
    <String, dynamic>{
      'success': instance.success,
      'filesModified': instance.filesModified,
      'testsRun': instance.testsRun,
      'testsPassed': instance.testsPassed,
      'commitHash': instance.commitHash,
      'error': instance.error,
    };

_$TaskRollbackImpl _$$TaskRollbackImplFromJson(Map<String, dynamic> json) =>
    _$TaskRollbackImpl(
      available: json['available'] as bool? ?? false,
      filesBackup:
          (json['filesBackup'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$TaskRollbackImplToJson(_$TaskRollbackImpl instance) =>
    <String, dynamic>{
      'available': instance.available,
      'filesBackup': instance.filesBackup,
    };

_$StructuralChangeWarningImpl _$$StructuralChangeWarningImplFromJson(
  Map<String, dynamic> json,
) => _$StructuralChangeWarningImpl(
  type: json['type'] as String,
  severity: json['severity'] as String,
  description: json['description'] as String,
  affectedFiles:
      (json['affectedFiles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  suggestedApproach: json['suggestedApproach'] as String,
);

Map<String, dynamic> _$$StructuralChangeWarningImplToJson(
  _$StructuralChangeWarningImpl instance,
) => <String, dynamic>{
  'type': instance.type,
  'severity': instance.severity,
  'description': instance.description,
  'affectedFiles': instance.affectedFiles,
  'suggestedApproach': instance.suggestedApproach,
};

_$TaskImpl _$$TaskImplFromJson(Map<String, dynamic> json) => _$TaskImpl(
  id: json['id'] as String,
  issueId: json['issueId'] as String,
  problemId: json['problemId'] as String,
  title: json['title'] as String,
  status: $enumDecode(_$TaskStatusEnumMap, json['status']),
  repo: json['repo'] as String,
  workingDirectory: json['workingDirectory'] as String,
  prompt: json['prompt'] as String,
  contextFiles:
      (json['contextFiles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  acceptanceCriteria: (json['acceptanceCriteria'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  tdd: json['tdd'] == null
      ? null
      : TDDInfo.fromJson(json['tdd'] as Map<String, dynamic>),
  execution: json['execution'] == null
      ? null
      : TaskExecution.fromJson(json['execution'] as Map<String, dynamic>),
  result: json['result'] == null
      ? null
      : TaskResult.fromJson(json['result'] as Map<String, dynamic>),
  rollback: json['rollback'] == null
      ? null
      : TaskRollback.fromJson(json['rollback'] as Map<String, dynamic>),
  structuralWarning: json['structuralWarning'] == null
      ? null
      : StructuralChangeWarning.fromJson(
          json['structuralWarning'] as Map<String, dynamic>,
        ),
  created: json['created'] as String,
  updated: json['updated'] as String?,
);

Map<String, dynamic> _$$TaskImplToJson(_$TaskImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'issueId': instance.issueId,
      'problemId': instance.problemId,
      'title': instance.title,
      'status': _$TaskStatusEnumMap[instance.status]!,
      'repo': instance.repo,
      'workingDirectory': instance.workingDirectory,
      'prompt': instance.prompt,
      'contextFiles': instance.contextFiles,
      'acceptanceCriteria': instance.acceptanceCriteria,
      'tdd': instance.tdd,
      'execution': instance.execution,
      'result': instance.result,
      'rollback': instance.rollback,
      'structuralWarning': instance.structuralWarning,
      'created': instance.created,
      'updated': instance.updated,
    };

const _$TaskStatusEnumMap = {
  TaskStatus.pending: 'pending',
  TaskStatus.running: 'running',
  TaskStatus.completed: 'completed',
  TaskStatus.failed: 'failed',
  TaskStatus.rolledBack: 'rolled_back',
  TaskStatus.waitingApproval: 'waiting_approval',
};
