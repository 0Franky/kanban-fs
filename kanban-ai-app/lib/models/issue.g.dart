// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IssueContextImpl _$$IssueContextImplFromJson(Map<String, dynamic> json) =>
    _$IssueContextImpl(
      filesToRead:
          (json['filesToRead'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      lessonsRelevant:
          (json['lessonsRelevant'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$IssueContextImplToJson(_$IssueContextImpl instance) =>
    <String, dynamic>{
      'filesToRead': instance.filesToRead,
      'lessonsRelevant': instance.lessonsRelevant,
    };

_$IssueMetadataImpl _$$IssueMetadataImplFromJson(Map<String, dynamic> json) =>
    _$IssueMetadataImpl(
      complexity:
          $enumDecodeNullable(_$ComplexityEnumMap, json['complexity']) ??
          Complexity.m,
      risk: (json['risk'] as num?)?.toInt() ?? 5,
      estimatedFilesChanged:
          (json['estimatedFilesChanged'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$$IssueMetadataImplToJson(_$IssueMetadataImpl instance) =>
    <String, dynamic>{
      'complexity': _$ComplexityEnumMap[instance.complexity]!,
      'risk': instance.risk,
      'estimatedFilesChanged': instance.estimatedFilesChanged,
    };

const _$ComplexityEnumMap = {
  Complexity.xs: 'XS',
  Complexity.s: 'S',
  Complexity.m: 'M',
  Complexity.l: 'L',
  Complexity.xl: 'XL',
};

_$IssueImpl _$$IssueImplFromJson(Map<String, dynamic> json) => _$IssueImpl(
  id: json['id'] as String,
  problemId: json['problemId'] as String,
  title: json['title'] as String,
  status: $enumDecode(_$IssueStatusEnumMap, json['status']),
  repo: json['repo'] as String,
  targetFiles:
      (json['targetFiles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  description: json['description'] as String,
  acceptanceCriteria:
      (json['acceptanceCriteria'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  dependencies:
      (json['dependencies'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  dependents:
      (json['dependents'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  order: (json['order'] as num?)?.toInt() ?? 0,
  context: IssueContext.fromJson(json['context'] as Map<String, dynamic>),
  tasks:
      (json['tasks'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  metadata: IssueMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
  riskWarnings:
      (json['riskWarnings'] as List<dynamic>?)
          ?.map((e) => RiskWarning.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  created: json['created'] as String,
  updated: json['updated'] as String?,
);

Map<String, dynamic> _$$IssueImplToJson(_$IssueImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'problemId': instance.problemId,
      'title': instance.title,
      'status': _$IssueStatusEnumMap[instance.status]!,
      'repo': instance.repo,
      'targetFiles': instance.targetFiles,
      'description': instance.description,
      'acceptanceCriteria': instance.acceptanceCriteria,
      'dependencies': instance.dependencies,
      'dependents': instance.dependents,
      'order': instance.order,
      'context': instance.context,
      'tasks': instance.tasks,
      'metadata': instance.metadata,
      'riskWarnings': instance.riskWarnings,
      'created': instance.created,
      'updated': instance.updated,
    };

const _$IssueStatusEnumMap = {
  IssueStatus.pending: 'pending',
  IssueStatus.ready: 'ready',
  IssueStatus.inProgress: 'in_progress',
  IssueStatus.completed: 'completed',
  IssueStatus.failed: 'failed',
  IssueStatus.blocked: 'blocked',
};
