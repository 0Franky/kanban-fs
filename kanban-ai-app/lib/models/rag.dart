import 'package:freezed_annotation/freezed_annotation.dart';

part 'rag.freezed.dart';
part 'rag.g.dart';

/// RAG collection types for different content
enum CollectionType {
  @JsonValue('codebase')
  codebase,
  @JsonValue('documentation')
  documentation,
  @JsonValue('lessons')
  lessons,
}

/// Source type for indexed content
enum SourceType {
  @JsonValue('code')
  code,
  @JsonValue('markdown')
  markdown,
  @JsonValue('json')
  json,
  @JsonValue('yaml')
  yaml,
  @JsonValue('text')
  text,
}

/// Chunk metadata for indexed content
@freezed
class ChunkMetadata with _$ChunkMetadata {
  const factory ChunkMetadata({
    required String repo,
    @JsonKey(name: 'filePath') required String filePath,
    @JsonKey(name: 'sourceType') required SourceType sourceType,
    String? language,
    @JsonKey(name: 'functionName') String? functionName,
    @JsonKey(name: 'className') String? className,
    @JsonKey(name: 'lineStart') int? lineStart,
    @JsonKey(name: 'lineEnd') int? lineEnd,
    @JsonKey(name: 'lastModified') String? lastModified,
    @Default([]) List<String> tags,
  }) = _ChunkMetadata;

  factory ChunkMetadata.fromJson(Map<String, dynamic> json) =>
      _$ChunkMetadataFromJson(json);
}

/// Single indexed chunk
@freezed
class IndexedChunk with _$IndexedChunk {
  const factory IndexedChunk({
    required String id,
    @JsonKey(name: 'collection') required CollectionType collection,
    required String content,
    required ChunkMetadata metadata,
    @JsonKey(name: 'embeddingModel') String? embeddingModel,
    @JsonKey(name: 'indexedAt') String? indexedAt,
  }) = _IndexedChunk;

  factory IndexedChunk.fromJson(Map<String, dynamic> json) =>
      _$IndexedChunkFromJson(json);
}

/// Search result from RAG query
@freezed
class SearchResult with _$SearchResult {
  const factory SearchResult({
    required String id,
    required double score,
    required String content,
    required ChunkMetadata metadata,
    @JsonKey(name: 'highlights') @Default([]) List<String> highlights,
  }) = _SearchResult;

  factory SearchResult.fromJson(Map<String, dynamic> json) =>
      _$SearchResultFromJson(json);
}

/// RAG search query
@freezed
class RagQuery with _$RagQuery {
  const factory RagQuery({
    required String query,
    @JsonKey(name: 'collections') @Default([]) List<CollectionType> collections,
    @Default(10) int limit,
    @JsonKey(name: 'minScore') @Default(0.5) double minScore,
    @JsonKey(name: 'filterRepos') @Default([]) List<String> filterRepos,
    @JsonKey(name: 'filterLanguages') @Default([]) List<String> filterLanguages,
    @JsonKey(name: 'filterTags') @Default([]) List<String> filterTags,
  }) = _RagQuery;

  factory RagQuery.fromJson(Map<String, dynamic> json) =>
      _$RagQueryFromJson(json);
}

/// RAG search response
@freezed
class RagSearchResponse with _$RagSearchResponse {
  const factory RagSearchResponse({
    required String query,
    required List<SearchResult> results,
    @JsonKey(name: 'totalFound') @Default(0) int totalFound,
    @JsonKey(name: 'searchTimeMs') int? searchTimeMs,
  }) = _RagSearchResponse;

  factory RagSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$RagSearchResponseFromJson(json);
}

/// Collection statistics
@freezed
class CollectionStats with _$CollectionStats {
  const factory CollectionStats({
    @JsonKey(name: 'collection') required CollectionType collection,
    @JsonKey(name: 'chunkCount') @Default(0) int chunkCount,
    @JsonKey(name: 'fileCount') @Default(0) int fileCount,
    @JsonKey(name: 'repoCount') @Default(0) int repoCount,
    @JsonKey(name: 'lastIndexed') String? lastIndexed,
    @JsonKey(name: 'sizeBytes') int? sizeBytes,
  }) = _CollectionStats;

  factory CollectionStats.fromJson(Map<String, dynamic> json) =>
      _$CollectionStatsFromJson(json);
}

/// RAG configuration
@freezed
class RagConfig with _$RagConfig {
  const factory RagConfig({
    @Default(false) bool enabled,
    @JsonKey(name: 'qdrantUrl') @Default('http://localhost:6333') String qdrantUrl,
    @JsonKey(name: 'embeddingModel') @Default('nomic-embed-code') String embeddingModel,
    @JsonKey(name: 'chunkSize') @Default(500) int chunkSize,
    @JsonKey(name: 'chunkOverlap') @Default(50) int chunkOverlap,
    @JsonKey(name: 'autoIndex') @Default(true) bool autoIndex,
    @JsonKey(name: 'indexSchedule') @Default('weekly') String indexSchedule,
    @JsonKey(name: 'excludePatterns') @Default(['node_modules', '.git', 'dist', 'build']) List<String> excludePatterns,
    @JsonKey(name: 'includeExtensions') @Default(['.ts', '.js', '.dart', '.py', '.go', '.rs', '.md']) List<String> includeExtensions,
  }) = _RagConfig;

  factory RagConfig.fromJson(Map<String, dynamic> json) =>
      _$RagConfigFromJson(json);
}

/// RAG status
enum RagStatus {
  @JsonValue('disconnected')
  disconnected,
  @JsonValue('connecting')
  connecting,
  @JsonValue('connected')
  connected,
  @JsonValue('indexing')
  indexing,
  @JsonValue('error')
  error,
}

/// Overall RAG system state
@freezed
class RagState with _$RagState {
  const factory RagState({
    @Default(RagStatus.disconnected) RagStatus status,
    @JsonKey(name: 'config') RagConfig? config,
    @JsonKey(name: 'collections') @Default([]) List<CollectionStats> collections,
    @JsonKey(name: 'lastError') String? lastError,
    @JsonKey(name: 'indexProgress') double? indexProgress,
    @JsonKey(name: 'currentIndexingRepo') String? currentIndexingRepo,
  }) = _RagState;

  factory RagState.fromJson(Map<String, dynamic> json) =>
      _$RagStateFromJson(json);
}

/// Scheduler run result for a single repository
@freezed
class SchedulerRunResult with _$SchedulerRunResult {
  const factory SchedulerRunResult({
    required String repo,
    @JsonKey(name: 'totalFiles') @Default(0) int totalFiles,
    @JsonKey(name: 'processedFiles') @Default(0) int processedFiles,
    @JsonKey(name: 'skippedFiles') @Default(0) int skippedFiles,
    @JsonKey(name: 'durationMs') @Default(0) int durationMs,
  }) = _SchedulerRunResult;

  factory SchedulerRunResult.fromJson(Map<String, dynamic> json) =>
      _$SchedulerRunResultFromJson(json);
}

/// Scheduler status
@freezed
class SchedulerStatus with _$SchedulerStatus {
  const factory SchedulerStatus({
    @Default(false) bool enabled,
    @Default(false) bool running,
    @JsonKey(name: 'lastRun') String? lastRun,
    @JsonKey(name: 'nextRun') String? nextRun,
    @JsonKey(name: 'lastResults') @Default([]) List<SchedulerRunResult> lastResults,
    String? message,
  }) = _SchedulerStatus;

  factory SchedulerStatus.fromJson(Map<String, dynamic> json) =>
      _$SchedulerStatusFromJson(json);
}
