# Terminal Requirements & Package Analysis

Data: 2026-01-20

---

## 1. Funzionalità Richieste per il Terminal Widget

### 1.1 Core Terminal Features
| Feature | Descrizione | Priorità |
|---------|-------------|----------|
| VT100/xterm emulation | Emulazione terminale completa | MUST |
| ANSI escape codes | Colori, stili, cursore, clear screen | MUST |
| xterm-256color | Supporto 256 colori | SHOULD |
| True color (24-bit) | 16 milioni di colori | NICE |
| Scrollback buffer | History scrollabile | MUST |
| Text selection | Selezione testo con mouse | MUST |
| Copy/Paste | Clipboard integration | MUST |
| Dynamic resize | Ridimensionamento finestra | MUST |
| Font configurabile | Monospace, dimensione | SHOULD |
| Temi | Dark/Light/Custom | SHOULD |
| Unicode support | Emoji, CJK characters | MUST |
| Wide characters | Caratteri doppia larghezza | SHOULD |
| 60fps rendering | Performance fluida | SHOULD |

### 1.2 Process Management (PTY)
| Feature | Descrizione | Priorità |
|---------|-------------|----------|
| PTY spawn | Creare processi con pseudo-terminal | MUST |
| stdin streaming | Invio input al processo | MUST |
| stdout streaming | Ricezione output real-time | MUST |
| stderr handling | Gestione errori separata o merged | MUST |
| Signal support | SIGINT (Ctrl+C), SIGTERM, SIGKILL | MUST |
| Environment vars | Injection variabili ambiente | MUST |
| Working directory | Directory di lavoro configurabile | MUST |
| Exit code | Gestione codice di uscita | MUST |
| Process kill | Terminazione forzata | MUST |
| Resize notification | SIGWINCH per resize | SHOULD |

### 1.3 Interattività Utente
| Feature | Descrizione | Priorità |
|---------|-------------|----------|
| Real-time input | Digitazione immediata | MUST |
| Keyboard shortcuts | Ctrl+C, Ctrl+D, Ctrl+Z, Ctrl+L | MUST |
| Auto-scroll | Scroll automatico su nuovo output | MUST |
| Scroll lock | Blocco scroll durante lettura | SHOULD |
| Search buffer | Ricerca nel history | NICE |
| Hyperlinks | URLs/paths cliccabili | NICE |
| Tab completion | Autocompletamento (via shell) | NICE |
| Multi-cursor | Selezione multipla | NICE |

### 1.4 Claude-Specific Features
| Feature | Descrizione | Priorità |
|---------|-------------|----------|
| Output parsing | Riconoscimento markdown/code | SHOULD |
| Tool call highlight | Evidenziazione MCP tool calls | NICE |
| Progress indicator | Spinner/progress durante elaborazione | SHOULD |
| Stop button | Interruzione immediata (SIGINT) | MUST |
| Pause/Resume | Sospensione temporanea | NICE |
| Inject prompt | Aggiungere testo durante esecuzione | MUST |
| Session recording | Salvataggio sessione | SHOULD |
| Cost tracking | Stima costi API | NICE |

### 1.5 Docker Integration
| Feature | Descrizione | Priorità |
|---------|-------------|----------|
| docker run | Avviare container | MUST |
| docker exec | Eseguire comandi in container | MUST |
| Container lifecycle | Create, start, stop, remove | SHOULD |
| Volume mount | Configurazione volumi | MUST |
| Network isolation | Opzioni di rete | SHOULD |
| Image management | Pull, list, remove images | NICE |
| Container logs | Streaming logs | NICE |
| Health check | Stato container | NICE |

### 1.6 Platform-Specific
| Feature | Windows | macOS | Linux |
|---------|---------|-------|-------|
| PTY support | ConPTY | native PTY | native PTY |
| Shell default | cmd/powershell | zsh/bash | bash/zsh |
| Path separator | `\` | `/` | `/` |
| Signal handling | Limited | Full | Full |

---

## 2. Package Analysis

### 2.1 Terminal Emulator: **xterm.dart** ⭐ RECOMMENDED

| Attribute | Value |
|-----------|-------|
| **Package** | [xterm](https://pub.dev/packages/xterm) |
| **Version** | 4.0.0 |
| **Published** | February 27, 2024 |
| **Publisher** | terminal.studio (verified) |
| **License** | MIT |
| **Downloads** | 179k+ |
| **Likes** | 231 |

**Platform Support:**
- ✅ Android
- ✅ iOS
- ✅ Linux
- ✅ macOS
- ✅ Windows
- ✅ Web

**Key Features:**
- ✅ Works out of the box
- ✅ 60fps rendering
- ✅ Wide characters (CJK, emoji)
- ✅ Highly customizable
- ✅ Frontend-independent core
- ✅ Mobile IME support

**Dependencies:**
```yaml
dependencies:
  xterm: ^4.0.0
