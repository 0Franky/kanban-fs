import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:file_picker/file_picker.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../services/rag_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/confirm_exit_dialog.dart';
import '../knowledge/knowledge_base_screen.dart';

/// Settings screen for configuring Kanban-FS
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  int _selectedSection = 0;

  final List<_SettingsSection> _sections = [
    _SettingsSection(
      title: 'General',
      icon: Icons.settings,
    ),
    _SettingsSection(
      title: 'Repositories',
      icon: Icons.folder,
    ),
    _SettingsSection(
      title: 'Execution',
      icon: Icons.play_circle,
    ),
    _SettingsSection(
      title: 'Indexing',
      icon: Icons.sync,
    ),
    _SettingsSection(
      title: 'Workflow',
      icon: Icons.account_tree,
    ),
    _SettingsSection(
      title: 'About',
      icon: Icons.info,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Row(
        children: [
          // Settings navigation
          Container(
            width: 200,
            decoration: const BoxDecoration(
              color: AppTheme.bgSecondary,
              border: Border(
                right: BorderSide(color: AppTheme.bgTertiary),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.settings,
                        color: AppTheme.primaryColor,
                        size: 24,
                      ),
                      const Gap(8),
                      Flexible(
                        child: Text(
                          'Settings',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _sections.length,
                    itemBuilder: (context, index) {
                      final section = _sections[index];
                      final isSelected = _selectedSection == index;
                      return _SettingsSectionItem(
                        section: section,
                        isSelected: isSelected,
                        onTap: () => setState(() => _selectedSection = index),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // Settings content
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_selectedSection) {
      case 0:
        return const _GeneralSettings();
      case 1:
        return const _RepositoriesSettings();
      case 2:
        return const _ExecutionSettings();
      case 3:
        return const _IndexingSettings();
      case 4:
        return const _WorkflowSettings();
      case 5:
        return const _AboutSettings();
      default:
        return const _GeneralSettings();
    }
  }
}

class _SettingsSection {
  final String title;
  final IconData icon;

  const _SettingsSection({
    required this.title,
    required this.icon,
  });
}

class _SettingsSectionItem extends StatelessWidget {
  final _SettingsSection section;
  final bool isSelected;
  final VoidCallback onTap;

  const _SettingsSectionItem({
    required this.section,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppTheme.primaryColor.withValues(alpha: 0.1) : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(
                color: isSelected ? AppTheme.primaryColor : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Row(
            children: [
              Icon(
                section.icon,
                size: 20,
                color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
              ),
              const Gap(12),
              Flexible(
                child: Text(
                  section.title,
                  style: TextStyle(
                    color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// General settings
class _GeneralSettings extends ConsumerWidget {
  const _GeneralSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(configProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SettingsHeader(
            title: 'General Settings',
            subtitle: 'Configure basic application settings',
          ),
          const Gap(24),
          configAsync.when(
            data: (config) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _SettingsCard(
                  title: 'Project Information',
                  children: [
                    _TextFieldSetting(
                      label: 'Project Name',
                      value: config?.projectName ?? '',
                      onChanged: (value) {
                        // Save project name
                      },
                    ),
                    const Gap(16),
                    _TextFieldSetting(
                      label: 'Version',
                      value: config?.version ?? '1.0.0',
                      enabled: false,
                    ),
                  ],
                ),
                const Gap(24),
                _SettingsCard(
                  title: 'Default Agent',
                  children: [
                    _DropdownSetting(
                      label: 'AI Agent',
                      value: config?.defaultAgent ?? 'claude-code',
                      items: const [
                        'claude-code',
                        'github-copilot',
                        'cursor',
                      ],
                      onChanged: (value) {
                        // Save agent
                      },
                    ),
                  ],
                ),
                const Gap(24),
                _SettingsCard(
                  title: 'Kanban Columns',
                  children: [
                    _KanbanColumnsSetting(
                      columns: config?.kanbanColumns ?? ['Backlog', 'Todo', 'In Progress', 'Review', 'Done'],
                      onChanged: (columns) {
                        // Save columns
                      },
                    ),
                  ],
                ),
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Text(
                'Error loading config: $e',
                style: const TextStyle(color: AppTheme.errorColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Repository settings
class _RepositoriesSettings extends ConsumerWidget {
  const _RepositoriesSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final configAsync = ref.watch(configProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: _SettingsHeader(
                  title: 'Repositories',
                  subtitle: 'Manage your project repositories',
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _showAddRepoDialog(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Add Repository'),
              ),
            ],
          ),
          const Gap(24),
          configAsync.when(
            data: (config) {
              final repos = config?.repos ?? {};
              if (repos.isEmpty) {
                return _buildEmptyRepos();
              }
              return Column(
                children: repos.entries.map((entry) {
                  return _RepoCard(
                    name: entry.key,
                    config: entry.value,
                    onEdit: () => _showEditRepoDialog(context, ref, entry.key, entry.value),
                    onDelete: () => _confirmDeleteRepo(context, ref, entry.key),
                  );
                }).toList(),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Text(
                'Error loading repos: $e',
                style: const TextStyle(color: AppTheme.errorColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyRepos() {
    return Container(
      padding: const EdgeInsets.all(48),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.folder_off,
            size: 48,
            color: AppTheme.textMuted,
          ),
          Gap(16),
          Text(
            'No repositories configured',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          Gap(8),
          Text(
            'Add repositories to start tracking your codebase',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  void _showAddRepoDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => _RepoDialog(
        onSave: (name, config) async {
          final storage = ref.read(jsonStorageProvider);
          final currentConfig = await storage.getConfig();

          // Create new config if it doesn't exist, or update existing
          final baseConfig = currentConfig ?? const KanbanConfig();
          final newRepos = Map<String, RepoConfig>.from(baseConfig.repos);
          newRepos[name] = config;
          await storage.saveConfig(baseConfig.copyWith(repos: newRepos));
          ref.invalidate(configProvider);

          // Auto-index the new repository if autoIndex is enabled
          final ragState = ref.read(ragStateProvider);
          final ragConfig = ragState.config ?? const RagConfig();
          if (ragConfig.enabled && ragConfig.autoIndex && context.mounted) {
            _autoIndexRepository(context, ref, name, config.path);
          }
        },
      ),
    );
  }

  Future<void> _autoIndexRepository(BuildContext ctx, WidgetRef ref, String repoName, String repoPath) async {
    try {
      final ragService = ref.read(ragServiceProvider);

      // Update RAG state to show indexing
      ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
        status: RagStatus.indexing,
        indexProgress: 0.0,
      );

      // Start indexing
      await ragService.indexRepository(
        repoName: repoName,
        repoPath: repoPath,
        collection: 'codebase',
      );

      // Refresh collection stats after indexing
      final stats = await ragService.getCollectionStats();
      ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
        status: RagStatus.connected,
        indexProgress: 1.0,
        collections: stats.map((s) => CollectionStats(
          collection: _parseCollectionType(s.collection),
          chunkCount: s.chunkCount,
          fileCount: s.fileCount,
          repoCount: s.repoCount,
        )).toList(),
      );

      // Show success message
      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(
            content: Text('Repository "$repoName" indexed successfully'),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      // Revert to connected state on error
      ref.read(ragStateProvider.notifier).state = ref.read(ragStateProvider).copyWith(
        status: RagStatus.connected,
        indexProgress: 0.0,
      );

      if (ctx.mounted) {
        ScaffoldMessenger.of(ctx).showSnackBar(
          SnackBar(
            content: Text('Auto-indexing failed: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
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

  void _showEditRepoDialog(BuildContext context, WidgetRef ref, String name, RepoConfig config) {
    showDialog(
      context: context,
      builder: (context) => _RepoDialog(
        initialName: name,
        initialConfig: config,
        onSave: (newName, newConfig) async {
          final storage = ref.read(jsonStorageProvider);
          final currentConfig = await storage.getConfig();

          // Create new config if it doesn't exist (shouldn't happen in edit, but be safe)
          final baseConfig = currentConfig ?? const KanbanConfig();
          final newRepos = Map<String, RepoConfig>.from(baseConfig.repos);
          if (name != newName) {
            newRepos.remove(name);
          }
          newRepos[newName] = newConfig;
          await storage.saveConfig(baseConfig.copyWith(repos: newRepos));
          ref.invalidate(configProvider);
        },
      ),
    );
  }

  void _confirmDeleteRepo(BuildContext context, WidgetRef ref, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Repository'),
        content: Text('Are you sure you want to remove "$name" from the configuration?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final storage = ref.read(jsonStorageProvider);
              final currentConfig = await storage.getConfig();

              // Only proceed if config exists and has the repo
              if (currentConfig != null && currentConfig.repos.containsKey(name)) {
                final newRepos = Map<String, RepoConfig>.from(currentConfig.repos);
                newRepos.remove(name);
                await storage.saveConfig(currentConfig.copyWith(repos: newRepos));
                ref.invalidate(configProvider);
              }
              if (context.mounted) Navigator.pop(context);
            },
            style: TextButton.styleFrom(foregroundColor: AppTheme.errorColor),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

/// Repository card
class _RepoCard extends StatelessWidget {
  final String name;
  final RepoConfig config;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _RepoCard({
    required this.name,
    required this.config,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getRepoIcon(config.type),
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const Gap(8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppTheme.bgTertiary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            config.type.name,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ),
                        if (config.readonly) ...[
                          const Gap(6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppTheme.warningColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'readonly',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppTheme.warningColor,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Gap(4),
                    Text(
                      config.path,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit, size: 18),
                tooltip: 'Edit',
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete, size: 18),
                tooltip: 'Delete',
                style: IconButton.styleFrom(foregroundColor: AppTheme.errorColor),
              ),
            ],
          ),
          if (config.description.isNotEmpty) ...[
            const Gap(12),
            Text(
              config.description,
              style: const TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              ),
            ),
          ],
          if (config.tags.isNotEmpty) ...[
            const Gap(12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: config.tags.map((tag) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    tag,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.secondaryColor,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  IconData _getRepoIcon(RepoType type) {
    return switch (type) {
      RepoType.service => Icons.dns,
      RepoType.library => Icons.library_books,
      RepoType.docs => Icons.description,
      RepoType.infrastructure => Icons.cloud,
      RepoType.frontend => Icons.web,
      RepoType.mobile => Icons.phone_android,
    };
  }
}

/// Repository dialog
class _RepoDialog extends StatefulWidget {
  final String? initialName;
  final RepoConfig? initialConfig;
  final Future<void> Function(String name, RepoConfig config) onSave;

  const _RepoDialog({
    this.initialName,
    this.initialConfig,
    required this.onSave,
  });

  @override
  State<_RepoDialog> createState() => _RepoDialogState();
}

class _RepoDialogState extends State<_RepoDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _pathController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _tagsController;
  late final TextEditingController _testCommandController;
  late final TextEditingController _buildCommandController;
  late RepoType _type;
  late bool _readonly;
  bool _saving = false;

  // Initial values for tracking unsaved changes
  late String _initialName;
  late String _initialPath;
  late String _initialDescription;
  late String _initialTags;
  late String _initialTestCommand;
  late String _initialBuildCommand;
  late RepoType _initialType;
  late bool _initialReadonly;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName ?? '');
    _pathController = TextEditingController(text: widget.initialConfig?.path ?? '');
    _descriptionController = TextEditingController(text: widget.initialConfig?.description ?? '');
    _tagsController = TextEditingController(text: widget.initialConfig?.tags.join(', ') ?? '');
    _testCommandController = TextEditingController(text: widget.initialConfig?.testCommand ?? '');
    _buildCommandController = TextEditingController(text: widget.initialConfig?.buildCommand ?? '');
    _type = widget.initialConfig?.type ?? RepoType.service;
    _readonly = widget.initialConfig?.readonly ?? false;

    // Store initial values for change detection
    _initialName = _nameController.text;
    _initialPath = _pathController.text;
    _initialDescription = _descriptionController.text;
    _initialTags = _tagsController.text;
    _initialTestCommand = _testCommandController.text;
    _initialBuildCommand = _buildCommandController.text;
    _initialType = _type;
    _initialReadonly = _readonly;

  }

  /// Checks if any field has been modified from its initial value
  bool get _hasUnsavedChanges {
    return _nameController.text != _initialName ||
        _pathController.text != _initialPath ||
        _descriptionController.text != _initialDescription ||
        _tagsController.text != _initialTags ||
        _testCommandController.text != _initialTestCommand ||
        _buildCommandController.text != _initialBuildCommand ||
        _type != _initialType ||
        _readonly != _initialReadonly;
  }

  /// Attempts to close the dialog, showing confirmation if there are unsaved changes
  Future<void> _handleClose() async {
    if (_hasUnsavedChanges) {
      final shouldExit = await showExitConfirmation(context);
      if (shouldExit && mounted) {
        Navigator.of(context).pop();
      }
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _pathController.dispose();
    _descriptionController.dispose();
    _tagsController.dispose();
    _testCommandController.dispose();
    _buildCommandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleClose();
      },
      child: AlertDialog(
        title: Text(widget.initialName != null ? 'Edit Repository' : 'Add Repository'),
        content: SizedBox(
        width: 500,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  hintText: 'e.g., my-backend',
                ),
              ),
              const Gap(16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _pathController,
                      decoration: const InputDecoration(
                        labelText: 'Path',
                        hintText: '/path/to/repo',
                      ),
                    ),
                  ),
                  const Gap(8),
                  IconButton(
                    onPressed: _pickDirectory,
                    icon: const Icon(Icons.folder_open),
                    tooltip: 'Browse',
                  ),
                ],
              ),
              const Gap(16),
              DropdownButtonFormField<RepoType>(
                value: _type,
                decoration: const InputDecoration(labelText: 'Type'),
                items: RepoType.values.map((t) {
                  return DropdownMenuItem(
                    value: t,
                    child: Text(t.name),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) setState(() => _type = value);
                },
              ),
              const Gap(16),
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Brief description of the repository',
                ),
                maxLines: 2,
              ),
              const Gap(16),
              TextField(
                controller: _tagsController,
                decoration: const InputDecoration(
                  labelText: 'Tags',
                  hintText: 'backend, api, core (comma-separated)',
                ),
              ),
              const Gap(16),
              TextField(
                controller: _testCommandController,
                decoration: const InputDecoration(
                  labelText: 'Test Command',
                  hintText: 'e.g., npm test',
                ),
              ),
              const Gap(16),
              TextField(
                controller: _buildCommandController,
                decoration: const InputDecoration(
                  labelText: 'Build Command',
                  hintText: 'e.g., npm run build',
                ),
              ),
              const Gap(16),
              SwitchListTile(
                title: const Text('Read-only'),
                subtitle: const Text('Prevent modifications to this repository'),
                value: _readonly,
                onChanged: (value) => setState(() => _readonly = value),
              ),
            ],
          ),
        ),
      ),
        actions: [
          TextButton(
            onPressed: _handleClose,
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDirectory() async {
    // final result = await FilePicker.platform.getDirectoryPath();
    // if (result != null) {
    //   _pathController.text = result;
    // }
  }

  Future<void> _save() async {
    if (_nameController.text.isEmpty || _pathController.text.isEmpty) {
      return;
    }

    setState(() => _saving = true);

    final config = RepoConfig(
      path: _pathController.text,
      type: _type,
      description: _descriptionController.text,
      tags: _tagsController.text.split(',').map((t) => t.trim()).where((t) => t.isNotEmpty).toList(),
      testCommand: _testCommandController.text.isNotEmpty ? _testCommandController.text : null,
      buildCommand: _buildCommandController.text.isNotEmpty ? _buildCommandController.text : null,
      readonly: _readonly,
    );

    await widget.onSave(_nameController.text, config);

    if (mounted) {
      Navigator.pop(context);
    }
  }
}

/// Execution settings for Claude terminal
class _ExecutionSettings extends ConsumerStatefulWidget {
  const _ExecutionSettings();

  @override
  ConsumerState<_ExecutionSettings> createState() => _ExecutionSettingsState();
}

class _ExecutionSettingsState extends ConsumerState<_ExecutionSettings> {
  final _mcpPathController = TextEditingController();
  final _dockerImageController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  void _loadSettings() {
    final configAsync = ref.read(configProvider);
    configAsync.whenData((config) {
      if (config != null) {
        _mcpPathController.text = config.execution.mcpConfigPath ?? '';
        _dockerImageController.text = config.execution.dockerImage;
      }
    });
  }

  @override
  void dispose() {
    _mcpPathController.dispose();
    _dockerImageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final configAsync = ref.watch(configProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.play_circle,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
              ),
              const Gap(12),
              const Text(
                'Execution Settings',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const Gap(8),
          Text(
            'Configure how Claude Code executes tasks',
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textSecondary,
            ),
          ),
          const Gap(24),

          configAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => Center(child: Text('Error: $error')),
            data: (config) {
              final execution = config?.execution ?? const ExecutionConfig();
              return _buildExecutionContent(execution);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildExecutionContent(ExecutionConfig execution) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // YOLO Mode Section
          _buildSectionCard(
            title: 'YOLO Mode',
            subtitle: 'Skip permission prompts (use with caution)',
            icon: Icons.speed,
            iconColor: Colors.orange,
            children: [
              SwitchListTile(
                title: const Text('Enable YOLO Mode'),
                subtitle: const Text(
                  'Claude will execute commands without asking for confirmation. '
                  'Recommended only with Docker sandbox.',
                ),
                value: execution.yoloMode,
                onChanged: (value) => _updateExecution(
                  execution.copyWith(yoloMode: value),
                ),
                activeColor: Colors.orange,
              ),
              if (execution.yoloMode && !execution.useDocker)
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.warning, color: Colors.red, size: 20),
                      const Gap(8),
                      Expanded(
                        child: Text(
                          'Warning: YOLO mode without Docker sandbox can be dangerous. '
                          'Claude will have full access to your system.',
                          style: TextStyle(
                            color: Colors.red.shade700,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const Gap(16),

          // Docker Sandbox Section
          _buildSectionCard(
            title: 'Docker Sandbox',
            subtitle: 'Run Claude in an isolated container',
            icon: Icons.inventory_2,
            iconColor: Colors.blue,
            children: [
              SwitchListTile(
                title: const Text('Use Docker Sandbox'),
                subtitle: const Text(
                  'Execute Claude in a Docker container for isolation. '
                  'Requires Docker to be installed and running.',
                ),
                value: execution.useDocker,
                onChanged: (value) => _updateExecution(
                  execution.copyWith(useDocker: value),
                ),
                activeColor: Colors.blue,
              ),
              if (execution.useDocker) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: TextField(
                    controller: _dockerImageController,
                    decoration: InputDecoration(
                      labelText: 'Docker Image',
                      hintText: 'anthropic/claude-code:latest',
                      prefixIcon: const Icon(Icons.inventory_2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onChanged: (value) => _updateExecution(
                      execution.copyWith(dockerImage: value),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: DropdownButtonFormField<String>(
                    value: execution.networkMode,
                    decoration: InputDecoration(
                      labelText: 'Network Mode',
                      prefixIcon: const Icon(Icons.wifi),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'none',
                        child: Text('None (most secure)'),
                      ),
                      DropdownMenuItem(
                        value: 'bridge',
                        child: Text('Bridge (limited network)'),
                      ),
                      DropdownMenuItem(
                        value: 'host',
                        child: Text('Host (full network access)'),
                      ),
                    ],
                    onChanged: (value) => _updateExecution(
                      execution.copyWith(networkMode: value ?? 'none'),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const Gap(16),

          // MCP Configuration Section
          _buildSectionCard(
            title: 'MCP Configuration',
            subtitle: 'Model Context Protocol settings',
            icon: Icons.extension,
            iconColor: Colors.purple,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _mcpPathController,
                  decoration: InputDecoration(
                    labelText: 'MCP Config Path',
                    hintText: '/path/to/.mcp.json',
                    prefixIcon: const Icon(Icons.file_present),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.folder_open),
                      onPressed: _browseMcpConfig,
                      tooltip: 'Browse',
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onChanged: (value) => _updateExecution(
                    execution.copyWith(
                      mcpConfigPath: value.isEmpty ? null : value,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),

          // Timeout Section
          _buildSectionCard(
            title: 'Execution Timeout',
            subtitle: 'Maximum execution time',
            icon: Icons.timer,
            iconColor: Colors.teal,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          execution.timeoutSeconds == 0
                              ? 'No timeout'
                              : '${execution.timeoutSeconds ~/ 60} minutes',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          execution.timeoutSeconds == 0
                              ? '∞'
                              : '${execution.timeoutSeconds}s',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    Slider(
                      value: execution.timeoutSeconds.toDouble(),
                      min: 0,
                      max: 7200, // 2 hours
                      divisions: 24,
                      label: execution.timeoutSeconds == 0
                          ? 'No timeout'
                          : '${execution.timeoutSeconds ~/ 60}m',
                      onChanged: (value) => _updateExecution(
                        execution.copyWith(timeoutSeconds: value.toInt()),
                      ),
                    ),
                    Text(
                      'Set to 0 for no timeout limit',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      );
  }

  Widget _buildSectionCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }

  Future<void> _updateExecution(ExecutionConfig execution) async {
    final configAsync = ref.read(configProvider);
    configAsync.whenData((config) async {
      if (config != null) {
        final newConfig = config.copyWith(execution: execution);
        final storage = ref.read(jsonStorageProvider);
        await storage.saveConfig(newConfig);
        ref.invalidate(configProvider);
      }
    });
  }

  void _browseMcpConfig() {
    // TODO: Implement file picker for MCP config
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('File picker not implemented yet')),
    );
  }
}

/// Indexing settings with scheduler controls
class _IndexingSettings extends ConsumerStatefulWidget {
  const _IndexingSettings();

  @override
  ConsumerState<_IndexingSettings> createState() => _IndexingSettingsState();
}

class _IndexingSettingsState extends ConsumerState<_IndexingSettings> {
  SchedulerStatusResponse? _schedulerStatus;
  List<RagCollectionStats>? _collectionStats;
  bool _loading = true;
  bool _triggering = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSchedulerStatus();
  }

  Future<void> _loadSchedulerStatus() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final ragService = ref.read(ragServiceProvider);
      final status = await ragService.getSchedulerStatus();
      final stats = await ragService.getCollectionStats();
      if (mounted) {
        setState(() {
          _schedulerStatus = status;
          _collectionStats = stats;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _toggleScheduler() async {
    if (_schedulerStatus == null) return;

    try {
      final ragService = ref.read(ragServiceProvider);
      final status = _schedulerStatus!.running
          ? await ragService.stopScheduler()
          : await ragService.startScheduler();

      if (mounted) {
        setState(() => _schedulerStatus = status);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _triggerNow() async {
    setState(() => _triggering = true);

    try {
      final ragService = ref.read(ragServiceProvider);
      final results = await ragService.triggerScheduler();

      if (mounted) {
        // Refresh status to get updated lastResults
        await _loadSchedulerStatus();

        final totalProcessed = results.fold<int>(0, (sum, r) => sum + r.processedFiles);
        final totalSkipped = results.fold<int>(0, (sum, r) => sum + r.skippedFiles);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Indexed $totalProcessed files, skipped $totalSkipped'),
            backgroundColor: AppTheme.successColor,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: AppTheme.errorColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _triggering = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SettingsHeader(
            title: 'Indexing & Scheduler',
            subtitle: 'Configure automatic codebase indexing for RAG search',
          ),
          const Gap(24),
          _buildSchedulerCard(),
          const Gap(24),
          _buildCollectionStatsCard(),
          const Gap(24),
          _buildLastResultsCard(),
        ],
      ),
    );
  }

  Widget _buildCollectionStatsCard() {
    if (_loading || _collectionStats == null || _collectionStats!.isEmpty) {
      return const SizedBox.shrink();
    }

    // Aggregate stats by collection
    final totalChunks = _collectionStats!.fold<int>(0, (sum, s) => sum + s.chunkCount);

    return _SettingsCard(
      title: 'Indexed Data',
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.successColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.storage,
                  color: AppTheme.successColor,
                  size: 24,
                ),
              ),
              const Gap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$totalChunks chunks',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.successColor,
                      ),
                    ),
                    const Text(
                      'Total indexed in vector database',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSchedulerCard() {
    if (_loading) {
      return _SettingsCard(
        title: 'RAG Scheduler',
        children: [
          const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      );
    }

    if (_error != null) {
      return _SettingsCard(
        title: 'RAG Scheduler',
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.errorColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(Icons.error_outline, color: AppTheme.errorColor),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Failed to connect to scheduler',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.errorColor,
                        ),
                      ),
                      Text(
                        _error!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: _loadSchedulerStatus,
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ],
      );
    }

    final status = _schedulerStatus!;
    final isRunning = status.running;
    final isIndexing = status.indexing;

    return _SettingsCard(
      title: 'RAG Scheduler',
      children: [
        // Status indicator
        Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isRunning ? AppTheme.successColor : AppTheme.textMuted,
                boxShadow: isRunning
                    ? [
                        BoxShadow(
                          color: AppTheme.successColor.withValues(alpha: 0.5),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
            ),
            const Gap(12),
            Text(
              isRunning ? 'Running' : 'Stopped',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isRunning ? AppTheme.successColor : AppTheme.textMuted,
              ),
            ),
            if (isIndexing) ...[
              const Gap(12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const Gap(6),
                    const Text(
                      'Indexing...',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const Spacer(),
            // Refresh button
            IconButton(
              onPressed: _loadSchedulerStatus,
              icon: const Icon(Icons.refresh, size: 20),
              tooltip: 'Refresh status',
            ),
          ],
        ),
        const Gap(20),

        // Timing info
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.bgSecondary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              _InfoRow(
                icon: Icons.history,
                label: 'Last run',
                value: status.lastRunFormatted,
              ),
              const Gap(12),
              _InfoRow(
                icon: Icons.schedule,
                label: 'Next run',
                value: isRunning ? status.nextRunFormatted : 'Not scheduled',
              ),
              const Gap(12),
              _InfoRow(
                icon: Icons.timer,
                label: 'Interval',
                value: 'Every 5 minutes',
              ),
              const Gap(12),
              _InfoRow(
                icon: Icons.hourglass_empty,
                label: 'File age filter',
                value: '60 seconds minimum',
              ),
            ],
          ),
        ),
        const Gap(20),

        // Action buttons
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _toggleScheduler,
                icon: Icon(isRunning ? Icons.stop : Icons.play_arrow),
                label: Text(isRunning ? 'Stop Scheduler' : 'Start Scheduler'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isRunning ? AppTheme.errorColor : AppTheme.successColor,
                  side: BorderSide(
                    color: isRunning ? AppTheme.errorColor : AppTheme.successColor,
                  ),
                ),
              ),
            ),
            const Gap(12),
            Expanded(
              child: FilledButton.icon(
                onPressed: _triggering ? null : _triggerNow,
                icon: _triggering
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.bolt),
                label: Text(_triggering ? 'Indexing...' : 'Index Now'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLastResultsCard() {
    if (_schedulerStatus == null || _schedulerStatus!.lastResults.isEmpty) {
      return _SettingsCard(
        title: 'Last Run Results',
        children: [
          Container(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: const [
                Icon(
                  Icons.inbox,
                  size: 48,
                  color: AppTheme.textMuted,
                ),
                Gap(12),
                Text(
                  'No indexing results yet',
                  style: TextStyle(color: AppTheme.textSecondary),
                ),
                Gap(4),
                Text(
                  'Click "Index Now" to start indexing your repositories',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    // Check if all files were skipped (incremental indexing)
    final totalIndexed = _schedulerStatus!.lastResults.fold<int>(0, (sum, r) => sum + r.processedFiles);
    final totalSkipped = _schedulerStatus!.lastResults.fold<int>(0, (sum, r) => sum + r.skippedFiles);
    final allSkipped = totalIndexed == 0 && totalSkipped > 0;

    return _SettingsCard(
      title: 'Last Run Results',
      children: [
        if (allSkipped) ...[
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppTheme.primaryColor.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: const [
                Icon(
                  Icons.check_circle,
                  color: AppTheme.primaryColor,
                  size: 20,
                ),
                Gap(12),
                Expanded(
                  child: Text(
                    'All files already indexed. Skipped files have not changed since last indexing.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        ..._schedulerStatus!.lastResults.map((result) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.bgSecondary,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.folder,
                    color: AppTheme.primaryColor,
                    size: 20,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        result.repo,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const Gap(4),
                      Row(
                        children: [
                          _ResultBadge(
                            icon: Icons.upload_file,
                            label: '${result.processedFiles} indexed',
                            color: AppTheme.successColor,
                          ),
                          const Gap(8),
                          _ResultBadge(
                            icon: Icons.skip_next,
                            label: '${result.skippedFiles} skipped',
                            color: AppTheme.textMuted,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Text(
                  result.formattedDuration,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppTheme.textSecondary,
                    fontFamily: 'monospace',
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppTheme.textMuted),
        const Gap(8),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 13,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

class _ResultBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _ResultBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: color),
        const Gap(4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: color,
          ),
        ),
      ],
    );
  }
}

/// Workflow settings
class _WorkflowSettings extends ConsumerStatefulWidget {
  const _WorkflowSettings();

  @override
  ConsumerState<_WorkflowSettings> createState() => _WorkflowSettingsState();
}

class _WorkflowSettingsState extends ConsumerState<_WorkflowSettings> {
  bool _tddEnabled = true;
  int _coverageThreshold = 80;
  bool _autoGenerateTests = true;
  bool _runFullSuiteOnComplete = true;

  @override
  Widget build(BuildContext context) {
    final configAsync = ref.watch(configProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SettingsHeader(
            title: 'Workflow Settings',
            subtitle: 'Configure TDD, checkpoints, and approval workflows',
          ),
          const Gap(24),

          // TDD Settings Card
          _SettingsCard(
            title: 'Test-Driven Development (TDD)',
            children: [
              // Enable TDD by default
              SwitchListTile(
                title: const Text('Enable TDD by default'),
                subtitle: const Text('New tasks will have TDD enabled automatically'),
                value: _tddEnabled,
                onChanged: (value) => setState(() => _tddEnabled = value),
                contentPadding: EdgeInsets.zero,
              ),
              const Gap(16),

              // Auto-generate tests
              SwitchListTile(
                title: const Text('Auto-generate test files'),
                subtitle: const Text('Generate test file templates based on acceptance criteria'),
                value: _autoGenerateTests,
                onChanged: _tddEnabled ? (value) => setState(() => _autoGenerateTests = value) : null,
                contentPadding: EdgeInsets.zero,
              ),
              const Gap(16),

              // Run full suite on complete
              SwitchListTile(
                title: const Text('Run full test suite on completion'),
                subtitle: const Text('Run all tests after task completion to check for regressions'),
                value: _runFullSuiteOnComplete,
                onChanged: _tddEnabled ? (value) => setState(() => _runFullSuiteOnComplete = value) : null,
                contentPadding: EdgeInsets.zero,
              ),
              const Gap(16),

              // Coverage threshold
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Minimum coverage threshold',
                          style: TextStyle(
                            color: _tddEnabled ? AppTheme.textPrimary : AppTheme.textMuted,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppTheme.bgTertiary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$_coverageThreshold%',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: _tddEnabled ? AppTheme.primaryColor : AppTheme.textMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Gap(8),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: _tddEnabled ? AppTheme.primaryColor : AppTheme.textMuted,
                      inactiveTrackColor: AppTheme.bgTertiary,
                      thumbColor: _tddEnabled ? AppTheme.primaryColor : AppTheme.textMuted,
                    ),
                    child: Slider(
                      value: _coverageThreshold.toDouble(),
                      min: 0,
                      max: 100,
                      divisions: 20,
                      onChanged: _tddEnabled
                          ? (value) => setState(() => _coverageThreshold = value.round())
                          : null,
                    ),
                  ),
                  Text(
                    'Tasks will warn if coverage falls below this threshold',
                    style: TextStyle(
                      fontSize: 12,
                      color: _tddEnabled ? AppTheme.textSecondary : AppTheme.textMuted,
                    ),
                  ),
                ],
              ),

              const Gap(24),

              // TDD Workflow diagram
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.successColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppTheme.successColor.withValues(alpha: 0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.bug_report, color: AppTheme.successColor, size: 18),
                        const Gap(8),
                        Text(
                          'TDD Workflow',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.successColor,
                          ),
                        ),
                      ],
                    ),
                    const Gap(12),
                    const _TddWorkflowStep(step: 1, label: 'Write tests first', icon: Icons.edit_note),
                    const _TddWorkflowStep(step: 2, label: 'Run tests (expect failure)', icon: Icons.cancel_outlined, color: Colors.red),
                    const _TddWorkflowStep(step: 3, label: 'Implement code', icon: Icons.code),
                    const _TddWorkflowStep(step: 4, label: 'Run tests again', icon: Icons.refresh),
                    const _TddWorkflowStep(step: 5, label: 'Run full suite', icon: Icons.playlist_add_check),
                    const _TddWorkflowStep(step: 6, label: 'Fix if needed', icon: Icons.build, isLast: true),
                  ],
                ),
              ),
            ],
          ),

          const Gap(24),

          // Checkpoints Card
          configAsync.when(
            data: (config) => _SettingsCard(
              title: 'Approval Checkpoints',
              children: [
                if (config?.checkpoints.isEmpty ?? true)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'No checkpoints configured',
                      style: TextStyle(color: AppTheme.textMuted),
                    ),
                  )
                else
                  ...config!.checkpoints.map((checkpoint) {
                    return _CheckpointItem(checkpoint: checkpoint);
                  }),
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Text(
                'Error loading config: $e',
                style: const TextStyle(color: AppTheme.errorColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// TDD workflow step indicator
class _TddWorkflowStep extends StatelessWidget {
  final int step;
  final String label;
  final IconData icon;
  final Color? color;
  final bool isLast;

  const _TddWorkflowStep({
    required this.step,
    required this.label,
    required this.icon,
    this.color,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: color ?? AppTheme.successColor,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$step',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 16,
                color: AppTheme.successColor.withValues(alpha: 0.3),
              ),
          ],
        ),
        const Gap(12),
        Icon(icon, size: 16, color: color ?? AppTheme.textSecondary),
        const Gap(8),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _CheckpointItem extends StatelessWidget {
  final CheckpointConfig checkpoint;

  const _CheckpointItem({required this.checkpoint});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgSecondary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            checkpoint.requireApproval ? Icons.verified_user : Icons.check_circle_outline,
            color: checkpoint.requireApproval ? AppTheme.warningColor : AppTheme.successColor,
            size: 20,
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  checkpoint.stage,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                if (checkpoint.description != null)
                  Text(
                    checkpoint.description!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: checkpoint.requireApproval
                  ? AppTheme.warningColor.withValues(alpha: 0.1)
                  : AppTheme.successColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              checkpoint.requireApproval ? 'Requires Approval' : 'Auto',
              style: TextStyle(
                fontSize: 11,
                color: checkpoint.requireApproval ? AppTheme.warningColor : AppTheme.successColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// About settings
class _AboutSettings extends StatelessWidget {
  const _AboutSettings();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SettingsHeader(
            title: 'About',
            subtitle: 'Information about Kanban-FS',
          ),
          const Gap(24),
          _SettingsCard(
            title: 'Application',
            children: [
              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.dashboard_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const Gap(20),
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Kanban-FS',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        Text(
                          'Smart Multi-Repo Agent Orchestration',
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                        Gap(8),
                        Text(
                          'Version 1.0.0',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Gap(24),
          _SettingsCard(
            title: 'License',
            children: const [
              Text(
                'Apache License 2.0',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              Gap(8),
              Text(
                'Copyright 2026 NetVision Team',
                style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),
          const Gap(24),
          _SettingsCard(
            title: 'Links',
            children: [
              _LinkItem(
                icon: Icons.code,
                title: 'Source Code',
                subtitle: 'GitHub Repository',
                onTap: () {},
              ),
              _LinkItem(
                icon: Icons.description,
                title: 'Documentation',
                subtitle: 'Read the docs',
                onTap: () {},
              ),
              _LinkItem(
                icon: Icons.bug_report,
                title: 'Report Issue',
                subtitle: 'Submit a bug report',
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LinkItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _LinkItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.primaryColor, size: 20),
              const Gap(16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textPrimary,
                      ),
                    ),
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
              const Icon(Icons.chevron_right, color: AppTheme.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

// Helper widgets

class _SettingsHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SettingsHeader({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const Gap(4),
        Text(
          subtitle,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
      ],
    );
  }
}

class _SettingsCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.bgTertiary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

class _TextFieldSetting extends StatelessWidget {
  final String label;
  final String value;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  const _TextFieldSetting({
    required this.label,
    required this.value,
    this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: TextEditingController(text: value),
      decoration: InputDecoration(
        labelText: label,
        enabled: enabled,
      ),
      onChanged: onChanged,
      enabled: enabled,
    );
  }
}

class _DropdownSetting extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String>? onChanged;

  const _DropdownSetting({
    required this.label,
    required this.value,
    required this.items,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(labelText: label),
      items: items.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: (newValue) {
        if (newValue != null) {
          onChanged?.call(newValue);
        }
      },
    );
  }
}

class _KanbanColumnsSetting extends StatelessWidget {
  final List<String> columns;
  final ValueChanged<List<String>>? onChanged;

  const _KanbanColumnsSetting({
    required this.columns,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final column in columns)
          Chip(
            label: Text(column),
            deleteIcon: const Icon(Icons.close, size: 16),
            onDeleted: () {
              final newColumns = List<String>.from(columns)..remove(column);
              onChanged?.call(newColumns);
            },
          ),
        ActionChip(
          avatar: const Icon(Icons.add, size: 16),
          label: const Text('Add'),
          onPressed: () {
            // Show dialog to add column
          },
        ),
      ],
    );
  }
}
