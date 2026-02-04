# CLAUDE.md

This file provides guidance when working with code in this repository.

## Project Overview

**Kanban-FS** (Fast & Simple) is a smart multi-repo agent orchestration system with a Flutter desktop app and MCP server backend.

## Build & Development Commands

### MCP Server (kanban-ai-mcp)

```bash
cd kanban-ai-mcp
npm install
npm run build          # Compile TypeScript
npm start              # Run MCP server (stdio mode)
npm run dev            # Development with hot reload
npm run start:http     # Start HTTP server for RAG (port 3333)
npm run dev:http       # HTTP server with hot reload
npm test               # Run Vitest tests
npm run lint           # ESLint
```

### Flutter App (kanban-ai-app)

```bash
cd kanban-ai-app
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs  # Generate Freezed/JSON code
flutter run -d windows    # Run on Windows
flutter run -d macos      # Run on macOS
flutter run -d linux      # Run on Linux
flutter test              # Run all tests (335 tests)
flutter test test/models/ # Run specific folder
flutter test test/e2e/full_workflow_e2e_test.dart  # Single test file
```

### Required External Services

```bash
docker start qdrant       # Vector DB for RAG (port 6333)
```

## Architecture

### Triple View Architecture
```
Problem View → Issues View → Kanban View
(Strategic)    (Tactical)    (Operational)
```

### Data Flow
```
Flutter App ←→ JSON Files (.kanban-ai/) ←→ MCP Server ←→ Claude Code
                     ↓
              RAG HTTP Server (3333) ←→ Qdrant (6333)
```

### Flutter App Structure (Riverpod + Freezed)
- **models/**: Freezed data classes with JSON serialization (Problem, Issue, Task, Session, Template, RAG)
- **providers/**: Riverpod state management (storage_provider.dart, app_state_provider.dart)
- **services/**: Business logic (JsonStorageService, RagService, SessionExportService)
- **screens/**: UI screens organized by feature (problem/, issues/, kanban/, analytics/, settings/)
- **widgets/**: Reusable components (StatusBadge, DependencyGraph)

### MCP Server Structure
- **index.ts**: MCP server entry point (stdio transport)
- **http-server.ts**: HTTP API for Flutter app (RAG endpoints)
- **tools/**: MCP tool implementations (kanban-tools.ts, rag-tools.ts)
- **services/**: RAG services (embedding, indexing, qdrant, scheduler)
- **storage/**: JSON file operations

## MCP Tools

| Tool | Description |
|------|-------------|
| `kanban_get_next_task` | Get next pending task by dependency order |
| `kanban_get_task` | Get task with full context |
| `kanban_update_task_status` | Update status (running/completed/failed) |
| `kanban_list_problems` | List all problems |
| `kanban_get_problem` | Get problem details |
| `kanban_create_issue` | Create new issue |
| `kanban_create_task` | Create new task |
| `kanban_search_code` | Semantic code search via RAG |
| `kanban_index_repository` | Index repo files for RAG |
| `kanban_get_context_for_task` | Get relevant context for task |

## Data Storage (.kanban-ai/)

```
.kanban-ai/
├── config.json       # Project configuration
├── problems/         # Problem JSON files (P001.json, ...)
├── issues/           # Issue JSON files (I001.json, ...)
├── tasks/            # Task JSON files (T001.json, ...)
├── memory/           # Lessons learned
└── sessions/         # Session recordings
```

## Test Structure

```
test/
├── models/           # JSON serialization tests
├── services/         # Service unit tests
├── providers/        # State management tests
├── widgets/          # Widget component tests
├── screens/          # Screen widget tests
└── e2e/              # End-to-end workflow tests
```

## ⚠️ REQUISITO CRITICO: Terminale Interattivo

**L'app Flutter DEVE avere un terminale INTERATTIVO per Claude CLI.**

L'utente deve poter:
1. Vedere un terminale embedded nell'app Flutter
2. Digitare comandi/prompt direttamente nel terminale
3. Interagire con Claude in modalità AGENTICA (non one-shot)
4. Vedere le risposte in tempo reale (streaming)

**NON PROPORRE:**
- Chiamate API one-shot (`claude -p "prompt"`)
- Soluzioni non interattive
- Workaround che non permettono input utente in tempo reale

**PROBLEMI NOTI su Windows:**
- `flutter_pty` crasha in DEBUG mode (funziona solo in RELEASE)
- Vedi: https://github.com/TerminalStudio/pty

**FILE RILEVANTI:**
- `lib/widgets/terminal_widget.dart` - Widget terminale principale
- `lib/screens/terminal_test_screen.dart` - Schermata di test PTY
- `lib/services/terminal_service.dart` - Servizio gestione terminale

## Directives

### No Self-References
- **MAI** menzionare "Claude Code", "claude.ai/code", o simili in commit, commenti, o codice
- **MAI** aggiungere "Co-Authored-By: Claude" o "Generated with Claude" nei commit
- I commit devono apparire come scritti da un developer umano

### Test Requirements
- Every feature must have unit tests AND e2e tests
- Tests must verify actual behavior, not just UI rendering
- Run `flutter test` and ensure all 335 tests pass before completing work
- Test edge cases: null config, missing files, first run scenarios

### Code Generation
After modifying Freezed models (*.dart in models/), always run:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### JSON Serialization
For nested Freezed objects, use full round-trip serialization in tests:
```dart
final jsonString = jsonEncode(object.toJson());
final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
final restored = MyClass.fromJson(jsonMap);
```

## License

Apache 2.0
