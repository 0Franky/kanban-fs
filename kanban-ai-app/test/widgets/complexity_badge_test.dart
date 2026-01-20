import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kanban_ai/widgets/complexity_badge.dart';
import 'package:kanban_ai/theme/app_theme.dart';

void main() {
  group('ComplexityBadge', () {
    Widget createTestWidget(String complexity) {
      return MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: ComplexityBadge(complexity: complexity),
        ),
      );
    }

    group('Complexity text display', () {
      testWidgets('displays XS in uppercase', (tester) async {
        await tester.pumpWidget(createTestWidget('xs'));
        expect(find.text('XS'), findsOneWidget);
      });

      testWidgets('displays S in uppercase', (tester) async {
        await tester.pumpWidget(createTestWidget('s'));
        expect(find.text('S'), findsOneWidget);
      });

      testWidgets('displays M in uppercase', (tester) async {
        await tester.pumpWidget(createTestWidget('m'));
        expect(find.text('M'), findsOneWidget);
      });

      testWidgets('displays L in uppercase', (tester) async {
        await tester.pumpWidget(createTestWidget('l'));
        expect(find.text('L'), findsOneWidget);
      });

      testWidgets('displays XL in uppercase', (tester) async {
        await tester.pumpWidget(createTestWidget('xl'));
        expect(find.text('XL'), findsOneWidget);
      });

      testWidgets('handles already uppercase input', (tester) async {
        await tester.pumpWidget(createTestWidget('XL'));
        expect(find.text('XL'), findsOneWidget);
      });

      testWidgets('handles mixed case input', (tester) async {
        await tester.pumpWidget(createTestWidget('Xl'));
        expect(find.text('XL'), findsOneWidget);
      });
    });

    group('Widget structure', () {
      testWidgets('renders Container', (tester) async {
        await tester.pumpWidget(createTestWidget('M'));
        expect(find.byType(Container), findsWidgets);
      });

      testWidgets('renders Text', (tester) async {
        await tester.pumpWidget(createTestWidget('M'));
        expect(find.byType(Text), findsOneWidget);
      });

      testWidgets('does not render Icon', (tester) async {
        await tester.pumpWidget(createTestWidget('M'));
        expect(find.byType(Icon), findsNothing);
      });
    });

    group('All complexity levels render', () {
      for (final complexity in ['XS', 'S', 'M', 'L', 'XL']) {
        testWidgets('renders $complexity badge', (tester) async {
          await tester.pumpWidget(createTestWidget(complexity));
          expect(find.text(complexity), findsOneWidget);
        });
      }
    });
  });
}
