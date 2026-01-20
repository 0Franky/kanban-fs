import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../theme/app_theme.dart';
import '../../widgets/confirm_exit_dialog.dart';

/// Dialog for creating/editing a problem
class ProblemFormDialog extends ConsumerStatefulWidget {
  final Problem? problem; // null for create, non-null for edit

  const ProblemFormDialog({super.key, this.problem});

  @override
  ConsumerState<ProblemFormDialog> createState() => _ProblemFormDialogState();
}

class _ProblemFormDialogState extends ConsumerState<ProblemFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _whatController;
  late final TextEditingController _expectedController;
  late final TextEditingController _actualController;
  late final TextEditingController _acceptanceController;
  late final TextEditingController _constraintsController;
  late final TextEditingController _tagsController;

  final List<String> _selectedRepos = [];
  Complexity _complexity = Complexity.m;
  ProblemType _selectedType = ProblemType.bugFix;
  bool _isLoading = false;

  // Initial values for tracking unsaved changes
  late String _initialTitle;
  late String _initialWhat;
  late String _initialExpected;
  late String _initialActual;
  late String _initialAcceptance;
  late String _initialConstraints;
  late String _initialTags;
  late List<String> _initialRepos;
  late Complexity _initialComplexity;
  late ProblemType _initialType;

  @override
  void initState() {
    super.initState();
    final p = widget.problem;

    _titleController = TextEditingController(text: p?.title ?? '');
    _whatController = TextEditingController(text: p?.spec.what ?? '');
    _expectedController = TextEditingController(text: p?.spec.expected ?? '');
    _actualController = TextEditingController(text: p?.spec.actual ?? '');
    _acceptanceController = TextEditingController(
      text: p?.spec.acceptance.join('\n') ?? '',
    );
    _constraintsController = TextEditingController(
      text: p?.spec.constraints.join('\n') ?? '',
    );
    _tagsController = TextEditingController(
      text: p?.metadata.tags.join(', ') ?? '',
    );

    if (p != null) {
      _selectedRepos.addAll(p.repos);
      _complexity = p.metadata.estimatedComplexity;
      _selectedType = p.type;
    }

    // Store initial values for change detection
    _initialTitle = _titleController.text;
    _initialWhat = _whatController.text;
    _initialExpected = _expectedController.text;
    _initialActual = _actualController.text;
    _initialAcceptance = _acceptanceController.text;
    _initialConstraints = _constraintsController.text;
    _initialTags = _tagsController.text;
    _initialRepos = List.from(_selectedRepos);
    _initialComplexity = _complexity;
    _initialType = _selectedType;

  }

  /// Checks if any field has been modified from its initial value
  bool get _hasUnsavedChanges {
    return _titleController.text != _initialTitle ||
        _whatController.text != _initialWhat ||
        _expectedController.text != _initialExpected ||
        _actualController.text != _initialActual ||
        _acceptanceController.text != _initialAcceptance ||
        _constraintsController.text != _initialConstraints ||
        _tagsController.text != _initialTags ||
        !_listEquals(_selectedRepos, _initialRepos) ||
        _complexity != _initialComplexity ||
        _selectedType != _initialType;
  }

  /// Helper to compare two lists
  bool _listEquals(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _whatController.dispose();
    _expectedController.dispose();
    _actualController.dispose();
    _acceptanceController.dispose();
    _constraintsController.dispose();
    _tagsController.dispose();
    super.dispose();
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
  Widget build(BuildContext context) {
    final configAsync = ref.watch(configProvider);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        await _handleClose();
      },
      child: Dialog(
        backgroundColor: AppTheme.bgSecondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          width: 700,
          constraints: const BoxConstraints(maxHeight: 800),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: AppTheme.bgTertiary),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lightbulb, color: AppTheme.primaryColor),
                  const Gap(12),
                  Text(
                    widget.problem == null ? 'New Problem' : 'Edit Problem',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: _handleClose,
                    icon: const Icon(Icons.close),
                    color: AppTheme.textSecondary,
                  ),
                ],
              ),
            ),

            // Form
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Problem Type and Template Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Problem Type Dropdown
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('Problem Type', icon: Icons.category_outlined),
                                const Gap(8),
                                DropdownButtonFormField<ProblemType>(
                                  value: _selectedType,
                                  decoration: const InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                  ),
                                  items: const [
                                    DropdownMenuItem(
                                      value: ProblemType.newImplementation,
                                      child: Row(
                                        children: [
                                          Icon(Icons.add_circle_outline, size: 18, color: AppTheme.successColor),
                                          Gap(8),
                                          Text('New Implementation'),
                                        ],
                                      ),
                                    ),
                                    DropdownMenuItem(
                                      value: ProblemType.bugFix,
                                      child: Row(
                                        children: [
                                          Icon(Icons.bug_report_outlined, size: 18, color: AppTheme.errorColor),
                                          Gap(8),
                                          Text('Bug Fix'),
                                        ],
                                      ),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    if (value != null) {
                                      setState(() => _selectedType = value);
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),

                          const Gap(16),

                          // Template Selector
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('Use Template', icon: Icons.library_books_outlined, isOptional: true),
                                const Gap(8),
                                OutlinedButton.icon(
                                  onPressed: _showTemplateSelector,
                                  icon: const Icon(Icons.file_copy_outlined, size: 18),
                                  label: const Text('Select Template...'),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                    minimumSize: const Size(double.infinity, 48),
                                    alignment: Alignment.centerLeft,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const Gap(24),

                      // Title
                      _buildLabel('Title'),
                      const Gap(8),
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          hintText: _selectedType == ProblemType.newImplementation
                              ? 'Brief description of the new feature...'
                              : 'Brief description of the problem...',
                        ),
                        validator: (value) =>
                            value?.isEmpty ?? true ? 'Title is required' : null,
                      ),

                      const Gap(24),

                      // What (SPEC) - different label based on type
                      _buildLabel(
                        _selectedType == ProblemType.newImplementation
                            ? 'Feature Description'
                            : 'What is broken?',
                        icon: _selectedType == ProblemType.newImplementation
                            ? Icons.description_outlined
                            : Icons.help_outline,
                      ),
                      const Gap(8),
                      TextFormField(
                        controller: _whatController,
                        decoration: InputDecoration(
                          hintText: _selectedType == ProblemType.newImplementation
                              ? 'Describe the new feature to implement...'
                              : 'Describe what is not working correctly...',
                        ),
                        maxLines: 3,
                        validator: (value) =>
                            value?.isEmpty ?? true ? 'Description is required' : null,
                      ),

                      const Gap(24),

                      // Expected behavior - optional for new implementation, required for bug fix
                      _buildLabel(
                        'Expected Behavior',
                        icon: Icons.check_circle_outline,
                        isOptional: _selectedType == ProblemType.newImplementation,
                      ),
                      const Gap(8),
                      TextFormField(
                        controller: _expectedController,
                        decoration: InputDecoration(
                          hintText: _selectedType == ProblemType.newImplementation
                              ? 'Optional: Expected behavior of the feature...'
                              : 'What should happen...',
                        ),
                        maxLines: 2,
                        validator: _selectedType == ProblemType.bugFix
                            ? (value) => value?.isEmpty ?? true ? 'Expected behavior is required for bug fixes' : null
                            : null,
                      ),

                      // Actual behavior - only for bug fix
                      if (_selectedType == ProblemType.bugFix) ...[
                        const Gap(24),
                        _buildLabel('Actual Behavior', icon: Icons.error_outline),
                        const Gap(8),
                        TextFormField(
                          controller: _actualController,
                          decoration: const InputDecoration(
                            hintText: 'What is happening instead...',
                          ),
                          maxLines: 2,
                          validator: (value) =>
                              value?.isEmpty ?? true ? 'Actual behavior is required' : null,
                        ),
                      ],

                      const Gap(24),

                      // Acceptance criteria - required for new implementation, optional for bug fix
                      _buildLabel(
                        'Acceptance Criteria',
                        icon: Icons.checklist,
                        isOptional: _selectedType == ProblemType.bugFix,
                      ),
                      const Gap(8),
                      TextFormField(
                        controller: _acceptanceController,
                        decoration: InputDecoration(
                          hintText: _selectedType == ProblemType.newImplementation
                              ? 'Criteria for the feature to be complete (one per line)...'
                              : 'Optional: Success criteria (one per line)...',
                        ),
                        maxLines: 4,
                        validator: _selectedType == ProblemType.newImplementation
                            ? (value) => value?.isEmpty ?? true ? 'Acceptance criteria required for new implementations' : null
                            : null,
                      ),

                      const Gap(24),

                      // Constraints
                      _buildLabel('Constraints', icon: Icons.block),
                      const Gap(8),
                      TextFormField(
                        controller: _constraintsController,
                        decoration: const InputDecoration(
                          hintText: 'Technical or business constraints (one per line)...',
                        ),
                        maxLines: 3,
                      ),

                      const Gap(24),

                      // Repositories
                      _buildLabel('Repositories', icon: Icons.folder_outlined),
                      const Gap(8),
                      configAsync.when(
                        data: (config) {
                          if (config == null || config.repos.isEmpty) {
                            return const Text(
                              'No repositories configured',
                              style: TextStyle(color: AppTheme.textMuted),
                            );
                          }
                          return Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: config.repos.entries.map((entry) {
                              final isSelected = _selectedRepos.contains(entry.key);
                              return FilterChip(
                                label: Text(entry.key),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      _selectedRepos.add(entry.key);
                                    } else {
                                      _selectedRepos.remove(entry.key);
                                    }
                                  });
                                },
                                selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                                checkmarkColor: AppTheme.primaryColor,
                              );
                            }).toList(),
                          );
                        },
                        loading: () => const CircularProgressIndicator(),
                        error: (_, __) => const Text(
                          'Error loading repositories',
                          style: TextStyle(color: AppTheme.errorColor),
                        ),
                      ),

                      const Gap(24),

                      // Complexity & Tags row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Complexity
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('Complexity'),
                                const Gap(8),
                                SegmentedButton<Complexity>(
                                  segments: Complexity.values.map((c) {
                                    return ButtonSegment(
                                      value: c,
                                      label: Text(c.name.toUpperCase()),
                                    );
                                  }).toList(),
                                  selected: {_complexity},
                                  onSelectionChanged: (selection) {
                                    setState(() {
                                      _complexity = selection.first;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),

                          const Gap(24),

                          // Tags
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel('Tags'),
                                const Gap(8),
                                TextFormField(
                                  controller: _tagsController,
                                  decoration: const InputDecoration(
                                    hintText: 'auth, api, security...',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Actions
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                border: Border(
                  top: BorderSide(color: AppTheme.bgTertiary),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: _isLoading ? null : _handleClose,
                    child: const Text('Cancel'),
                  ),
                  const Gap(12),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    child: _isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(widget.problem == null ? 'Create' : 'Save'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }

  Widget _buildLabel(String text, {IconData? icon, bool isOptional = false}) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 16, color: AppTheme.textSecondary),
          const Gap(6),
        ],
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppTheme.textSecondary,
          ),
        ),
        if (isOptional) ...[
          const Gap(6),
          Text(
            '(optional)',
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: AppTheme.textMuted,
            ),
          ),
        ],
      ],
    );
  }

  /// Shows the template selector dialog
  void _showTemplateSelector() {
    showDialog(
      context: context,
      builder: (context) => _TemplateSelectorDialog(
        onTemplateSelected: _applyTemplate,
      ),
    );
  }

  /// Applies a template to the form fields
  void _applyTemplate(ProblemTemplate template) {
    setState(() {
      // Set the problem type from template
      _selectedType = template.defaultType;

      // Set title with template name as prefix if empty
      if (_titleController.text.isEmpty) {
        _titleController.text = '';
      }

      // Apply spec template placeholders
      _whatController.text = template.specTemplate.whatPlaceholder;
      _expectedController.text = template.specTemplate.expectedPlaceholder;
      _actualController.text = template.specTemplate.actualPlaceholder;

      // Apply acceptance criteria templates
      if (template.specTemplate.acceptanceTemplates.isNotEmpty) {
        _acceptanceController.text = template.specTemplate.acceptanceTemplates.join('\n');
      }

      // Apply constraint templates
      if (template.specTemplate.constraintTemplates.isNotEmpty) {
        _constraintsController.text = template.specTemplate.constraintTemplates.join('\n');
      }

      // Apply suggested tags
      if (template.suggestedTags.isNotEmpty) {
        _tagsController.text = template.suggestedTags.join(', ');
      }

      // Apply default complexity
      _complexity = template.defaultComplexity;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final spec = ProblemSpec(
        what: _whatController.text.trim(),
        expected: _expectedController.text.trim(),
        actual: _actualController.text.trim(),
        acceptance: _acceptanceController.text
            .split('\n')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
        constraints: _constraintsController.text
            .split('\n')
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .toList(),
      );

      final tags = _tagsController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();

      final notifier = ref.read(problemNotifierProvider.notifier);

      if (widget.problem == null) {
        await notifier.createProblem(
          title: _titleController.text.trim(),
          spec: spec,
          repos: _selectedRepos,
          type: _selectedType,
          tags: tags,
          complexity: _complexity,
        );
      } else {
        await notifier.updateProblem(
          widget.problem!.copyWith(
            title: _titleController.text.trim(),
            type: _selectedType,
            spec: spec,
            repos: _selectedRepos,
            metadata: widget.problem!.metadata.copyWith(
              estimatedComplexity: _complexity,
              tags: tags,
            ),
          ),
        );
      }

      if (mounted) {
        Navigator.of(context).pop();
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
        setState(() => _isLoading = false);
      }
    }
  }
}