```

**GitHub:** [TerminalStudio/xterm.dart](https://github.com/TerminalStudio/xterm.dart)

---

### 2.2 PTY Support: **flutter_pty** ⭐ RECOMMENDED

| Attribute | Value |
|-----------|-------|
| **Package** | [flutter_pty](https://pub.dev/packages/flutter_pty) |
| **Version** | 0.4.2 |
| **Published** | ~12 months ago |
| **Last Update** | January 6, 2025 |
| **Publisher** | TerminalStudio |
| **License** | MIT |

**Platform Support:**
- ✅ Linux
- ✅ macOS
- ✅ Windows (ConPTY)
- ✅ Android
- ✅ iOS

**API:**
```dart
import 'package:flutter_pty/flutter_pty.dart';

final pty = Pty.start(
  'bash',
  arguments: ['-l'],
  environment: {'TERM': 'xterm-256color'},
  workingDirectory: '/path/to/project',
);

// Output streaming
pty.output.listen((data) {
  terminal.write(String.fromCharCodes(data));
});

// Input
pty.write(Utf8Encoder().convert('ls -la\n'));

// Resize
pty.resize(80, 24);

// Kill
pty.kill();
```

**Known Issues:**
- ⚠️ PTY may not work in debug mode on Windows
- ⚠️ Some special characters may not render on macOS (fontFamilyFallback)

**Dependencies:**
```yaml
dependencies:
  flutter_pty: ^0.4.2
```

**GitHub:** [TerminalStudio/flutter_pty](https://github.com/TerminalStudio/flutter_pty)

---

### 2.3 Docker API: **dart_docker** (Limited)

| Attribute | Value |
|-----------|-------|
| **Package** | [dart_docker](https://pub.dev/packages/dart_docker) |
| **Version** | 0.0.1 |
| **Published** | March 12, 2024 |
| **Publisher** | Invertase (verified) |
| **License** | Apache-2.0 |

**Platform Support:**
- ✅ Android
- ✅ iOS
- ✅ Linux
- ✅ macOS
- ✅ Windows

**Supported Operations:**
- ✅ Image management
- ✅ Container operations
- ✅ Network handling
- ✅ Volume management
- ✅ Config management
- ❌ Streaming APIs (attach, logs) - NOT functional

**API:**
```dart
import 'package:dart_docker/dart_docker.dart' as docker;

final api = docker.DockerSocketClient();
final images = await api.image.imageList();
final containers = await api.container.containerList();
```

**Limitation:** Connects via `/var/run/docker.sock` - requires socket access

**Alternative Approach:** Use CLI via flutter_pty
```dart
// More reliable: use docker CLI directly
pty.write('docker run -it --rm alpine sh\n'.codeUnits);
```

---

### 2.4 Alternative Considered: **pty** (Deprecated)

| Attribute | Value |
|-----------|-------|
| **Package** | [pty](https://pub.dev/packages/pty) |
| **Status** | Last prerelease 4 years ago |
| **Recommendation** | ❌ Use flutter_pty instead |

---

## 3. Recommended Stack

```yaml
# pubspec.yaml
dependencies:
  flutter:
    sdk: flutter

  # Terminal emulator widget
  xterm: ^4.0.0

  # PTY (pseudo-terminal) for process management
  flutter_pty: ^0.4.2

  # Optional: Docker API (limited, prefer CLI approach)
  # dart_docker: ^0.0.1

dev_dependencies:
  flutter_test:
    sdk: flutter
```

---

## 4. Integration Example

```dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:xterm/xterm.dart';
import 'package:flutter_pty/flutter_pty.dart';

class ClaudeTerminal extends StatefulWidget {
  final String workingDirectory;
  final bool yoloMode;
  final bool useDocker;

