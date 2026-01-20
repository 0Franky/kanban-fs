import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/models/models.dart';

void main() {
  group('ChunkMetadata', () {
    test('creates with required fields', () {
      const metadata = ChunkMetadata(
        repo: 'backend',
        filePath: 'src/auth.ts',
        sourceType: SourceType.code,
      );

      expect(metadata.repo, 'backend');
      expect(metadata.filePath, 'src/auth.ts');
      expect(metadata.sourceType, SourceType.code);
      expect(metadata.tags, isEmpty);
    });

    test('creates with all fields', () {
      const metadata = ChunkMetadata(
        repo: 'backend',
        filePath: 'src/services/auth.service.ts',
        sourceType: SourceType.code,
        language: 'typescript',
        functionName: 'refreshToken',
        className: 'AuthService',
        lineStart: 45,
        lineEnd: 62,
        lastModified: '2026-01-19T10:00:00Z',
        tags: ['auth', 'security'],
      );

      expect(metadata.language, 'typescript');
      expect(metadata.functionName, 'refreshToken');
      expect(metadata.className, 'AuthService');
      expect(metadata.lineStart, 45);
      expect(metadata.lineEnd, 62);
      expect(metadata.tags.length, 2);
    });

    test('serializes to JSON', () {
      const metadata = ChunkMetadata(
        repo: 'test',
        filePath: 'test.ts',
        sourceType: SourceType.code,
      );

      final json = metadata.toJson();
      expect(json['repo'], 'test');
      expect(json['filePath'], 'test.ts');
      expect(json['sourceType'], 'code');
    });

    test('deserializes from JSON', () {
      final json = {
        'repo': 'backend',
        'filePath': 'src/auth.ts',
        'sourceType': 'markdown',
        'language': 'typescript',
      };

      final metadata = ChunkMetadata.fromJson(json);
      expect(metadata.sourceType, SourceType.markdown);
      expect(metadata.language, 'typescript');
    });
  });

  group('IndexedChunk', () {
    test('creates with required fields', () {
      const chunk = IndexedChunk(
        id: 'C001',
        collection: CollectionType.codebase,
        content: 'function test() {}',
        metadata: ChunkMetadata(
          repo: 'test',
          filePath: 'test.ts',
          sourceType: SourceType.code,
        ),
      );

      expect(chunk.id, 'C001');
      expect(chunk.collection, CollectionType.codebase);
      expect(chunk.content, 'function test() {}');
    });

    test('serializes collection as snake_case', () {
      const chunk = IndexedChunk(
        id: 'C001',
        collection: CollectionType.documentation,
        content: 'Test',
        metadata: ChunkMetadata(
          repo: 'test',
          filePath: 'README.md',
          sourceType: SourceType.markdown,
        ),
      );

      final json = chunk.toJson();
      expect(json['collection'], 'documentation');
    });
  });

  group('SearchResult', () {
    test('creates with required fields', () {
      const result = SearchResult(
        id: 'R001',
        score: 0.95,
        content: 'function refreshToken() {}',
        metadata: ChunkMetadata(
          repo: 'backend',
          filePath: 'src/auth.ts',
          sourceType: SourceType.code,
        ),
      );

      expect(result.id, 'R001');
      expect(result.score, 0.95);
      expect(result.highlights, isEmpty);
    });

    test('creates with highlights', () {
      const result = SearchResult(
        id: 'R001',
        score: 0.85,
        content: 'test content',
        metadata: ChunkMetadata(
          repo: 'test',
          filePath: 'test.ts',
          sourceType: SourceType.code,
        ),
        highlights: ['match 1', 'match 2'],
      );

      expect(result.highlights.length, 2);
    });
  });

  group('RagQuery', () {
    test('creates with defaults', () {
      const query = RagQuery(query: 'authentication');

      expect(query.query, 'authentication');
      expect(query.collections, isEmpty);
      expect(query.limit, 10);
      expect(query.minScore, 0.5);
    });

    test('creates with filters', () {
      const query = RagQuery(
        query: 'database connection',
        collections: [CollectionType.codebase],
        limit: 20,
        minScore: 0.7,
        filterRepos: ['backend', 'database'],
        filterLanguages: ['typescript'],
        filterTags: ['database'],
      );

      expect(query.collections.length, 1);
      expect(query.filterRepos.length, 2);
      expect(query.filterLanguages.first, 'typescript');
    });

    test('serializes to JSON', () {
      const query = RagQuery(
        query: 'test',
        minScore: 0.8,
      );

      final json = query.toJson();
      expect(json['query'], 'test');
      expect(json['minScore'], 0.8);
    });
  });

  group('RagSearchResponse', () {
    test('creates with empty results', () {
      const response = RagSearchResponse(
        query: 'test',
        results: [],
      );

      expect(response.query, 'test');
      expect(response.results, isEmpty);
      expect(response.totalFound, 0);
    });

    test('creates with results', () {
      const response = RagSearchResponse(
        query: 'auth',
        results: [
          SearchResult(
            id: 'R001',
            score: 0.9,
            content: 'auth code',
            metadata: ChunkMetadata(
              repo: 'test',
              filePath: 'auth.ts',
              sourceType: SourceType.code,
            ),
          ),
        ],
        totalFound: 1,
        searchTimeMs: 150,
      );

      expect(response.results.length, 1);
      expect(response.totalFound, 1);
      expect(response.searchTimeMs, 150);
    });
  });

  group('CollectionStats', () {
    test('creates with defaults', () {
      const stats = CollectionStats(
        collection: CollectionType.codebase,
      );

      expect(stats.collection, CollectionType.codebase);
      expect(stats.chunkCount, 0);
      expect(stats.fileCount, 0);
    });

    test('creates with all stats', () {
      const stats = CollectionStats(
        collection: CollectionType.documentation,
        chunkCount: 500,
        fileCount: 25,
        repoCount: 3,
        lastIndexed: '2026-01-19T10:00:00Z',
        sizeBytes: 1024000,
      );

      expect(stats.chunkCount, 500);
      expect(stats.fileCount, 25);
      expect(stats.repoCount, 3);
      expect(stats.sizeBytes, 1024000);
    });
  });

  group('RagConfig', () {
    test('creates with defaults', () {
      const config = RagConfig();

      expect(config.enabled, false);
      expect(config.qdrantUrl, 'http://localhost:6333');
      expect(config.embeddingModel, 'nomic-embed-code');
      expect(config.chunkSize, 500);
      expect(config.chunkOverlap, 50);
      expect(config.autoIndex, true);
      expect(config.indexSchedule, 'weekly');
      expect(config.excludePatterns, contains('node_modules'));
      expect(config.includeExtensions, contains('.ts'));
    });

    test('creates with custom values', () {
      const config = RagConfig(
        enabled: true,
        qdrantUrl: 'http://qdrant:6333',
        embeddingModel: 'e5-small',
        chunkSize: 300,
        autoIndex: false,
      );

      expect(config.enabled, true);
      expect(config.qdrantUrl, 'http://qdrant:6333');
      expect(config.embeddingModel, 'e5-small');
      expect(config.chunkSize, 300);
      expect(config.autoIndex, false);
    });

    test('serializes to JSON', () {
      const config = RagConfig(enabled: true);

      final json = config.toJson();
      expect(json['enabled'], true);
      expect(json['qdrantUrl'], 'http://localhost:6333');
    });

    test('deserializes from JSON', () {
      final json = {
        'enabled': true,
        'qdrantUrl': 'http://custom:6333',
        'embeddingModel': 'bge-m3',
        'chunkSize': 400,
        'chunkOverlap': 100,
        'autoIndex': false,
        'indexSchedule': 'daily',
        'excludePatterns': ['.git'],
        'includeExtensions': ['.dart'],
      };

      final config = RagConfig.fromJson(json);
      expect(config.enabled, true);
      expect(config.qdrantUrl, 'http://custom:6333');
      expect(config.embeddingModel, 'bge-m3');
      expect(config.indexSchedule, 'daily');
    });
  });

  group('RagState', () {
    test('creates with defaults', () {
      const state = RagState();

      expect(state.status, RagStatus.disconnected);
      expect(state.config, isNull);
      expect(state.collections, isEmpty);
    });

    test('creates with full state', () {
      const state = RagState(
        status: RagStatus.indexing,
        config: RagConfig(enabled: true),
        collections: [
          CollectionStats(collection: CollectionType.codebase, chunkCount: 100),
        ],
        indexProgress: 0.5,
        currentIndexingRepo: 'backend',
      );

      expect(state.status, RagStatus.indexing);
      expect(state.config?.enabled, true);
      expect(state.collections.length, 1);
      expect(state.indexProgress, 0.5);
      expect(state.currentIndexingRepo, 'backend');
    });

    test('supports copyWith', () {
      const state = RagState();

      final updated = state.copyWith(
        status: RagStatus.connected,
        config: const RagConfig(enabled: true),
      );

      expect(updated.status, RagStatus.connected);
      expect(updated.config?.enabled, true);
    });
  });

  group('Enums', () {
    test('CollectionType has all values', () {
      expect(CollectionType.values, contains(CollectionType.codebase));
      expect(CollectionType.values, contains(CollectionType.documentation));
      expect(CollectionType.values, contains(CollectionType.lessons));
      expect(CollectionType.values.length, 3);
    });

    test('SourceType has all values', () {
      expect(SourceType.values, contains(SourceType.code));
      expect(SourceType.values, contains(SourceType.markdown));
      expect(SourceType.values, contains(SourceType.json));
      expect(SourceType.values, contains(SourceType.yaml));
      expect(SourceType.values, contains(SourceType.text));
      expect(SourceType.values.length, 5);
    });

    test('RagStatus has all values', () {
      expect(RagStatus.values, contains(RagStatus.disconnected));
      expect(RagStatus.values, contains(RagStatus.connecting));
      expect(RagStatus.values, contains(RagStatus.connected));
      expect(RagStatus.values, contains(RagStatus.indexing));
      expect(RagStatus.values, contains(RagStatus.error));
      expect(RagStatus.values.length, 5);
    });
  });
}
