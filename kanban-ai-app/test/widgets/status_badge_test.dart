import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/widgets/status_badge.dart';
import 'package:kanban_ai/theme/app_theme.dart';

void main() {
  group('StatusBadge', () {
    Widget createTestWidget(String status, {bool showIcon = true}) {
      return MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: StatusBadge(status: status, showIcon: showIcon),
        ),
      );
    }

    group('Status text formatting', () {
      testWidgets('formats snake_case to Title Case', (tester) async {
        await tester.pumpWidget(createTestWidget('in_progress'));
        expect(find.text('In Progress'), findsOneWidget);
      });

      testWidgets('formats single word with capitalization', (tester) async {
        await tester.pumpWidget(createTestWidget('pending'));
        expect(find.text('Pending'), findsOneWidget);
      });

      testWidgets('formats completed status', (tester) async {
        await tester.pumpWidget(createTestWidget('completed'));
        expect(find.text('Completed'), findsOneWidget);
      });

      testWidgets('formats waiting_approval status', (tester) async {
        await tester.pumpWidget(createTestWidget('waiting_approval'));
        expect(find.text('Waiting Approval'), findsOneWidget);
      });
    });

    group('Status icons', () {
      testWidgets('shows schedule icon for pending', (tester) async {
        await tester.pumpWidget(createTestWidget('pending'));
        expect(find.byIcon(Icons.schedule), findsOneWidget);
      });

      testWidgets('shows schedule icon for draft', (tester) async {
        await tester.pumpWidget(createTestWidget('draft'));
        expect(find.byIcon(Icons.schedule), findsOneWidget);
      });

      testWidgets('shows play icon for in_progress', (tester) async {
        await tester.pumpWidget(createTestWidget('in_progress'));
        expect(find.byIcon(Icons.play_circle_outline), findsOneWidget);
      });

      testWidgets('shows play icon for running', (tester) async {
        await tester.pumpWidget(createTestWidget('running'));
        expect(find.byIcon(Icons.play_circle_outline), findsOneWidget);
      });

      testWidgets('shows play icon for analyzing', (tester) async {
        await tester.pumpWidget(createTestWidget('analyzing'));
        expect(find.byIcon(Icons.play_circle_outline), findsOneWidget);
      });

      testWidgets('shows check icon for completed', (tester) async {
        await tester.pumpWidget(createTestWidget('completed'));
        expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      });

      testWidgets('shows check icon for resolved', (tester) async {
        await tester.pumpWidget(createTestWidget('resolved'));
        expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      });

      testWidgets('shows check icon for done', (tester) async {
        await tester.pumpWidget(createTestWidget('done'));
        expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
      });

      testWidgets('shows error icon for failed', (tester) async {
        await tester.pumpWidget(createTestWidget('failed'));
        expect(find.byIcon(Icons.error_outline), findsOneWidget);
      });

      testWidgets('shows error icon for rolled_back', (tester) async {
        await tester.pumpWidget(createTestWidget('rolled_back'));
        expect(find.byIcon(Icons.error_outline), findsOneWidget);
      });

      testWidgets('shows pause icon for blocked', (tester) async {
        await tester.pumpWidget(createTestWidget('blocked'));
        expect(find.byIcon(Icons.pause_circle_outline), findsOneWidget);
      });

      testWidgets('shows rocket icon for ready', (tester) async {
        await tester.pumpWidget(createTestWidget('ready'));
        expect(find.byIcon(Icons.rocket_launch_outlined), findsOneWidget);
      });

      testWidgets('shows tree icon for issues_created', (tester) async {
        await tester.pumpWidget(createTestWidget('issues_created'));
        expect(find.byIcon(Icons.account_tree_outlined), findsOneWidget);
      });

      testWidgets('shows help icon for unknown status', (tester) async {
        await tester.pumpWidget(createTestWidget('unknown_status'));
        expect(find.byIcon(Icons.help_outline), findsOneWidget);
      });
    });

    group('Icon visibility', () {
      testWidgets('shows icon by default', (tester) async {
        await tester.pumpWidget(createTestWidget('pending'));
        expect(find.byType(Icon), findsOneWidget);
      });

      testWidgets('hides icon when showIcon is false', (tester) async {
        await tester.pumpWidget(createTestWidget('pending', showIcon: false));
        expect(find.byType(Icon), findsNothing);
      });
    });

    group('Widget structure', () {
      testWidgets('renders with Container', (tester) async {
        await tester.pumpWidget(createTestWidget('pending'));
        expect(find.byType(Container), findsWidgets);
      });

      testWidgets('renders with Row for layout', (tester) async {
        await tester.pumpWidget(createTestWidget('pending'));
        expect(find.byType(Row), findsOneWidget);
      });

      testWidgets('renders Text widget with status', (tester) async {
        await tester.pumpWidget(createTestWidget('pending'));
        expect(find.byType(Text), findsOneWidget);
      });
    });
  });
}
