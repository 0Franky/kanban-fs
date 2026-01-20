import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/providers.dart';
import '../theme/app_theme.dart';
import 'analytics/analytics_screen.dart';
import 'problem/problem_list_screen.dart';
import 'issues/issues_list_screen.dart';
import 'kanban/kanban_board_screen.dart';
import 'roadmap/roadmap_screen.dart';
import 'settings/settings_screen.dart';

/// Main screen with navigation rail
class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentView = ref.watch(currentViewProvider);

    return Scaffold(
      body: Row(
        children: [
          // Navigation Rail
          NavigationRail(
            selectedIndex: currentView.index,
            onDestinationSelected: (index) {
              ref.read(currentViewProvider.notifier).state = AppView.values[index];
            },
            labelType: NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.dashboard_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Kanban-FS',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.lightbulb_outline),
                selectedIcon: Icon(Icons.lightbulb),
                label: Text('Problems'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.account_tree_outlined),
                selectedIcon: Icon(Icons.account_tree),
                label: Text('Issues'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.view_kanban_outlined),
                selectedIcon: Icon(Icons.view_kanban),
                label: Text('Kanban'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.timeline_outlined),
                selectedIcon: Icon(Icons.timeline),
                label: Text('Roadmap'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.analytics_outlined),
                selectedIcon: Icon(Icons.analytics),
                label: Text('Analytics'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Settings'),
              ),
            ],
          ),

          // Divider
          const VerticalDivider(thickness: 1, width: 1),

          // Content
          Expanded(
            child: _buildContent(currentView),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(AppView view) {
    switch (view) {
      case AppView.problems:
        return const ProblemListScreen();
      case AppView.issues:
        return const IssuesListScreen();
      case AppView.kanban:
        return const KanbanBoardScreen();
      case AppView.roadmap:
        return const RoadmapScreen();
      case AppView.analytics:
        return const AnalyticsScreen();
      case AppView.settings:
        return const SettingsScreen();
    }
  }
}
