import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'theme/app_theme.dart';
import 'screens/main_screen.dart';
import 'providers/providers.dart';
import 'services/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const ProviderScope(
      child: KanbanFsApp(),
    ),
  );
}

class KanbanFsApp extends ConsumerStatefulWidget {
  const KanbanFsApp({super.key});

  @override
  ConsumerState<KanbanFsApp> createState() => _KanbanFsAppState();
}

class _KanbanFsAppState extends ConsumerState<KanbanFsApp> {
  FileWatcherService? _fileWatcher;
  bool _initialized = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      final kanbanDir = ref.read(kanbanDirProvider);

      // Initialize storage
      final storage = JsonStorageService(kanbanDir);
      await storage.initialize();

      // Start file watcher
      _fileWatcher = FileWatcherService(kanbanDir);
      await _fileWatcher!.startWatching();

      // Listen to file changes and invalidate providers
      _fileWatcher!.onFileChange.listen((event) {
        switch (event.entityType) {
          case 'problem':
            ref.invalidate(problemNotifierProvider);
            if (event.entityId != null) {
              ref.invalidate(problemProvider(event.entityId!));
            }
            break;
          case 'issue':
            ref.invalidate(issueNotifierProvider);
            if (event.entityId != null) {
              ref.invalidate(issueProvider(event.entityId!));
            }
            break;
          case 'task':
            ref.invalidate(taskNotifierProvider);
            if (event.entityId != null) {
              ref.invalidate(taskProvider(event.entityId!));
            }
            break;
          case 'lesson':
            ref.invalidate(lessonsProvider);
            break;
          case 'config':
            ref.invalidate(configProvider);
            break;
        }
      });

      if (mounted) {
        setState(() => _initialized = true);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    }
  }

  @override
  void dispose() {
    _fileWatcher?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kanban-FS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: _buildHome(),
    );
  }

  Widget _buildHome() {
    if (_error != null) {
      return _buildErrorScreen();
    }

    if (!_initialized) {
      return _buildLoadingScreen();
    }

    return const MainScreen();
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppTheme.primaryColor, AppTheme.secondaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.dashboard_rounded,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Kanban-FS',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Smart Multi-Repo Agent Orchestration',
              style: TextStyle(
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Scaffold(
      backgroundColor: AppTheme.bgPrimary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: AppTheme.errorColor,
            ),
            const SizedBox(height: 24),
            const Text(
              'Failed to initialize',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(
                color: AppTheme.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _error = null;
                  _initialized = false;
                });
                _initialize();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
