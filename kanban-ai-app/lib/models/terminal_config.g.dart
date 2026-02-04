// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terminal_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TerminalConfigImpl _$$TerminalConfigImplFromJson(Map<String, dynamic> json) =>
    _$TerminalConfigImpl(
      sessionId: json['sessionId'] as String,
      sessionType:
          $enumDecodeNullable(
            _$TerminalSessionTypeEnumMap,
            json['sessionType'],
          ) ??
          TerminalSessionType.generic,
      entityId: json['entityId'] as String?,
      workingDirectory: json['workingDirectory'] as String,
      initialPrompt: json['initialPrompt'] as String?,
      mode:
          $enumDecodeNullable(_$ExecutionModeEnumMap, json['mode']) ??
          ExecutionMode.safe,
      useDocker: json['useDocker'] as bool? ?? false,
      dockerImage: json['dockerImage'] as String?,
      volumeMounts:
          (json['volumeMounts'] as List<dynamic>?)
              ?.map((e) => VolumeMount.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      networkMode:
          $enumDecodeNullable(_$NetworkModeEnumMap, json['networkMode']) ??
          NetworkMode.bridge,
      environment:
          (json['environment'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      mcpConfigPath: json['mcpConfigPath'] as String?,
      timeoutSeconds: (json['timeoutSeconds'] as num?)?.toInt() ?? 0,
      columns: (json['columns'] as num?)?.toInt() ?? 120,
      rows: (json['rows'] as num?)?.toInt() ?? 30,
      scrollbackLines: (json['scrollbackLines'] as num?)?.toInt() ?? 10000,
    );

Map<String, dynamic> _$$TerminalConfigImplToJson(
  _$TerminalConfigImpl instance,
) => <String, dynamic>{
  'sessionId': instance.sessionId,
  'sessionType': _$TerminalSessionTypeEnumMap[instance.sessionType]!,
  'entityId': instance.entityId,
  'workingDirectory': instance.workingDirectory,
  'initialPrompt': instance.initialPrompt,
  'mode': _$ExecutionModeEnumMap[instance.mode]!,
  'useDocker': instance.useDocker,
  'dockerImage': instance.dockerImage,
  'volumeMounts': instance.volumeMounts,
  'networkMode': _$NetworkModeEnumMap[instance.networkMode]!,
  'environment': instance.environment,
  'mcpConfigPath': instance.mcpConfigPath,
  'timeoutSeconds': instance.timeoutSeconds,
  'columns': instance.columns,
  'rows': instance.rows,
  'scrollbackLines': instance.scrollbackLines,
};

const _$TerminalSessionTypeEnumMap = {
  TerminalSessionType.problemAnalysis: 'problem_analysis',
  TerminalSessionType.taskExecution: 'task_execution',
  TerminalSessionType.generic: 'generic',
};

const _$ExecutionModeEnumMap = {
  ExecutionMode.safe: 'safe',
  ExecutionMode.yoloSandbox: 'yolo_sandbox',
  ExecutionMode.yoloNative: 'yolo_native',
};

const _$NetworkModeEnumMap = {
  NetworkMode.none: 'none',
  NetworkMode.host: 'host',
  NetworkMode.bridge: 'bridge',
};

_$VolumeMountImpl _$$VolumeMountImplFromJson(Map<String, dynamic> json) =>
    _$VolumeMountImpl(
      hostPath: json['hostPath'] as String,
      containerPath: json['containerPath'] as String,
      readOnly: json['readOnly'] as bool? ?? false,
    );

Map<String, dynamic> _$$VolumeMountImplToJson(_$VolumeMountImpl instance) =>
    <String, dynamic>{
      'hostPath': instance.hostPath,
      'containerPath': instance.containerPath,
      'readOnly': instance.readOnly,
    };

_$TerminalSessionStateImpl _$$TerminalSessionStateImplFromJson(
  Map<String, dynamic> json,
) => _$TerminalSessionStateImpl(
  config: TerminalConfig.fromJson(json['config'] as Map<String, dynamic>),
  status:
      $enumDecodeNullable(_$TerminalStatusEnumMap, json['status']) ??
      TerminalStatus.idle,
  exitCode: (json['exitCode'] as num?)?.toInt(),
  errorMessage: json['errorMessage'] as String?,
  startedAt: json['startedAt'] as String?,
  completedAt: json['completedAt'] as String?,
);

Map<String, dynamic> _$$TerminalSessionStateImplToJson(
  _$TerminalSessionStateImpl instance,
) => <String, dynamic>{
  'config': instance.config,
  'status': _$TerminalStatusEnumMap[instance.status]!,
  'exitCode': instance.exitCode,
  'errorMessage': instance.errorMessage,
  'startedAt': instance.startedAt,
  'completedAt': instance.completedAt,
};

const _$TerminalStatusEnumMap = {
  TerminalStatus.idle: 'idle',
  TerminalStatus.starting: 'starting',
  TerminalStatus.running: 'running',
  TerminalStatus.completed: 'completed',
  TerminalStatus.failed: 'failed',
  TerminalStatus.killed: 'killed',
};
