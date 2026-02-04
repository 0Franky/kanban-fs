import 'package:kanban_ai/services/rag_service.dart';

/// Fake RagService for widget testing
/// Returns predictable responses without making HTTP calls
class FakeRagService extends RagService {
  final RagSystemStatus? statusOverride;
  final List<RagCollectionStats> statsOverride;
  final RagSearchResponse? searchOverride;
  final bool shouldFail;

  FakeRagService({
    this.statusOverride,
    this.statsOverride = const [],
    this.searchOverride,
    this.shouldFail = false,
  }) : super.forTesting(baseUrl: 'http://fake');

  @override
  Future<RagSystemStatus> getStatus() async {
    if (shouldFail) {
      throw RagServiceException('Fake error');
    }
    return statusOverride ?? RagSystemStatus(
      enabled: false,
      embeddingConnected: false,
      embeddingModel: 'test-model',
      vectorDbConnected: false,
      vectorDbUrl: 'http://fake:6333',
    );
  }

  @override
  Future<List<RagCollectionStats>> getCollectionStats([String? collection]) async {
    if (shouldFail) {
      throw RagServiceException('Fake error');
    }
    return statsOverride;
  }

  @override
  Future<RagSearchResponse> search({
    required String query,
    List<String>? collections,
    int? limit,
    double? minScore,
    List<String>? filterRepos,
    List<String>? filterLanguages,
    List<String>? filterTags,
  }) async {
    if (shouldFail) {
      throw RagServiceException('Fake error');
    }
    return searchOverride ?? RagSearchResponse(
      query: query,
      results: [],
      totalFound: 0,
      searchTimeMs: 10,
    );
  }

  @override
  Future<RagIndexProgress> indexRepository({
    required String repoName,
    required String repoPath,
    String? collection,
  }) async {
    if (shouldFail) {
      throw RagServiceException('Fake error');
    }
    return RagIndexProgress(
      repo: repoName,
      totalFiles: 10,
      processedFiles: 5,
      status: 'in_progress',
    );
  }

  @override
  Future<void> deleteCollection(String collection, [String? repo]) async {
    if (shouldFail) {
      throw RagServiceException('Fake error');
    }
  }

  @override
  Future<RagSearchResponse> getContextForTask({
    required String taskPrompt,
    String? repo,
    int? limit,
  }) async {
    if (shouldFail) {
      throw RagServiceException('Fake error');
    }
    return RagSearchResponse(
      query: taskPrompt,
      results: [],
      totalFound: 0,
      searchTimeMs: 5,
    );
  }

  @override
  Future<bool> isHealthy() async {
    return !shouldFail;
  }

  @override
  void dispose() {
    // No-op for fake service
  }
}
