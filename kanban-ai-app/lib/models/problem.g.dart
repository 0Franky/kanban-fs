// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProblemSpecImpl _$$ProblemSpecImplFromJson(Map<String, dynamic> json) =>
    _$ProblemSpecImpl(
      what: json['what'] as String,
      expected: json['expected'] as String,
      actual: json['actual'] as String,
      acceptance:
          (json['acceptance'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      constraints:
          (json['constraints'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$ProblemSpecImplToJson(_$ProblemSpecImpl instance) =>
    <String, dynamic>{
      'what': instance.what,
      'expected': instance.expected,
      'actual': instance.actual,
      'acceptance': instance.acceptance,
      'constraints': instance.constraints,
    };

_$FileReferenceImpl _$$FileReferenceImplFromJson(Map<String, dynamic> json) =>
    _$FileReferenceImpl(
      repo: json['repo'] as String,
      path: json['path'] as String,
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$$FileReferenceImplToJson(_$FileReferenceImpl instance) =>
    <String, dynamic>{
      'repo': instance.repo,
      'path': instance.path,
      'reason': instance.reason,
    };

_$ProblemAnalysisImpl _$$ProblemAnalysisImplFromJson(
  Map<String, dynamic> json,
) => _$ProblemAnalysisImpl(
  filesRelevant:
      (json['filesRelevant'] as List<dynamic>?)
          ?.map((e) => FileReference.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  rootCauses:
      (json['rootCauses'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  suggestedApproach: json['suggestedApproach'] as String? ?? '',
);

Map<String, dynamic> _$$ProblemAnalysisImplToJson(
  _$ProblemAnalysisImpl instance,
) => <String, dynamic>{
  'filesRelevant': instance.filesRelevant,
  'rootCauses': instance.rootCauses,
  'suggestedApproach': instance.suggestedApproach,
};

_$ProblemMetadataImpl _$$ProblemMetadataImplFromJson(
  Map<String, dynamic> json,
) => _$ProblemMetadataImpl(
  estimatedComplexity:
      $enumDecodeNullable(_$ComplexityEnumMap, json['estimatedComplexity']) ??
      Complexity.m,
  riskScore: (json['riskScore'] as num?)?.toInt() ?? 5,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$$ProblemMetadataImplToJson(
  _$ProblemMetadataImpl instance,
) => <String, dynamic>{
  'estimatedComplexity': _$ComplexityEnumMap[instance.estimatedComplexity]!,
  'riskScore': instance.riskScore,
  'tags': instance.tags,
};

const _$ComplexityEnumMap = {
  Complexity.xs: 'XS',
  Complexity.s: 'S',
  Complexity.m: 'M',
  Complexity.l: 'L',
  Complexity.xl: 'XL',
};

_$RiskWarningImpl _$$RiskWarningImplFromJson(Map<String, dynamic> json) =>
    _$RiskWarningImpl(
      type: $enumDecode(_$RiskTypeEnumMap, json['type']),
      severity: $enumDecode(_$SeverityEnumMap, json['severity']),
      file: json['file'] as String?,
      reason: json['reason'] as String,
      suggestion: json['suggestion'] as String,
      affectedRepos: (json['affectedRepos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$RiskWarningImplToJson(_$RiskWarningImpl instance) =>
    <String, dynamic>{
      'type': _$RiskTypeEnumMap[instance.type]!,
      'severity': _$SeverityEnumMap[instance.severity]!,
      'file': instance.file,
      'reason': instance.reason,
      'suggestion': instance.suggestion,
      'affectedRepos': instance.affectedRepos,
    };

const _$RiskTypeEnumMap = {
  RiskType.regressionRisk: 'regression_risk',
  RiskType.serviceRewrite: 'service_rewrite',
  RiskType.coreDependencyChange: 'core_dependency_change',
  RiskType.lowTestCoverage: 'low_test_coverage',
  RiskType.breakingApiChange: 'breaking_api_change',
  RiskType.securitySensitive: 'security_sensitive',
  RiskType.performanceCritical: 'performance_critical',
  RiskType.multiRepoImpact: 'multi_repo_impact',
  RiskType.databaseSchemaChange: 'database_schema_change',
  RiskType.externalApiDependency: 'external_api_dependency',
};

const _$SeverityEnumMap = {
  Severity.low: 'low',
  Severity.medium: 'medium',
  Severity.high: 'high',
  Severity.critical: 'critical',
};

_$ProblemImpl _$$ProblemImplFromJson(
  Map<String, dynamic> json,
) => _$ProblemImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  created: json['created'] as String,
  updated: json['updated'] as String?,
  status: $enumDecode(_$ProblemStatusEnumMap, json['status']),
  type:
      $enumDecodeNullable(_$ProblemTypeEnumMap, json['type']) ??
      ProblemType.bugFix,
  spec: ProblemSpec.fromJson(json['spec'] as Map<String, dynamic>),
  repos:
      (json['repos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  docs:
      (json['docs'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  attachments:
      (json['attachments'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  analysis: json['analysis'] == null
      ? null
      : ProblemAnalysis.fromJson(json['analysis'] as Map<String, dynamic>),
  issues:
      (json['issues'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  metadata: ProblemMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
  riskWarnings:
      (json['riskWarnings'] as List<dynamic>?)
          ?.map((e) => RiskWarning.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$ProblemImplToJson(_$ProblemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'created': instance.created,
      'updated': instance.updated,
      'status': _$ProblemStatusEnumMap[instance.status]!,
      'type': _$ProblemTypeEnumMap[instance.type]!,
      'spec': instance.spec,
      'repos': instance.repos,
      'docs': instance.docs,
      'attachments': instance.attachments,
      'analysis': instance.analysis,
      'issues': instance.issues,
      'metadata': instance.metadata,
      'riskWarnings': instance.riskWarnings,
    };

const _$ProblemStatusEnumMap = {
  ProblemStatus.draft: 'draft',
  ProblemStatus.analyzing: 'analyzing',
  ProblemStatus.issuesCreated: 'issues_created',
  ProblemStatus.inProgress: 'in_progress',
  ProblemStatus.resolved: 'resolved',
  ProblemStatus.closed: 'closed',
};

const _$ProblemTypeEnumMap = {
  ProblemType.newImplementation: 'new_implementation',
  ProblemType.bugFix: 'bug_fix',
};
