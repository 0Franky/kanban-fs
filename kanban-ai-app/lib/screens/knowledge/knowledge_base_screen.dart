import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../services/rag_service.dart';
import '../../theme/app_theme.dart';

/// Provider for RAG service
final ragServiceProvider = Provider<RagService>((ref) {
  final service = RagService();
  ref.onDispose(() => service.dispose());
  return service;
});

/// Provider for RAG state
final ragStateProvider = StateProvider<RagState>((ref) {
  return const RagState();
});

/// Provider for search query
final searchQueryProvider = StateProvider<String>((ref) => '');

/// Knowledge Base screen for RAG system management
class KnowledgeBaseScreen extends ConsumerStatefulWidget {
  const KnowledgeBaseScreen({super.key});

  @override
  ConsumerState<KnowledgeBaseScreen> createState() => _KnowledgeBaseScreenState();
}

class _KnowledgeBaseScreenState extends ConsumerState<KnowledgeBaseScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _searchController = TextEditingController();
  List<SearchResult> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Fetch RAG status on init
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchRagStatus();
      _fetchCollectionStats();
    });
  }

  Future<void> _fetchRagStatus() async {
    try {
      final ragService = ref.read(ragServiceProvider);
      final status = await ragService.getStatus();
      if (mounted) {
        ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
          status: status.isFullyConnected ? RagStatus.connected : RagStatus.disconnected,
        );
      }
    } catch (e) {
      if (mounted) {
        ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
          status: RagStatus.error,
        );
      }
    }
  }

  Future<void> _fetchCollectionStats() async {
    try {
      final ragService = ref.read(ragServiceProvider);
      final stats = await ragService.getCollectionStats();
      if (mounted) {
        ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
          collections: stats.map((s) => CollectionStats(
            collection: _parseCollectionType(s.collection),
            chunkCount: s.chunkCount,
            fileCount: s.fileCount,
            repoCount: s.repoCount,
          )).toList(),
        );
      }
    } catch (_) {
      // Ignore errors fetching stats
    }
  }

  static CollectionType _parseCollectionType(String name) {
    switch (name) {
      case 'codebase':
        return CollectionType.codebase;
      case 'documentation':
        return CollectionType.documentation;
      case 'lessons':
        return CollectionType.lessons;
      default:
        return CollectionType.codebase;
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ragState = ref.watch(ragStateProvider);

    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Column(
        children: [
          // Header
          _buildHeader(ragState),
          const Divider(height: 1),

          // Search bar
          _buildSearchBar(),
          const Divider(height: 1),

          // Tab bar
          Container(
            color: AppTheme.bgSecondary,
            child: TabBar(
              controller: _tabController,
              indicatorColor: AppTheme.primaryColor,
              labelColor: AppTheme.textPrimary,
              unselectedLabelColor: AppTheme.textMuted,
              tabs: const [
                Tab(icon: Icon(Icons.search, size: 18), text: 'Search'),
                Tab(icon: Icon(Icons.storage, size: 18), text: 'Collections'),
                Tab(icon: Icon(Icons.settings, size: 18), text: 'Config'),
              ],
            ),
          ),

          // Tab content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildSearchTab(),
                _buildCollectionsTab(ragState),
                _buildConfigTab(ragState),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(RagState state) {
    final statusColor = _getStatusColor(state.status);
    final statusText = _getStatusText(state.status);

    return Container(
      padding: const EdgeInsets.all(20),
      color: AppTheme.bgSecondary,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryColor, AppTheme.accentColor],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.psychology,
              color: Colors.white,
              size: 28,
            ),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Knowledge Base',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Gap(4),
                const Text(
                  'RAG-powered semantic code search',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Status indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: statusColor.withValues(alpha: 0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const Gap(8),
                Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: AppTheme.bgPrimary,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search codebase, docs, and lessons...',
                hintStyle: const TextStyle(color: AppTheme.textMuted),
                prefixIcon: const Icon(Icons.search, color: AppTheme.textMuted),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchResults = [];
                          });
                        },
                        icon: const Icon(Icons.clear, size: 18),
                      )
                    : null,
                filled: true,
                fillColor: AppTheme.bgSecondary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppTheme.primaryColor),
                ),
              ),
              style: const TextStyle(color: AppTheme.textPrimary),
              onSubmitted: _performSearch,
              onChanged: (value) => setState(() {}),
            ),
          ),
          const Gap(12),
          ElevatedButton.icon(
            onPressed: _isSearching ? null : () => _performSearch(_searchController.text),
            icon: _isSearching
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.search),
            label: const Text('Search'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchTab() {
    if (_searchResults.isEmpty && _searchController.text.isEmpty) {
      return _buildSearchEmptyState();
    }

    if (_searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 48, color: AppTheme.textMuted),
            const Gap(16),
            const Text(
              'No results found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
            const Gap(8),
            Text(
              'Try a different search query',
              style: TextStyle(color: AppTheme.textMuted.withValues(alpha: 0.7)),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) => _buildSearchResultCard(_searchResults[index]),
    );
  }

  Widget _buildSearchEmptyState() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Gap(40),
            Icon(
              Icons.psychology,
              size: 64,
              color: AppTheme.primaryColor.withValues(alpha: 0.5),
            ),
            const Gap(24),
            const Text(
              'Semantic Code Search',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const Gap(8),
            const Text(
              'Search your codebase using natural language',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const Gap(24),
            // Example queries
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.bgSecondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Try searching for:',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textMuted,
                    ),
                  ),
                  const Gap(12),
                  _buildExampleQuery('authentication token refresh'),
                  _buildExampleQuery('database connection pooling'),
                  _buildExampleQuery('error handling patterns'),
                  _buildExampleQuery('API rate limiting'),
                ],
              ),
            ),
            const Gap(40),
          ],
        ),
      ),
    );
  }

  Widget _buildExampleQuery(String query) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: InkWell(
        onTap: () {
          _searchController.text = query;
          _performSearch(query);
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.bgTertiary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.search, size: 14, color: AppTheme.textMuted),
              const Gap(8),
              Text(
                query,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResultCard(SearchResult result) {
    final sourceIcon = _getSourceIcon(result.metadata.sourceType);
    final sourceColor = _getSourceColor(result.metadata.sourceType);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppTheme.bgTertiary),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: sourceColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(sourceIcon, size: 18, color: sourceColor),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        result.metadata.filePath.split('/').last,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        result.metadata.filePath,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 11,
                          color: AppTheme.textMuted,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                // Score badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getScoreColor(result.score).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${(result.score * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: _getScoreColor(result.score),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Content preview
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.bgPrimary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                result.content.length > 300
                    ? '${result.content.substring(0, 300)}...'
                    : result.content,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                  height: 1.5,
                ),
              ),
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _buildMetaChip(Icons.folder_outlined, result.metadata.repo),
                if (result.metadata.language != null) ...[
                  const Gap(8),
                  _buildMetaChip(Icons.code, result.metadata.language!),
                ],
                if (result.metadata.functionName != null) ...[
                  const Gap(8),
                  _buildMetaChip(Icons.functions, result.metadata.functionName!),
                ],
                const Spacer(),
                if (result.metadata.lineStart != null)
                  Text(
                    'Lines ${result.metadata.lineStart}-${result.metadata.lineEnd ?? result.metadata.lineStart}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.textMuted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.bgTertiary,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppTheme.textMuted),
          const Gap(4),
          Text(
            text,
            style: const TextStyle(
              fontSize: 11,
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCollectionsTab(RagState state) {
    if (state.collections.isEmpty) {
      return _buildCollectionsEmptyState();
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Stats summary
        _buildStatsSummary(state.collections),
        const Gap(24),

        // Collection cards
        for (final collection in state.collections) ...[
          _buildCollectionCard(collection),
          const Gap(12),
        ],
      ],
    );
  }

  Widget _buildCollectionsEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.storage,
            size: 64,
            color: AppTheme.textMuted.withValues(alpha: 0.5),
          ),
          const Gap(24),
          const Text(
            'No collections indexed',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textSecondary,
            ),
          ),
          const Gap(8),
          const Text(
            'Start indexing your codebase to enable semantic search',
            style: TextStyle(color: AppTheme.textMuted),
          ),
          const Gap(24),
          ElevatedButton.icon(
            onPressed: _startIndexing,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Start Indexing'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSummary(List<CollectionStats> collections) {
    final totalChunks = collections.fold<int>(0, (sum, c) => sum + c.chunkCount);
    final totalFiles = collections.fold<int>(0, (sum, c) => sum + c.fileCount);
    final totalRepos = collections.fold<int>(0, (sum, c) => sum + c.repoCount);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withValues(alpha: 0.15),
            AppTheme.secondaryColor.withValues(alpha: 0.15),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.primaryColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatColumn('Chunks', totalChunks.toString()),
          _buildStatDivider(),
          _buildStatColumn('Files', totalFiles.toString()),
          _buildStatDivider(),
          _buildStatColumn('Repos', totalRepos.toString()),
          _buildStatDivider(),
          _buildStatColumn('Collections', collections.length.toString()),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const Gap(4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppTheme.textMuted,
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      height: 40,
      color: AppTheme.bgTertiary,
    );
  }

  Widget _buildCollectionCard(CollectionStats collection) {
    final collectionColor = _getCollectionColor(collection.collection);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: collectionColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              _getCollectionIcon(collection.collection),
              color: collectionColor,
              size: 24,
            ),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  collection.collection.name.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Gap(4),
                Text(
                  '${collection.chunkCount} chunks • ${collection.fileCount} files',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (collection.lastIndexed != null) ...[
                const Text(
                  'Last indexed',
                  style: TextStyle(fontSize: 10, color: AppTheme.textMuted),
                ),
                Text(
                  collection.lastIndexed!.substring(0, 10),
                  style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                ),
              ],
            ],
          ),
          const Gap(12),
          IconButton(
            onPressed: () => _reindexCollection(collection.collection),
            icon: const Icon(Icons.refresh, size: 20),
            tooltip: 'Re-index',
            style: IconButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfigTab(RagState state) {
    final config = state.config ?? const RagConfig();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Enable/Disable RAG
        _buildConfigCard(
          'RAG System',
          'Enable semantic search across your codebase',
          Switch(
            value: config.enabled,
            onChanged: (value) {
              final newConfig = config.copyWith(enabled: value);
              ref.read(ragStateProvider.notifier).state = state.copyWith(config: newConfig);
            },
            activeColor: AppTheme.primaryColor,
          ),
        ),
        const Gap(16),

        // Qdrant URL
        _buildConfigInputCard(
          'Qdrant URL',
          'Vector database connection URL',
          config.qdrantUrl,
          (value) {
            final newConfig = config.copyWith(qdrantUrl: value);
            ref.read(ragStateProvider.notifier).state = state.copyWith(config: newConfig);
          },
        ),
        const Gap(16),

        // Embedding Model
        _buildConfigCard(
          'Embedding Model',
          config.embeddingModel,
          DropdownButton<String>(
            value: config.embeddingModel,
            items: const [
              DropdownMenuItem(value: 'nomic-embed-code', child: Text('Nomic Embed Code')),
              DropdownMenuItem(value: 'e5-small', child: Text('E5 Small')),
              DropdownMenuItem(value: 'bge-m3', child: Text('BGE-M3')),
            ],
            onChanged: (value) {
              if (value != null) {
                final newConfig = config.copyWith(embeddingModel: value);
                ref.read(ragStateProvider.notifier).state = state.copyWith(config: newConfig);
              }
            },
            dropdownColor: AppTheme.bgSecondary,
            style: const TextStyle(color: AppTheme.textPrimary),
          ),
        ),
        const Gap(16),

        // Chunk size
        _buildConfigCard(
          'Chunk Size',
          '${config.chunkSize} characters',
          Slider(
            value: config.chunkSize.toDouble(),
            min: 200,
            max: 1000,
            divisions: 8,
            label: config.chunkSize.toString(),
            onChanged: (value) {
              final newConfig = config.copyWith(chunkSize: value.toInt());
              ref.read(ragStateProvider.notifier).state = state.copyWith(config: newConfig);
            },
            activeColor: AppTheme.primaryColor,
          ),
        ),
        const Gap(16),

        // Auto index
        _buildConfigCard(
          'Auto Index',
          'Automatically index new files',
          Switch(
            value: config.autoIndex,
            onChanged: (value) {
              final newConfig = config.copyWith(autoIndex: value);
              ref.read(ragStateProvider.notifier).state = state.copyWith(config: newConfig);
            },
            activeColor: AppTheme.primaryColor,
          ),
        ),
        const Gap(16),

        // Exclude patterns
        _buildConfigListCard(
          'Exclude Patterns',
          'Directories to skip during indexing',
          config.excludePatterns,
          Icons.folder_off,
        ),
        const Gap(16),

        // Include extensions
        _buildConfigListCard(
          'Include Extensions',
          'File types to index',
          config.includeExtensions,
          Icons.description,
        ),
      ],
    );
  }

  Widget _buildConfigCard(String title, String subtitle, Widget trailing) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const Gap(4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildConfigInputCard(String title, String hint, String value, Function(String) onChanged) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const Gap(8),
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: AppTheme.textMuted),
              filled: true,
              fillColor: AppTheme.bgPrimary,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
            style: const TextStyle(color: AppTheme.textPrimary, fontFamily: 'monospace'),
            controller: TextEditingController(text: value),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildConfigListCard(String title, String subtitle, List<String> items, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppTheme.textMuted),
              const Gap(8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
            ),
          ),
          const Gap(12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) => Chip(
              label: Text(
                item,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.textPrimary,
                ),
              ),
              backgroundColor: AppTheme.bgTertiary,
              deleteIcon: const Icon(Icons.close, size: 14),
              onDeleted: () {
                // Remove item logic
              },
            )).toList(),
          ),
        ],
      ),
    );
  }

  Future<void> _performSearch(String query) async {
    if (query.isEmpty) return;

    setState(() {
      _isSearching = true;
      _searchResults = [];
    });

    try {
      final ragService = ref.read(ragServiceProvider);
      final response = await ragService.search(
        query: query,
        limit: 20,
        minScore: 0.4,
      );

      if (mounted) {
        setState(() {
          _isSearching = false;
          _searchResults = response.results;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isSearching = false;
          _searchResults = [];
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Search failed: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  void _startIndexing() {
    // Start indexing logic
    ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
      status: RagStatus.indexing,
      indexProgress: 0.0,
    );
  }

  void _reindexCollection(CollectionType collection) {
    // Re-index collection logic
  }

  Color _getStatusColor(RagStatus status) {
    switch (status) {
      case RagStatus.disconnected:
        return AppTheme.textMuted;
      case RagStatus.connecting:
        return AppTheme.warningColor;
      case RagStatus.connected:
        return AppTheme.successColor;
      case RagStatus.indexing:
        return AppTheme.primaryColor;
      case RagStatus.error:
        return AppTheme.errorColor;
    }
  }

  String _getStatusText(RagStatus status) {
    switch (status) {
      case RagStatus.disconnected:
        return 'Disconnected';
      case RagStatus.connecting:
        return 'Connecting...';
      case RagStatus.connected:
        return 'Connected';
      case RagStatus.indexing:
        return 'Indexing...';
      case RagStatus.error:
        return 'Error';
    }
  }

  IconData _getSourceIcon(SourceType type) {
    switch (type) {
      case SourceType.code:
        return Icons.code;
      case SourceType.markdown:
        return Icons.description;
      case SourceType.json:
        return Icons.data_object;
      case SourceType.yaml:
        return Icons.settings_applications;
      case SourceType.text:
        return Icons.text_snippet;
    }
  }

  Color _getSourceColor(SourceType type) {
    switch (type) {
      case SourceType.code:
        return AppTheme.primaryColor;
      case SourceType.markdown:
        return AppTheme.secondaryColor;
      case SourceType.json:
        return AppTheme.warningColor;
      case SourceType.yaml:
        return AppTheme.accentColor;
      case SourceType.text:
        return AppTheme.textSecondary;
    }
  }

  Color _getScoreColor(double score) {
    if (score >= 0.9) return AppTheme.successColor;
    if (score >= 0.7) return AppTheme.primaryColor;
    if (score >= 0.5) return AppTheme.warningColor;
    return AppTheme.textMuted;
  }

  Color _getCollectionColor(CollectionType type) {
    switch (type) {
      case CollectionType.codebase:
        return AppTheme.primaryColor;
      case CollectionType.documentation:
        return AppTheme.secondaryColor;
      case CollectionType.lessons:
        return AppTheme.accentColor;
    }
  }

  IconData _getCollectionIcon(CollectionType type) {
    switch (type) {
      case CollectionType.codebase:
        return Icons.code;
      case CollectionType.documentation:
        return Icons.description;
      case CollectionType.lessons:
        return Icons.lightbulb;
    }
  }
}
