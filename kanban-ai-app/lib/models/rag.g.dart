// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ChunkMetadataImpl _$$ChunkMetadataImplFromJson(Map<String, dynamic> json) =>
    _$ChunkMetadataImpl(
      repo: json['repo'] as String,
      filePath: json['filePath'] as String,
      sourceType: $enumDecode(_$SourceTypeEnumMap, json['sourceType']),
      language: json['language'] as String?,
      functionName: json['functionName'] as String?,
      className: json['className'] as String?,
      lineStart: (json['lineStart'] as num?)?.toInt(),
      lineEnd: (json['lineEnd'] as num?)?.toInt(),
      lastModified: json['lastModified'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
    );

Map<String, dynamic> _$$ChunkMetadataImplToJson(_$ChunkMetadataImpl instance) =>
    <String, dynamic>{
      'repo': instance.repo,
      'filePath': instance.filePath,
      'sourceType': _$SourceTypeEnumMap[instance.sourceType]!,
      'language': instance.language,
      'functionName': instance.functionName,
      'className': instance.className,
      'lineStart': instance.lineStart,
      'lineEnd': instance.lineEnd,
      'lastModified': instance.lastModified,
      'tags': instance.tags,
    };

const _$SourceTypeEnumMap = {
  SourceType.code: 'code',
  SourceType.markdown: 'markdown',
  SourceType.json: 'json',
  SourceType.yaml: 'yaml',
  SourceType.text: 'text',
};

_$IndexedChunkImpl _$$IndexedChunkImplFromJson(Map<String, dynamic> json) =>
    _$IndexedChunkImpl(
      id: json['id'] as String,
      collection: $enumDecode(_$CollectionTypeEnumMap, json['collection']),
      content: json['content'] as String,
      metadata: ChunkMetadata.fromJson(
        json['metadata'] as Map<String, dynamic>,
      ),
      embeddingModel: json['embeddingModel'] as String?,
      indexedAt: json['indexedAt'] as String?,
    );

Map<String, dynamic> _$$IndexedChunkImplToJson(_$IndexedChunkImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'collection': _$CollectionTypeEnumMap[instance.collection]!,
      'content': instance.content,
      'metadata': instance.metadata,
      'embeddingModel': instance.embeddingModel,
      'indexedAt': instance.indexedAt,
    };

const _$CollectionTypeEnumMap = {
  CollectionType.codebase: 'codebase',
  CollectionType.documentation: 'documentation',
  CollectionType.lessons: 'lessons',
};

_$SearchResultImpl _$$SearchResultImplFromJson(Map<String, dynamic> json) =>
    _$SearchResultImpl(
      id: json['id'] as String,
      score: (json['score'] as num).toDouble(),
      content: json['content'] as String,
      metadata: ChunkMetadata.fromJson(
        json['metadata'] as Map<String, dynamic>,
      ),
      highlights:
          (json['highlights'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$SearchResultImplToJson(_$SearchResultImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'score': instance.score,
      'content': instance.content,
      'metadata': instance.metadata,
      'highlights': instance.highlights,
    };

_$RagQueryImpl _$$RagQueryImplFromJson(Map<String, dynamic> json) =>
    _$RagQueryImpl(
      query: json['query'] as String,
      collections:
          (json['collections'] as List<dynamic>?)
              ?.map((e) => $enumDecode(_$CollectionTypeEnumMap, e))
              .toList() ??
          const [],
      limit: (json['limit'] as num?)?.toInt() ?? 10,
      minScore: (json['minScore'] as num?)?.toDouble() ?? 0.5,
      filterRepos:
          (json['filterRepos'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      filterLanguages:
          (json['filterLanguages'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      filterTags:
          (json['filterTags'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$RagQueryImplToJson(_$RagQueryImpl instance) =>
    <String, dynamic>{
      'query': instance.query,
      'collections': instance.collections
          .map((e) => _$CollectionTypeEnumMap[e]!)
          .toList(),
      'limit': instance.limit,
      'minScore': instance.minScore,
      'filterRepos': instance.filterRepos,
      'filterLanguages': instance.filterLanguages,
      'filterTags': instance.filterTags,
    };

_$RagSearchResponseImpl _$$RagSearchResponseImplFromJson(
  Map<String, dynamic> json,
) => _$RagSearchResponseImpl(
  query: json['query'] as String,
  results: (json['results'] as List<dynamic>)
      .map((e) => SearchResult.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalFound: (json['totalFound'] as num?)?.toInt() ?? 0,
  searchTimeMs: (json['searchTimeMs'] as num?)?.toInt(),
);

Map<String, dynamic> _$$RagSearchResponseImplToJson(
  _$RagSearchResponseImpl instance,
) => <String, dynamic>{
  'query': instance.query,
  'results': instance.results,
  'totalFound': instance.totalFound,
  'searchTimeMs': instance.searchTimeMs,
};

_$CollectionStatsImpl _$$CollectionStatsImplFromJson(
  Map<String, dynamic> json,
) => _$CollectionStatsImpl(
  collection: $enumDecode(_$CollectionTypeEnumMap, json['collection']),
  chunkCount: (json['chunkCount'] as num?)?.toInt() ?? 0,
  fileCount: (json['fileCount'] as num?)?.toInt() ?? 0,
  repoCount: (json['repoCount'] as num?)?.toInt() ?? 0,
  lastIndexed: json['lastIndexed'] as String?,
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
);

Map<String, dynamic> _$$CollectionStatsImplToJson(
  _$CollectionStatsImpl instance,
) => <String, dynamic>{
  'collection': _$CollectionTypeEnumMap[instance.collection]!,
  'chunkCount': instance.chunkCount,
  'fileCount': instance.fileCount,
  'repoCount': instance.repoCount,
  'lastIndexed': instance.lastIndexed,
  'sizeBytes': instance.sizeBytes,
};

_$RagConfigImpl _$$RagConfigImplFromJson(Map<String, dynamic> json) =>
    _$RagConfigImpl(
      enabled: json['enabled'] as bool? ?? false,
      qdrantUrl: json['qdrantUrl'] as String? ?? 'http://localhost:6333',
      embeddingModel: json['embeddingModel'] as String? ?? 'nomic-embed-code',
      chunkSize: (json['chunkSize'] as num?)?.toInt() ?? 500,
      chunkOverlap: (json['chunkOverlap'] as num?)?.toInt() ?? 50,
      autoIndex: json['autoIndex'] as bool? ?? true,
      indexSchedule: json['indexSchedule'] as String? ?? 'weekly',
      excludePatterns:
          (json['excludePatterns'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const ['node_modules', '.git', 'dist', 'build'],
      includeExtensions:
          (json['includeExtensions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const ['.ts', '.js', '.dart', '.py', '.go', '.rs', '.md'],
    );

Map<String, dynamic> _$$RagConfigImplToJson(_$RagConfigImpl instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'qdrantUrl': instance.qdrantUrl,
      'embeddingModel': instance.embeddingModel,
      'chunkSize': instance.chunkSize,
      'chunkOverlap': instance.chunkOverlap,
      'autoIndex': instance.autoIndex,
      'indexSchedule': instance.indexSchedule,
      'excludePatterns': instance.excludePatterns,
      'includeExtensions': instance.includeExtensions,
    };

_$RagStateImpl _$$RagStateImplFromJson(Map<String, dynamic> json) =>
    _$RagStateImpl(
      status:
          $enumDecodeNullable(_$RagStatusEnumMap, json['status']) ??
          RagStatus.disconnected,
      config: json['config'] == null
          ? null
          : RagConfig.fromJson(json['config'] as Map<String, dynamic>),
      collections:
          (json['collections'] as List<dynamic>?)
              ?.map((e) => CollectionStats.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      lastError: json['lastError'] as String?,
      indexProgress: (json['indexProgress'] as num?)?.toDouble(),
      currentIndexingRepo: json['currentIndexingRepo'] as String?,
    );

Map<String, dynamic> _$$RagStateImplToJson(_$RagStateImpl instance) =>
    <String, dynamic>{
      'status': _$RagStatusEnumMap[instance.status]!,
      'config': instance.config,
      'collections': instance.collections,
      'lastError': instance.lastError,
      'indexProgress': instance.indexProgress,
      'currentIndexingRepo': instance.currentIndexingRepo,
    };

const _$RagStatusEnumMap = {
  RagStatus.disconnected: 'disconnected',
  RagStatus.connecting: 'connecting',
  RagStatus.connected: 'connected',
  RagStatus.indexing: 'indexing',
  RagStatus.error: 'error',
};

_$SchedulerRunResultImpl _$$SchedulerRunResultImplFromJson(
  Map<String, dynamic> json,
) => _$SchedulerRunResultImpl(
  repo: json['repo'] as String,
  totalFiles: (json['totalFiles'] as num?)?.toInt() ?? 0,
  processedFiles: (json['processedFiles'] as num?)?.toInt() ?? 0,
  skippedFiles: (json['skippedFiles'] as num?)?.toInt() ?? 0,
  durationMs: (json['durationMs'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$SchedulerRunResultImplToJson(
  _$SchedulerRunResultImpl instance,
) => <String, dynamic>{
  'repo': instance.repo,
  'totalFiles': instance.totalFiles,
  'processedFiles': instance.processedFiles,
  'skippedFiles': instance.skippedFiles,
  'durationMs': instance.durationMs,
};

_$SchedulerStatusImpl _$$SchedulerStatusImplFromJson(
  Map<String, dynamic> json,
) => _$SchedulerStatusImpl(
  enabled: json['enabled'] as bool? ?? false,
  running: json['running'] as bool? ?? false,
  lastRun: json['lastRun'] as String?,
  nextRun: json['nextRun'] as String?,
  lastResults:
      (json['lastResults'] as List<dynamic>?)
          ?.map((e) => SchedulerRunResult.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  message: json['message'] as String?,
);

Map<String, dynamic> _$$SchedulerStatusImplToJson(
  _$SchedulerStatusImpl instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'running': instance.running,
  'lastRun': instance.lastRun,
  'nextRun': instance.nextRun,
  'lastResults': instance.lastResults,
  'message': instance.message,
};
