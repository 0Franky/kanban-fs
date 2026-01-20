import 'dart:async';
import 'dart:io';
import 'package:watcher/watcher.dart';
import 'package:path/path.dart' as p;

/// Event types for file changes
enum FileChangeType {
  created,
  modified,
  deleted,
}

/// Represents a file change event
class FileChangeEvent {
  final String path;
  final FileChangeType type;
  final DateTime timestamp;

  FileChangeEvent({
    required this.path,
    required this.type,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Get the entity type based on path
  String get entityType {
    if (path.contains('problems')) return 'problem';
    if (path.contains('issues')) return 'issue';
    if (path.contains('tasks')) return 'task';
    if (path.contains('memory')) return 'lesson';
    if (path.contains('sessions')) return 'session';
    if (path.endsWith('config.json')) return 'config';
    return 'unknown';
  }

  /// Get the entity ID from the filename
  String? get entityId {
    final filename = p.basenameWithoutExtension(path);
    if (filename.startsWith('P') ||
        filename.startsWith('I') ||
        filename.startsWith('T') ||
        filename.startsWith('L') ||
        filename.startsWith('S')) {
      return filename;
    }
    return null;
  }
}

/// Service for watching .kanban-ai directory for changes
class FileWatcherService {
  final String kanbanDir;
  DirectoryWatcher? _watcher;
  StreamSubscription<WatchEvent>? _subscription;
  final _controller = StreamController<FileChangeEvent>.broadcast();

  FileWatcherService(this.kanbanDir);

  /// Stream of file change events
  Stream<FileChangeEvent> get onFileChange => _controller.stream;

  /// Start watching the kanban directory
  Future<void> startWatching() async {
    await stopWatching();

    final dir = Directory(kanbanDir);
    if (!await dir.exists()) {
      print('Kanban directory does not exist: $kanbanDir');
      return;
    }

    _watcher = DirectoryWatcher(kanbanDir);
    _subscription = _watcher!.events.listen((event) {
      // Only process .json files
      if (!event.path.endsWith('.json')) return;

      final changeType = switch (event.type) {
        ChangeType.ADD => FileChangeType.created,
        ChangeType.MODIFY => FileChangeType.modified,
        ChangeType.REMOVE => FileChangeType.deleted,
        _ => FileChangeType.modified, // Default for any other type
      };

      _controller.add(FileChangeEvent(
        path: event.path,
        type: changeType,
      ));
    }, onError: (error) {
      print('File watcher error: $error');
    });

    print('Started watching: $kanbanDir');
  }

  /// Stop watching
  Future<void> stopWatching() async {
    await _subscription?.cancel();
    _subscription = null;
    _watcher = null;
  }

  /// Dispose resources
  void dispose() {
    stopWatching();
    _controller.close();
  }
}
