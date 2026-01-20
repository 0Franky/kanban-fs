import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

/// Interactive dependency graph visualization for Issues
class DependencyGraph extends StatefulWidget {
  final List<Issue> issues;
  final String? selectedIssueId;
  final ValueChanged<String>? onIssueSelected;

  const DependencyGraph({
    super.key,
    required this.issues,
    this.selectedIssueId,
    this.onIssueSelected,
  });

  @override
  State<DependencyGraph> createState() => _DependencyGraphState();
}

class _DependencyGraphState extends State<DependencyGraph> {
  final Graph graph = Graph()..isTree = false;
  late BuchheimWalkerConfiguration builder;
  final TransformationController _transformationController = TransformationController();

  Set<String> _criticalPath = {};
  double _scale = 1.0;

  @override
  void initState() {
    super.initState();
    builder = BuchheimWalkerConfiguration()
      ..siblingSeparation = 60
      ..levelSeparation = 80
      ..subtreeSeparation = 80
      ..orientation = BuchheimWalkerConfiguration.ORIENTATION_TOP_BOTTOM;

    _buildGraph();
    _calculateCriticalPath();
  }

  @override
  void didUpdateWidget(DependencyGraph oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.issues != widget.issues) {
      _buildGraph();
      _calculateCriticalPath();
    }
  }

  void _buildGraph() {
    graph.nodes.clear();
    graph.edges.clear();

    // Create nodes for each issue
    final nodeMap = <String, Node>{};
    for (final issue in widget.issues) {
      final node = Node.Id(issue.id);
      nodeMap[issue.id] = node;
      graph.addNode(node);
    }

    // Create edges for dependencies
    for (final issue in widget.issues) {
      for (final depId in issue.dependencies) {
        final sourceNode = nodeMap[depId];
        final targetNode = nodeMap[issue.id];
        if (sourceNode != null && targetNode != null) {
          graph.addEdge(sourceNode, targetNode);
        }
      }
    }
  }

  void _calculateCriticalPath() {
    // Find issues with no dependents (end nodes)
    final endNodes = widget.issues.where((i) => i.dependents.isEmpty).toList();

    // Calculate longest path to each end node
    _criticalPath = {};

    for (final endNode in endNodes) {
      final path = _findLongestPath(endNode.id, {});
      if (path.length > _criticalPath.length) {
        _criticalPath = path;
      }
    }
  }

  Set<String> _findLongestPath(String issueId, Set<String> visited) {
    if (visited.contains(issueId)) return {};

    final issue = widget.issues.where((i) => i.id == issueId).firstOrNull;
    if (issue == null) return {};

    visited.add(issueId);

    if (issue.dependencies.isEmpty) {
      return {issueId};
    }

    Set<String> longestPath = {};
    for (final depId in issue.dependencies) {
      final path = _findLongestPath(depId, Set.from(visited));
      if (path.length > longestPath.length) {
        longestPath = path;
      }
    }

    return {...longestPath, issueId};
  }

  @override
  void dispose() {
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.issues.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.device_hub,
              size: 48,
              color: AppTheme.textMuted,
            ),
            SizedBox(height: 16),
            Text(
              'No dependencies to show',
              style: TextStyle(color: AppTheme.textMuted),
            ),
          ],
        ),
      );
    }

    // Check if there are any dependencies
    final hasDependencies = widget.issues.any((i) => i.dependencies.isNotEmpty);

    if (!hasDependencies) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.check_circle_outline,
              size: 48,
              color: AppTheme.successColor,
            ),
            const SizedBox(height: 16),
            const Text(
              'No dependencies',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'All ${widget.issues.length} issues can run in parallel',
              style: const TextStyle(color: AppTheme.textSecondary),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Controls
        _buildControls(),
        const Divider(height: 1),

        // Graph
        Expanded(
          child: InteractiveViewer(
            constrained: false,
            boundaryMargin: const EdgeInsets.all(100),
            minScale: 0.3,
            maxScale: 3.0,
            transformationController: _transformationController,
            onInteractionUpdate: (details) {
              setState(() {
                _scale = _transformationController.value.getMaxScaleOnAxis();
              });
            },
            child: GraphView(
              graph: graph,
              algorithm: BuchheimWalkerAlgorithm(builder, TreeEdgeRenderer(builder)),
              paint: Paint()
                ..color = AppTheme.textMuted
                ..strokeWidth = 1.5
                ..style = PaintingStyle.stroke,
              builder: (Node node) {
                final issueId = node.key!.value as String;
                return _buildNode(issueId);
              },
            ),
          ),
        ),

        // Legend
        _buildLegend(),
      ],
    );
  }

  Widget _buildControls() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          // Zoom controls
          IconButton(
            onPressed: _zoomIn,
            icon: const Icon(Icons.zoom_in, size: 20),
            tooltip: 'Zoom in',
            style: IconButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
            ),
          ),
          Text(
            '${(_scale * 100).round()}%',
            style: const TextStyle(
              fontSize: 12,
              color: AppTheme.textMuted,
            ),
          ),
          IconButton(
            onPressed: _zoomOut,
            icon: const Icon(Icons.zoom_out, size: 20),
            tooltip: 'Zoom out',
            style: IconButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
            ),
          ),
          IconButton(
            onPressed: _resetView,
            icon: const Icon(Icons.fit_screen, size: 20),
            tooltip: 'Reset view',
            style: IconButton.styleFrom(
              foregroundColor: AppTheme.textSecondary,
            ),
          ),
          const Spacer(),
          if (_criticalPath.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.errorColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.route, size: 14, color: AppTheme.errorColor),
                  const SizedBox(width: 4),
                  Text(
                    'Critical path: ${_criticalPath.length}',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppTheme.errorColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNode(String issueId) {
    final issue = widget.issues.where((i) => i.id == issueId).firstOrNull;
    if (issue == null) return const SizedBox.shrink();

    final isSelected = widget.selectedIssueId == issueId;
    final isOnCriticalPath = _criticalPath.contains(issueId);
    final statusColor = AppTheme.getStatusColor(issue.status.name);

    return GestureDetector(
      onTap: () => widget.onIssueSelected?.call(issueId),
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? statusColor.withValues(alpha: 0.3)
              : statusColor.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isOnCriticalPath
                ? AppTheme.errorColor
                : isSelected
                    ? statusColor
                    : statusColor.withValues(alpha: 0.5),
            width: isOnCriticalPath || isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: statusColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    issueId,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                if (isOnCriticalPath)
                  const Icon(
                    Icons.local_fire_department,
                    size: 12,
                    color: AppTheme.errorColor,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            // Title
            Text(
              issue.title.length > 40
                  ? '${issue.title.substring(0, 40)}...'
                  : issue.title,
              style: const TextStyle(
                fontSize: 10,
                color: AppTheme.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 6),
            // Footer row
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppTheme.bgTertiary,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    issue.repo,
                    style: const TextStyle(
                      fontSize: 9,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  issue.metadata.complexity.name.toUpperCase(),
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.getComplexityColor(issue.metadata.complexity.name),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: AppTheme.bgSecondary,
        border: Border(
          top: BorderSide(color: AppTheme.bgTertiary),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _legendItem(AppTheme.statusPending, 'Pending'),
          const SizedBox(width: 16),
          _legendItem(AppTheme.statusInProgress, 'In Progress'),
          const SizedBox(width: 16),
          _legendItem(AppTheme.statusCompleted, 'Completed'),
          const SizedBox(width: 16),
          _legendItem(AppTheme.statusFailed, 'Failed'),
          const SizedBox(width: 24),
          Container(
            width: 1,
            height: 16,
            color: AppTheme.bgTertiary,
          ),
          const SizedBox(width: 24),
          const Icon(Icons.local_fire_department, size: 14, color: AppTheme.errorColor),
          const SizedBox(width: 4),
          const Text(
            'Critical Path',
            style: TextStyle(fontSize: 11, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
        ),
      ],
    );
  }

  void _zoomIn() {
    final currentScale = _transformationController.value.getMaxScaleOnAxis();
    final newScale = (currentScale * 1.2).clamp(0.3, 3.0);
    _setScale(newScale);
  }

  void _zoomOut() {
    final currentScale = _transformationController.value.getMaxScaleOnAxis();
    final newScale = (currentScale / 1.2).clamp(0.3, 3.0);
    _setScale(newScale);
  }

  void _setScale(double scale) {
    final matrix = _transformationController.value.clone();
    final currentScale = matrix.getMaxScaleOnAxis();
    final scaleFactor = scale / currentScale;
    // Scale the matrix by applying a scale transformation
    final scaleMatrix = Matrix4.identity()..setEntry(0, 0, scaleFactor)..setEntry(1, 1, scaleFactor);
    _transformationController.value = scaleMatrix * matrix;
    setState(() {
      _scale = scale;
    });
  }

  void _resetView() {
    _transformationController.value = Matrix4.identity();
    setState(() {
      _scale = 1.0;
    });
  }
}

/// Compact dependency graph for sidebar/small spaces
class CompactDependencyGraph extends StatelessWidget {
  final List<Issue> issues;

  const CompactDependencyGraph({
    super.key,
    required this.issues,
  });

  @override
  Widget build(BuildContext context) {
    if (issues.isEmpty) {
      return const Center(
        child: Text(
          'No issues',
          style: TextStyle(color: AppTheme.textMuted),
        ),
      );
    }

    // Build a simplified tree view
    final rootIssues = issues.where((i) => i.dependencies.isEmpty).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final root in rootIssues)
            _buildIssueTree(root, 0),
          // Show issues that have dependencies but their dependencies are not in this list
          for (final issue in issues.where((i) =>
              i.dependencies.isNotEmpty &&
              !rootIssues.contains(i) &&
              !i.dependencies.any((d) => issues.any((i2) => i2.id == d))))
            _buildIssueTree(issue, 0),
        ],
      ),
    );
  }

  Widget _buildIssueTree(Issue issue, int depth) {
    final statusColor = AppTheme.getStatusColor(issue.status.name);
    final dependents = issues.where((i) => i.dependencies.contains(issue.id)).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: depth * 20.0, bottom: 8),
          child: Row(
            children: [
              if (depth > 0) ...[
                Container(
                  width: 16,
                  height: 1,
                  color: AppTheme.textMuted.withValues(alpha: 0.3),
                ),
                const Icon(Icons.arrow_right, size: 14, color: AppTheme.textMuted),
              ],
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: statusColor.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      issue.id,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  issue.title,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        for (final dependent in dependents)
          _buildIssueTree(dependent, depth + 1),
      ],
    );
  }
}
