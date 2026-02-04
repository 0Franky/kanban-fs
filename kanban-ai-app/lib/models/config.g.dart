// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RepoConfigImpl _$$RepoConfigImplFromJson(Map<String, dynamic> json) =>
    _$RepoConfigImpl(
      path: json['path'] as String,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      type:
          $enumDecodeNullable(_$RepoTypeEnumMap, json['type']) ??
          RepoType.service,
      description: json['description'] as String? ?? '',
      descriptionUpdated: json['descriptionUpdated'] as String?,
      criticalFiles: (json['criticalFiles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      testCommand: json['testCommand'] as String?,
      buildCommand: json['buildCommand'] as String?,
      readonly: json['readonly'] as bool? ?? false,
    );

Map<String, dynamic> _$$RepoConfigImplToJson(_$RepoConfigImpl instance) =>
    <String, dynamic>{
      'path': instance.path,
      'tags': instance.tags,
      'type': _$RepoTypeEnumMap[instance.type]!,
      'description': instance.description,
      'descriptionUpdated': instance.descriptionUpdated,
      'criticalFiles': instance.criticalFiles,
      'testCommand': instance.testCommand,
      'buildCommand': instance.buildCommand,
      'readonly': instance.readonly,
    };

const _$RepoTypeEnumMap = {
  RepoType.service: 'service',
  RepoType.library: 'library',
  RepoType.docs: 'docs',
  RepoType.infrastructure: 'infrastructure',
  RepoType.frontend: 'frontend',
  RepoType.mobile: 'mobile',
};

_$ExecutionConfigImpl _$$ExecutionConfigImplFromJson(
  Map<String, dynamic> json,
) => _$ExecutionConfigImpl(
  yoloMode: json['yoloMode'] as bool? ?? false,
  useDocker: json['useDocker'] as bool? ?? false,
  dockerImage: json['dockerImage'] as String? ?? 'anthropic/claude-code:latest',
  mcpConfigPath: json['mcpConfigPath'] as String?,
  networkMode: json['networkMode'] as String? ?? 'none',
  timeoutSeconds: (json['timeoutSeconds'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$ExecutionConfigImplToJson(
  _$ExecutionConfigImpl instance,
) => <String, dynamic>{
  'yoloMode': instance.yoloMode,
  'useDocker': instance.useDocker,
  'dockerImage': instance.dockerImage,
  'mcpConfigPath': instance.mcpConfigPath,
  'networkMode': instance.networkMode,
  'timeoutSeconds': instance.timeoutSeconds,
};

_$CheckpointConfigImpl _$$CheckpointConfigImplFromJson(
  Map<String, dynamic> json,
) => _$CheckpointConfigImpl(
  stage: json['stage'] as String,
  requireApproval: json['requireApproval'] as bool? ?? false,
  description: json['description'] as String?,
  trigger: json['trigger'] as String?,
  showWarning: json['showWarning'] as bool? ?? false,
  condition: json['condition'] as String?,
  roles: (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$CheckpointConfigImplToJson(
  _$CheckpointConfigImpl instance,
) => <String, dynamic>{
  'stage': instance.stage,
  'requireApproval': instance.requireApproval,
  'description': instance.description,
  'trigger': instance.trigger,
  'showWarning': instance.showWarning,
  'condition': instance.condition,
  'roles': instance.roles,
};

_$KanbanConfigImpl _$$KanbanConfigImplFromJson(Map<String, dynamic> json) =>
    _$KanbanConfigImpl(
      version: json['version'] as String? ?? '1.0.0',
      projectName: json['projectName'] as String? ?? '',
      repos:
          (json['repos'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, RepoConfig.fromJson(e as Map<String, dynamic>)),
          ) ??
          const {},
      checkpoints:
          (json['checkpoints'] as List<dynamic>?)
              ?.map((e) => CheckpointConfig.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      kanbanColumns:
          (json['kanbanColumns'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const ['Backlog', 'Todo', 'In Progress', 'Review', 'Done'],
      defaultAgent: json['defaultAgent'] as String? ?? 'claude-code',
      execution: json['execution'] == null
          ? const ExecutionConfig()
          : ExecutionConfig.fromJson(json['execution'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$KanbanConfigImplToJson(_$KanbanConfigImpl instance) =>
    <String, dynamic>{
      'version': instance.version,
      'projectName': instance.projectName,
      'repos': instance.repos,
      'checkpoints': instance.checkpoints,
      'kanbanColumns': instance.kanbanColumns,
      'defaultAgent': instance.defaultAgent,
      'execution': instance.execution,
    };
