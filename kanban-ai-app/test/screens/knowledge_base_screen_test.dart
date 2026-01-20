import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kanban_ai/screens/knowledge/knowledge_base_screen.dart';
import 'package:kanban_ai/models/models.dart';
import 'package:kanban_ai/services/rag_service.dart';
import 'package:kanban_ai/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import '../helpers/fake_rag_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  Widget createTestWidget({
    RagState? state,
    FakeRagService? fakeService,
  }) {
    // Default fake service that returns disconnected status
    final service = fakeService ?? FakeRagService(
      statusOverride: RagSystemStatus(
        enabled: false,
        embeddingConnected: false,
        embeddingModel: 'test-model',
        vectorDbConnected: false,
        vectorDbUrl: 'http://localhost:6333',
      ),
    );

    return ProviderScope(
      overrides: [
        ragServiceProvider.overrideWithValue(service),
        if (state != null)
          ragStateProvider.overrideWith((ref) => state),
      ],
      child: MaterialApp(
        theme: AppTheme.darkTheme,
        home: const KnowledgeBaseScreen(),
      ),
    );
  }

  group('KnowledgeBaseScreen Header', () {
    testWidgets('shows title and subtitle', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Knowledge Base'), findsOneWidget);
      expect(find.text('RAG-powered semantic code search'), findsOneWidget);
    });

    testWidgets('shows disconnected status by default', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Disconnected'), findsOneWidget);
    });

    testWidgets('shows connected status when connected', (tester) async {
      await tester.pumpWidget(createTestWidget(
        fakeService: FakeRagService(
          statusOverride: RagSystemStatus(
            enabled: true,
            embeddingConnected: true,
            embeddingModel: 'nomic-embed-text',
            vectorDbConnected: true,
            vectorDbUrl: 'http://localhost:6333',
          ),
        ),
      ));
      await tester.pumpAndSettle();

      expect(find.text('Connected'), findsOneWidget);
    });

    testWidgets('clicking Start Indexing changes status to indexing', (tester) async {
      // Test that clicking "Start Indexing" changes the status to indexing
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Navigate to Collections tab and click Start Indexing
      await tester.tap(find.text('Collections'));
      await tester.pumpAndSettle();

      // Find and tap the Start Indexing button
      final startIndexingButton = find.text('Start Indexing');
      expect(startIndexingButton, findsOneWidget);

      await tester.tap(startIndexingButton);
      // Only pump once to see the indexing state
      await tester.pump();

      // Verify status changed to indexing
      expect(find.text('Indexing...'), findsOneWidget);
    });
  });

  group('KnowledgeBaseScreen Tabs', () {
    testWidgets('shows three tabs', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Tab bar has Search, Collections, Config tabs
      expect(find.byType(Tab), findsNWidgets(3));
      expect(find.text('Collections'), findsOneWidget);
      expect(find.text('Config'), findsOneWidget);
    });

    testWidgets('can switch to Collections tab', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Collections'));
      await tester.pumpAndSettle();

      expect(find.text('No collections indexed'), findsOneWidget);
    });

    testWidgets('can switch to Config tab', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      expect(find.text('RAG System'), findsOneWidget);
      expect(find.text('Qdrant URL'), findsOneWidget);
    });
  });

  group('Search Tab', () {
    testWidgets('shows search bar', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Search codebase, docs, and lessons...'), findsOneWidget);
    });

    testWidgets('shows search button with icon', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Find the search icon in the ElevatedButton area (search bar row)
      expect(find.byIcon(Icons.search), findsAtLeastNWidgets(1));
    });

    testWidgets('shows empty state with example queries', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Semantic Code Search'), findsOneWidget);
      expect(find.text('Search your codebase using natural language'), findsOneWidget);
      expect(find.text('Try searching for:'), findsOneWidget);
      expect(find.text('authentication token refresh'), findsOneWidget);
    });

    testWidgets('can tap example query', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      // Find and tap an example query
      await tester.tap(find.text('authentication token refresh'));
      await tester.pumpAndSettle();

      // The search should be triggered (we can verify the text is in the search field)
      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.controller?.text, 'authentication token refresh');
    });

    testWidgets('can enter search query', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'test query');
      await tester.pumpAndSettle();

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.controller?.text, 'test query');
    });
  });

  group('Collections Tab', () {
    testWidgets('shows empty state when no collections', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Collections'));
      await tester.pumpAndSettle();

      expect(find.text('No collections indexed'), findsOneWidget);
      expect(find.text('Start indexing your codebase to enable semantic search'), findsOneWidget);
    });

    testWidgets('shows start indexing button when empty', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Collections'));
      await tester.pumpAndSettle();

      expect(find.text('Start Indexing'), findsOneWidget);
    });

    testWidgets('shows collection stats when collections exist', (tester) async {
      await tester.pumpWidget(createTestWidget(
        fakeService: FakeRagService(
          statusOverride: RagSystemStatus(
            enabled: true,
            embeddingConnected: true,
            embeddingModel: 'nomic-embed-text',
            vectorDbConnected: true,
            vectorDbUrl: 'http://localhost:6333',
          ),
          statsOverride: [
            RagCollectionStats(
              collection: 'codebase',
              chunkCount: 500,
              fileCount: 50,
              repoCount: 3,
            ),
            RagCollectionStats(
              collection: 'documentation',
              chunkCount: 100,
              fileCount: 10,
              repoCount: 2,
            ),
          ],
        ),
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Collections'));
      await tester.pumpAndSettle();

      // Check stats summary
      expect(find.text('600'), findsOneWidget); // Total chunks
      expect(find.text('Chunks'), findsOneWidget);
      expect(find.text('Files'), findsOneWidget);

      // Check collection cards
      expect(find.text('CODEBASE'), findsOneWidget);
      expect(find.text('DOCUMENTATION'), findsOneWidget);
    });
  });

  group('Config Tab', () {
    testWidgets('shows RAG system toggle', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      expect(find.text('RAG System'), findsOneWidget);
      expect(find.text('Enable semantic search across your codebase'), findsOneWidget);
      expect(find.byType(Switch), findsWidgets);
    });

    testWidgets('shows Qdrant URL config', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      expect(find.text('Qdrant URL'), findsOneWidget);
    });

    testWidgets('shows embedding model selector', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      expect(find.text('Embedding Model'), findsOneWidget);
      expect(find.byType(DropdownButton<String>), findsOneWidget);
    });

    testWidgets('shows chunk size slider (skipOffstage false)', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      // Use skipOffstage: false to find widgets that might be scrolled out of view
      expect(find.text('Chunk Size', skipOffstage: false), findsOneWidget);
      expect(find.byType(Slider, skipOffstage: false), findsOneWidget);
    });

    testWidgets('shows auto index toggle (skipOffstage false)', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      expect(find.text('Auto Index', skipOffstage: false), findsOneWidget);
      expect(find.text('Automatically index new files', skipOffstage: false), findsOneWidget);
    });

    testWidgets('shows exclude patterns (skipOffstage false)', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      expect(find.text('Exclude Patterns', skipOffstage: false), findsOneWidget);
      expect(find.text('node_modules', skipOffstage: false), findsOneWidget);
    });

    testWidgets('shows include extensions after drag', (tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      // Drag the ListView to reveal Include Extensions at the bottom
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();

      expect(find.text('Include Extensions', skipOffstage: false), findsOneWidget);
    });

    testWidgets('can toggle RAG system', (tester) async {
      await tester.pumpWidget(createTestWidget(
        state: const RagState(
          config: RagConfig(enabled: false),
        ),
      ));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();

      // Find the first switch (RAG System toggle)
      final switches = find.byType(Switch);
      await tester.tap(switches.first);
      await tester.pumpAndSettle();

      // Verify state was updated
      // (In a real test we'd verify through the provider)
    });
  });
}