/// Dialog for selecting a problem template
class _TemplateSelectorDialog extends StatefulWidget {
  final void Function(ProblemTemplate) onTemplateSelected;

  const _TemplateSelectorDialog({required this.onTemplateSelected});

  @override
  State<_TemplateSelectorDialog> createState() => _TemplateSelectorDialogState();
}

class _TemplateSelectorDialogState extends State<_TemplateSelectorDialog> {
  TemplateCategory? _selectedCategory;
  String _searchQuery = '';

  List<ProblemTemplate> get _filteredTemplates {
    var templates = BuiltInTemplates.templates;

    // Filter by category
    if (_selectedCategory != null) {
      templates = templates.where((t) => t.category == _selectedCategory).toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      templates = templates.where((t) =>
          t.name.toLowerCase().contains(query) ||
          t.description.toLowerCase().contains(query) ||
          t.suggestedTags.any((tag) => tag.toLowerCase().contains(query))
      ).toList();
    }

    return templates;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppTheme.bgSecondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: 600,
        constraints: const BoxConstraints(maxHeight: 700),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppTheme.bgTertiary)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.library_books, color: AppTheme.primaryColor),
                      const Gap(12),
                      const Expanded(
                        child: Text(
                          'Select Template',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                        color: AppTheme.textSecondary,
                      ),
                    ],
                  ),
                  const Gap(16),
                  // Search field
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search templates...',
                      prefixIcon: Icon(Icons.search, size: 20),
                      isDense: true,
                    ),
                    onChanged: (value) => setState(() => _searchQuery = value),
                  ),
                  const Gap(12),
                  // Category filter chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilterChip(
                        label: const Text('All'),
                        selected: _selectedCategory == null,
                        onSelected: (selected) {
                          if (selected) setState(() => _selectedCategory = null);
                        },
                        selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                      ),
                      ...TemplateCategory.values.map((category) {
                        final hasTemplates = BuiltInTemplates.templates
                            .any((t) => t.category == category);
                        if (!hasTemplates) return const SizedBox.shrink();
                        return FilterChip(
                          label: Text(_categoryLabel(category)),
                          selected: _selectedCategory == category,
                          onSelected: (selected) {
                            setState(() => _selectedCategory = selected ? category : null);
                          },
                          selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            // Template list
            Flexible(
              child: _filteredTemplates.isEmpty
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Text(
                          'No templates found',
                          style: TextStyle(color: AppTheme.textMuted),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _filteredTemplates.length,
                      separatorBuilder: (_, __) => const Gap(8),
                      itemBuilder: (context, index) {
                        final template = _filteredTemplates[index];
                        return _TemplateCard(
                          template: template,
                          onTap: () {
                            widget.onTemplateSelected(template);
                            Navigator.of(context).pop();
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  String _categoryLabel(TemplateCategory category) {
    switch (category) {
      case TemplateCategory.authentication:
        return 'Authentication';
      case TemplateCategory.database:
        return 'Database';
      case TemplateCategory.integration:
        return 'Integration';
      case TemplateCategory.performance:
        return 'Performance';
      case TemplateCategory.security:
        return 'Security';
      case TemplateCategory.uiUx:
        return 'UI/UX';
      case TemplateCategory.api:
        return 'API';
      case TemplateCategory.testing:
        return 'Testing';
      case TemplateCategory.refactoring:
        return 'Refactoring';
      case TemplateCategory.custom:
        return 'Custom';
    }
  }
}

/// Card widget for displaying a template
class _TemplateCard extends StatelessWidget {
  final ProblemTemplate template;
  final VoidCallback onTap;

  const _TemplateCard({
    required this.template,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.bgPrimary,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.bgTertiary),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    _categoryIcon(template.category),
                    size: 20,
                    color: _categoryColor(template.category),
                  ),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      template.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: template.defaultType == ProblemType.bugFix
                          ? AppTheme.errorColor.withOpacity(0.1)
                          : AppTheme.successColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      template.defaultType == ProblemType.bugFix ? 'Bug Fix' : 'New',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: template.defaultType == ProblemType.bugFix
                            ? AppTheme.errorColor
                            : AppTheme.successColor,
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(8),
              Text(
                template.description,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppTheme.textSecondary,
                ),
              ),
              if (template.suggestedTags.isNotEmpty) ...[
                const Gap(8),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: template.suggestedTags.map((tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppTheme.bgTertiary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  )).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  IconData _categoryIcon(TemplateCategory category) {
    switch (category) {
      case TemplateCategory.authentication:
        return Icons.lock_outline;
      case TemplateCategory.database:
        return Icons.storage_outlined;
      case TemplateCategory.integration:
        return Icons.hub_outlined;
      case TemplateCategory.performance:
        return Icons.speed_outlined;
      case TemplateCategory.security:
        return Icons.shield_outlined;
      case TemplateCategory.uiUx:
        return Icons.brush_outlined;
      case TemplateCategory.api:
        return Icons.api_outlined;
      case TemplateCategory.testing:
        return Icons.bug_report_outlined;
      case TemplateCategory.refactoring:
        return Icons.auto_fix_high_outlined;
      case TemplateCategory.custom:
        return Icons.tune_outlined;
    }
  }

  Color _categoryColor(TemplateCategory category) {
    switch (category) {
      case TemplateCategory.authentication:
        return Colors.blue;
      case TemplateCategory.database:
        return Colors.green;
      case TemplateCategory.integration:
        return Colors.purple;
      case TemplateCategory.performance:
        return Colors.orange;
      case TemplateCategory.security:
        return Colors.red;
      case TemplateCategory.uiUx:
        return Colors.pink;
      case TemplateCategory.api:
        return Colors.teal;
      case TemplateCategory.testing:
        return Colors.amber;
      case TemplateCategory.refactoring:
        return Colors.cyan;
      case TemplateCategory.custom:
        return AppTheme.textMuted;
    }
  }
}
