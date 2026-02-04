import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import 'logging_service.dart';

/// Service for communicating with the RAG HTTP API
class RagService {
  final String baseUrl;
  final http.Client _client;
  late final ScopedLogger _log = Log.scope('RAG');
  final bool _skipLogging;

  RagService({
    this.baseUrl = 'http://localhost:3333',
    http.Client? client,
  }) : _client = client ?? http.Client(),
       _skipLogging = false {
    _log.debug('Initialized', context: {'baseUrl': baseUrl});
  }

  /// Protected constructor for testing that skips logging initialization
  RagService.forTesting({
    required this.baseUrl,
    http.Client? client,
  }) : _client = client ?? http.Client(),
       _skipLogging = true;

  /// Get RAG system status
  Future<RagSystemStatus> getStatus() async {
    _log.debug('Getting status...');
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl/api/rag/status'),
      );

      if (response.statusCode != 200) {
        _log.error('Failed to get status', context: {'statusCode': response.statusCode});
        throw RagServiceException('Failed to get status: ${response.body}');
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final status = RagSystemStatus(
        enabled: json['enabled'] as bool? ?? false,
        embeddingConnected: (json['embedding'] as Map<String, dynamic>?)?['connected'] as bool? ?? false,
        embeddingModel: (json['embedding'] as Map<String, dynamic>?)?['model'] as String? ?? 'unknown',
        embeddingError: (json['embedding'] as Map<String, dynamic>?)?['error'] as String?,
        vectorDbConnected: (json['vectorDb'] as Map<String, dynamic>?)?['connected'] as bool? ?? false,
        vectorDbUrl: (json['vectorDb'] as Map<String, dynamic>?)?['url'] as String? ?? 'unknown',
        vectorDbError: (json['vectorDb'] as Map<String, dynamic>?)?['error'] as String?,
      );
      _log.info('Status retrieved', context: {
        'enabled': status.enabled,
        'embeddingConnected': status.embeddingConnected,
        'vectorDbConnected': status.vectorDbConnected,
      });
      return status;
    } catch (e, stackTrace) {
      _log.error('Error getting status', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Search code using natural language
  Future<RagSearchResponse> search({
    required String query,
    List<String>? collections,
    int? limit,
    double? minScore,
    List<String>? filterRepos,
    List<String>? filterLanguages,
    List<String>? filterTags,
  }) async {
    _log.debug('Searching', context: {'query': query, 'limit': limit});
    try {
      final body = <String, dynamic>{
        'query': query,
        if (collections != null) 'collections': collections,
        if (limit != null) 'limit': limit,
        if (minScore != null) 'min_score': minScore,
        if (filterRepos != null) 'filter_repos': filterRepos,
        if (filterLanguages != null) 'filter_languages': filterLanguages,
        if (filterTags != null) 'filter_tags': filterTags,
      };

      final response = await _client.post(
        Uri.parse('$baseUrl/api/rag/search'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode != 200) {
        _log.error('Search failed', context: {'statusCode': response.statusCode});
        throw RagServiceException('Search failed: ${response.body}');
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final result = RagSearchResponse(
        query: json['query'] as String,
        results: (json['results'] as List<dynamic>)
            .map((e) => _parseSearchResult(e as Map<String, dynamic>))
            .toList(),
        totalFound: json['totalFound'] as int,
        searchTimeMs: json['searchTimeMs'] as int,
      );
      _log.info('Search complete', context: {
        'found': result.totalFound,
        'returned': result.results.length,
        'timeMs': result.searchTimeMs,
      });
      return result;
    } catch (e, stackTrace) {
      _log.error('Search error', error: e, stackTrace: stackTrace);
      rethrow;
    }
  }

  /// Index a repository
  Future<RagIndexProgress> indexRepository({
    required String repoName,
    required String repoPath,
    String? collection,
  }) async {
    final body = <String, dynamic>{
      'repo_name': repoName,
      'repo_path': repoPath,
      if (collection != null) 'collection': collection,
    };

    final response = await _client.post(
      Uri.parse('$baseUrl/api/rag/index'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Indexing failed: ${response.body}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return RagIndexProgress(
      repo: json['repo'] as String,
      totalFiles: json['totalFiles'] as int,
      processedFiles: json['processedFiles'] as int,
      skippedFiles: json['skippedFiles'] as int? ?? 0,
      status: json['status'] as String,
      currentFile: json['currentFile'] as String?,
      error: json['error'] as String?,
    );
  }

  /// Get collection statistics
  Future<List<RagCollectionStats>> getCollectionStats([String? collection]) async {
    var uri = Uri.parse('$baseUrl/api/rag/collections');
    if (collection != null) {
      uri = uri.replace(queryParameters: {'collection': collection});
    }

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw RagServiceException('Failed to get stats: ${response.body}');
    }

    final json = jsonDecode(response.body) as List<dynamic>;
    return json.map((e) {
      final item = e as Map<String, dynamic>;
      return RagCollectionStats(
        collection: item['collection'] as String,
        chunkCount: item['chunkCount'] as int? ?? 0,
        fileCount: item['fileCount'] as int? ?? 0,
        repoCount: item['repoCount'] as int? ?? 0,
      );
    }).toList();
  }

  /// Delete a collection
  Future<void> deleteCollection(String collection, [String? repo]) async {
    final body = <String, dynamic>{
      'collection': collection,
      if (repo != null) 'repo': repo,
    };

    final response = await _client.post(
      Uri.parse('$baseUrl/api/rag/delete'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Delete failed: ${response.body}');
    }
  }

  /// Get context for a task
  Future<RagSearchResponse> getContextForTask({
    required String taskPrompt,
    String? repo,
    int? limit,
  }) async {
    final body = <String, dynamic>{
      'task_prompt': taskPrompt,
      if (repo != null) 'repo': repo,
      if (limit != null) 'limit': limit,
    };

    final response = await _client.post(
      Uri.parse('$baseUrl/api/rag/context'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Get context failed: ${response.body}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return RagSearchResponse(
      query: json['query'] as String,
      results: (json['results'] as List<dynamic>)
          .map((e) => _parseSearchResult(e as Map<String, dynamic>))
          .toList(),
      totalFound: json['totalFound'] as int,
      searchTimeMs: json['searchTimeMs'] as int,
    );
  }

  /// Check if the server is healthy
  Future<bool> isHealthy() async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl/health'),
      );
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  // SCHEDULER METHODS
  // ═══════════════════════════════════════════════════════════════════

  /// Get scheduler status
  Future<SchedulerStatusResponse> getSchedulerStatus() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/api/scheduler/status'),
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Failed to get scheduler status: ${response.body}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return SchedulerStatusResponse.fromJson(json);
  }

  /// Start the scheduler
  Future<SchedulerStatusResponse> startScheduler() async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/scheduler/start'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Failed to start scheduler: ${response.body}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return SchedulerStatusResponse.fromJson(json['status'] as Map<String, dynamic>);
  }

  /// Stop the scheduler
  Future<SchedulerStatusResponse> stopScheduler() async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/scheduler/stop'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Failed to stop scheduler: ${response.body}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return SchedulerStatusResponse.fromJson(json['status'] as Map<String, dynamic>);
  }

  /// Trigger immediate indexing
  Future<List<SchedulerRunResultResponse>> triggerScheduler() async {
    final response = await _client.post(
      Uri.parse('$baseUrl/api/scheduler/trigger'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw RagServiceException('Failed to trigger scheduler: ${response.body}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>? ?? [];
    return results
        .map((e) => SchedulerRunResultResponse.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  void dispose() {
    _client.close();
  }
}

SearchResult _parseSearchResult(Map<String, dynamic> json) {
  final metadata = json['metadata'] as Map<String, dynamic>;
  final tagsList = metadata['tags'] as List<dynamic>?;
  return SearchResult(
    id: json['id'] as String,
    score: (json['score'] as num).toDouble(),
    content: json['content'] as String,
    metadata: ChunkMetadata(
      repo: metadata['repo'] as String? ?? 'unknown',
      filePath: metadata['filePath'] as String? ?? 'unknown',
      sourceType: _parseSourceType(metadata['sourceType'] as String?),
      language: metadata['language'] as String?,
      functionName: metadata['functionName'] as String?,
      lineStart: metadata['lineStart'] as int?,
      lineEnd: metadata['lineEnd'] as int?,
      tags: tagsList?.cast<String>() ?? [],
    ),
  );
}

SourceType _parseSourceType(String? type) {
  switch (type) {
    case 'code':
      return SourceType.code;
    case 'markdown':
      return SourceType.markdown;
    case 'json':
      return SourceType.json;
    case 'yaml':
      return SourceType.yaml;
    case 'text':
      return SourceType.text;
    default:
      return SourceType.code;
  }
}

/// RAG system status from the server
class RagSystemStatus {
  final bool enabled;
  final bool embeddingConnected;
  final String embeddingModel;
  final String? embeddingError;
  final bool vectorDbConnected;
  final String vectorDbUrl;
  final String? vectorDbError;

  RagSystemStatus({
    required this.enabled,
    required this.embeddingConnected,
    required this.embeddingModel,
    this.embeddingError,
    required this.vectorDbConnected,
    required this.vectorDbUrl,
    this.vectorDbError,
  });

  bool get isFullyConnected => enabled && embeddingConnected && vectorDbConnected;
}

/// Search response from the RAG API
class RagSearchResponse {
  final String query;
  final List<SearchResult> results;
  final int totalFound;
  final int searchTimeMs;

  RagSearchResponse({
    required this.query,
    required this.results,
    required this.totalFound,
    required this.searchTimeMs,
  });
}

/// Index progress from the RAG API
class RagIndexProgress {
  final String repo;
  final int totalFiles;
  final int processedFiles;
  final int skippedFiles;
  final String status;
  final String? currentFile;
  final String? error;

  RagIndexProgress({
    required this.repo,
    required this.totalFiles,
    required this.processedFiles,
    this.skippedFiles = 0,
    required this.status,
    this.currentFile,
    this.error,
  });

  double get progress => totalFiles > 0 ? processedFiles / totalFiles : 0;
}

/// Collection stats from the RAG API
class RagCollectionStats {
  final String collection;
  final int chunkCount;
  final int fileCount;
  final int repoCount;

  RagCollectionStats({
    required this.collection,
    required this.chunkCount,
    required this.fileCount,
    required this.repoCount,
  });
}

/// Exception for RAG service errors
class RagServiceException implements Exception {
  final String message;

  RagServiceException(this.message);

  @override
  String toString() => 'RagServiceException: $message';
}

/// Scheduler run result from the API
class SchedulerRunResultResponse {
  final String repo;
  final int totalFiles;
  final int processedFiles;
  final int skippedFiles;
  final int durationMs;

  SchedulerRunResultResponse({
    required this.repo,
    required this.totalFiles,
    required this.processedFiles,
    required this.skippedFiles,
    required this.durationMs,
  });

  factory SchedulerRunResultResponse.fromJson(Map<String, dynamic> json) {
    return SchedulerRunResultResponse(
      repo: json['repo'] as String,
      totalFiles: json['totalFiles'] as int? ?? 0,
      processedFiles: json['processedFiles'] as int? ?? 0,
      skippedFiles: json['skippedFiles'] as int? ?? 0,
      durationMs: json['durationMs'] as int? ?? 0,
    );
  }

  String get formattedDuration {
    if (durationMs < 1000) return '${durationMs}ms';
    return '${(durationMs / 1000).toStringAsFixed(1)}s';
  }
}

/// Scheduler status from the API
class SchedulerStatusResponse {
  final bool enabled;
  final bool running;   // Timer is active
  final bool indexing;  // Currently indexing
  final DateTime? lastRun;
  final DateTime? nextRun;
  final List<SchedulerRunResultResponse> lastResults;
  final String? message;

  SchedulerStatusResponse({
    required this.enabled,
    required this.running,
    required this.indexing,
    this.lastRun,
    this.nextRun,
    this.lastResults = const [],
    this.message,
  });

  factory SchedulerStatusResponse.fromJson(Map<String, dynamic> json) {
    final lastResults = (json['lastResults'] as List<dynamic>?)
        ?.map((e) => SchedulerRunResultResponse.fromJson(e as Map<String, dynamic>))
        .toList() ?? [];

    return SchedulerStatusResponse(
      enabled: json['enabled'] as bool? ?? false,
      running: json['running'] as bool? ?? false,
      indexing: json['indexing'] as bool? ?? false,
      lastRun: json['lastRun'] != null ? DateTime.tryParse(json['lastRun'] as String) : null,
      nextRun: json['nextRun'] != null ? DateTime.tryParse(json['nextRun'] as String) : null,
      lastResults: lastResults,
      message: json['message'] as String?,
    );
  }

  String get lastRunFormatted {
    if (lastRun == null) return 'Never';
    final diff = DateTime.now().difference(lastRun!);
    if (diff.inSeconds < 60) return '${diff.inSeconds}s ago';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    return '${diff.inHours}h ago';
  }

  String get nextRunFormatted {
    if (nextRun == null) return 'Not scheduled';
    final diff = nextRun!.difference(DateTime.now());
    if (diff.isNegative) return 'Soon';
    if (diff.inSeconds < 60) return 'in ${diff.inSeconds}s';
    if (diff.inMinutes < 60) return 'in ${diff.inMinutes}m';
    return 'in ${diff.inHours}h';
  }
}
