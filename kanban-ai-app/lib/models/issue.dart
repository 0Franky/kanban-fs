import 'package:freezed_annotation/freezed_annotation.dart';
import 'problem.dart';

part 'issue.freezed.dart';
part 'issue.g.dart';

/// Issue status enum
enum IssueStatus {
  pending,
  ready,
  @JsonValue('in_progress')
  inProgress,
  completed,
  failed,
  blocked,
}

/// Issue context for execution
@freezed
class IssueContext with _$IssueContext {
  const factory IssueContext({
    @JsonKey(name: 'filesToRead') @Default([]) List<String> filesToRead,
    @JsonKey(name: 'lessonsRelevant') @Default([]) List<String> lessonsRelevant,
  }) = _IssueContext;

  factory IssueContext.fromJson(Map<String, dynamic> json) =>
      _$IssueContextFromJson(json);
}

/// Issue metadata
@freezed
class IssueMetadata with _$IssueMetadata {
  const factory IssueMetadata({
    @Default(Complexity.m) Complexity complexity,
    @Default(5) int risk,
    @JsonKey(name: 'estimatedFilesChanged') @Default(1) int estimatedFilesChanged,
  }) = _IssueMetadata;

  factory IssueMetadata.fromJson(Map<String, dynamic> json) =>
      _$IssueMetadataFromJson(json);
}

/// Main Issue model
@freezed
class Issue with _$Issue {
  const factory Issue({
    required String id,
    @JsonKey(name: 'problemId') required String problemId,
    required String title,
    required IssueStatus status,
    required String repo,
    @JsonKey(name: 'targetFiles') @Default([]) List<String> targetFiles,
    required String description,
    @JsonKey(name: 'acceptanceCriteria') @Default([]) List<String> acceptanceCriteria,
    @Default([]) List<String> dependencies,
    @Default([]) List<String> dependents,
    @Default(0) int order,
    required IssueContext context,
    @Default([]) List<String> tasks,
    required IssueMetadata metadata,
    @JsonKey(name: 'riskWarnings') @Default([]) List<RiskWarning> riskWarnings,
    required String created,
    String? updated,
  }) = _Issue;

  factory Issue.fromJson(Map<String, dynamic> json) => _$IssueFromJson(json);
}
