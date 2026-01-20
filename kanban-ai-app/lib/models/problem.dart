import 'package:freezed_annotation/freezed_annotation.dart';

part 'problem.freezed.dart';
part 'problem.g.dart';

/// Problem status enum
enum ProblemStatus {
  draft,
  analyzing,
  @JsonValue('issues_created')
  issuesCreated,
  @JsonValue('in_progress')
  inProgress,
  resolved,
  closed,
}

/// Problem type - determines form fields and workflow
enum ProblemType {
  @JsonValue('new_implementation')
  newImplementation,
  @JsonValue('bug_fix')
  bugFix,
}

/// Complexity estimation
enum Complexity {
  @JsonValue('XS')
  xs,
  @JsonValue('S')
  s,
  @JsonValue('M')
  m,
  @JsonValue('L')
  l,
  @JsonValue('XL')
  xl,
}

/// Severity level
enum Severity {
  low,
  medium,
  high,
  critical,
}

/// Risk type enumeration
enum RiskType {
  @JsonValue('regression_risk')
  regressionRisk,
  @JsonValue('service_rewrite')
  serviceRewrite,
  @JsonValue('core_dependency_change')
  coreDependencyChange,
  @JsonValue('low_test_coverage')
  lowTestCoverage,
  @JsonValue('breaking_api_change')
  breakingApiChange,
  @JsonValue('security_sensitive')
  securitySensitive,
  @JsonValue('performance_critical')
  performanceCritical,
  @JsonValue('multi_repo_impact')
  multiRepoImpact,
  @JsonValue('database_schema_change')
  databaseSchemaChange,
  @JsonValue('external_api_dependency')
  externalApiDependency,
}

/// Spec-driven problem definition
@freezed
class ProblemSpec with _$ProblemSpec {
  const factory ProblemSpec({
    required String what,
    required String expected,
    required String actual,
    @Default([]) List<String> acceptance,
    @Default([]) List<String> constraints,
  }) = _ProblemSpec;

  factory ProblemSpec.fromJson(Map<String, dynamic> json) =>
      _$ProblemSpecFromJson(json);
}

/// File reference within analysis
@freezed
class FileReference with _$FileReference {
  const factory FileReference({
    required String repo,
    required String path,
    required String reason,
  }) = _FileReference;

  factory FileReference.fromJson(Map<String, dynamic> json) =>
      _$FileReferenceFromJson(json);
}

/// Problem analysis result
@freezed
class ProblemAnalysis with _$ProblemAnalysis {
  const factory ProblemAnalysis({
    @JsonKey(name: 'filesRelevant') @Default([]) List<FileReference> filesRelevant,
    @JsonKey(name: 'rootCauses') @Default([]) List<String> rootCauses,
    @JsonKey(name: 'suggestedApproach') @Default('') String suggestedApproach,
  }) = _ProblemAnalysis;

  factory ProblemAnalysis.fromJson(Map<String, dynamic> json) =>
      _$ProblemAnalysisFromJson(json);
}

/// Problem metadata
@freezed
class ProblemMetadata with _$ProblemMetadata {
  const factory ProblemMetadata({
    @JsonKey(name: 'estimatedComplexity') @Default(Complexity.m) Complexity estimatedComplexity,
    @JsonKey(name: 'riskScore') @Default(5) int riskScore,
    @Default([]) List<String> tags,
  }) = _ProblemMetadata;

  factory ProblemMetadata.fromJson(Map<String, dynamic> json) =>
      _$ProblemMetadataFromJson(json);
}

/// Risk warning
@freezed
class RiskWarning with _$RiskWarning {
  const factory RiskWarning({
    required RiskType type,
    required Severity severity,
    String? file,
    required String reason,
    required String suggestion,
    @JsonKey(name: 'affectedRepos') List<String>? affectedRepos,
  }) = _RiskWarning;

  factory RiskWarning.fromJson(Map<String, dynamic> json) =>
      _$RiskWarningFromJson(json);
}

/// Main Problem model
@freezed
class Problem with _$Problem {
  const factory Problem({
    required String id,
    required String title,
    required String created,
    String? updated,
    required ProblemStatus status,
    @Default(ProblemType.bugFix) ProblemType type,
    required ProblemSpec spec,
    @Default([]) List<String> repos,
    @Default([]) List<String> docs,
    @Default([]) List<String> attachments,
    ProblemAnalysis? analysis,
    @Default([]) List<String> issues,
    required ProblemMetadata metadata,
    @Default([]) List<RiskWarning> riskWarnings,
  }) = _Problem;

  factory Problem.fromJson(Map<String, dynamic> json) =>
      _$ProblemFromJson(json);
}