  const ClaudeTerminal({
    required this.workingDirectory,
    this.yoloMode = false,
    this.useDocker = false,
  });

  @override
  State<ClaudeTerminal> createState() => _ClaudeTerminalState();
}

class _ClaudeTerminalState extends State<ClaudeTerminal> {
  late Terminal terminal;
  Pty? pty;

  @override
  void initState() {
    super.initState();
    terminal = Terminal(maxLines: 10000);
    _startProcess();
  }

  void _startProcess() {
    final command = widget.useDocker
        ? 'docker'
        : 'claude';

    final args = widget.useDocker
        ? ['run', '-it', '--rm', '-v', '${widget.workingDirectory}:/workspace',
           '-w', '/workspace', 'anthropic/claude-code',
           if (widget.yoloMode) '--dangerously-skip-permissions']
        : [if (widget.yoloMode) '--dangerously-skip-permissions'];

    pty = Pty.start(
      command,
      arguments: args,
      environment: {
        'TERM': 'xterm-256color',
        'COLORTERM': 'truecolor',
      },
      workingDirectory: widget.workingDirectory,
    );

    // Stream output to terminal
    pty!.output.listen((data) {
      terminal.write(String.fromCharCodes(data));
    });

    // Handle terminal input
    terminal.onOutput = (data) {
      pty!.write(utf8.encode(data));
    };

    // Handle resize
    terminal.onResize = (width, height, _, _) {
      pty!.resize(width, height);
    };
  }

  void sendCommand(String command) {
    pty?.write(utf8.encode('$command\n'));
  }

  void interrupt() {
    // Send Ctrl+C (SIGINT)
    pty?.write([0x03]);
  }

  void kill() {
    pty?.kill();
  }

  @override
  void dispose() {
    pty?.kill();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Toolbar
        Row(
          children: [
            IconButton(
              icon: Icon(Icons.stop),
              onPressed: interrupt,
              tooltip: 'Interrupt (Ctrl+C)',
            ),
            IconButton(
              icon: Icon(Icons.close),
              onPressed: kill,
              tooltip: 'Kill process',
            ),
          ],
        ),
        // Terminal
        Expanded(
          child: TerminalView(
            terminal,
            autofocus: true,
            backgroundOpacity: 0.9,
          ),
        ),
        // Input field for additional commands
        TextField(
          decoration: InputDecoration(
            hintText: 'Send additional input...',
            suffixIcon: IconButton(
              icon: Icon(Icons.send),
              onPressed: () {/* send input */},
            ),
          ),
          onSubmitted: sendCommand,
        ),
      ],
    );
  }
}
```

---

## 5. Feature Coverage Matrix

| Requirement | xterm | flutter_pty | dart_docker | CLI |
|-------------|-------|-------------|-------------|-----|
| Terminal emulation | ✅ | - | - | - |
| ANSI colors | ✅ | - | - | - |
| 60fps render | ✅ | - | - | - |
| PTY spawn | - | ✅ | - | - |
| stdin/stdout | - | ✅ | - | - |
| Signals | - | ✅ | - | - |
| Docker containers | - | ✅ (via CLI) | ⚠️ Limited | ✅ |
| Docker attach | - | ✅ (via CLI) | ❌ | ✅ |
| Cross-platform | ✅ | ✅ | ✅ | ✅ |

---

## 6. Conclusioni

### Stack Consigliato:
1. **xterm** (v4.0.0) - Terminal widget maturo e performante
2. **flutter_pty** (v0.4.2) - PTY support cross-platform
3. **Docker via CLI** - Più affidabile di dart_docker per streaming

### Note:
- I package sono mantenuti dallo stesso team (TerminalStudio)
- Ottima integrazione tra xterm e flutter_pty
- Per Docker, usare CLI è più stabile delle API Dart
- Considerare Windows debug mode limitation per flutter_pty

---

## Sources

- [xterm | pub.dev](https://pub.dev/packages/xterm)
- [flutter_pty | pub.dev](https://pub.dev/packages/flutter_pty)
- [dart_docker | pub.dev](https://pub.dev/packages/dart_docker)
- [TerminalStudio GitHub](https://github.com/TerminalStudio)
- [xterm.dart GitHub](https://github.com/TerminalStudio/xterm.dart)
- [flutter_pty GitHub](https://github.com/TerminalStudio/flutter_pty)
