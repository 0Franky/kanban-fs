# Obiettivo: Flutter App con Terminale Interattivo per Claude Code

## Contesto del Problema

Devi creare un'app Flutter desktop che integri un terminale interattivo per eseguire Claude Code CLI in modalità **agentica** (non one-shot). L'utente deve poter:
1. Vedere Claude CLI avviarsi nel terminale embedded
2. Digitare comandi/prompt mentre Claude lavora
3. Vedere le risposte in tempo reale (streaming)
4. Interagire con Claude come in un terminale normale

### Problemi Noti da Investigare PRIMA di Scrivere Codice

**CRITICO**: Prima di scrivere qualsiasi codice, devi investigare e documentare:

1. **Claude Code CLI + Windows ConPTY**
   - GitHub Issues: #7171, #14599, #9929 su anthropics/claude-code
   - Claude CLI ha bug noti con ConPTY su Windows (freeze, crash, rendering issues)
   - Exit code 3221226505 (STATUS_STACK_BUFFER_OVERRUN)

2. **flutter_pty su Windows**
   - Crash in debug mode (funziona solo in release)
   - Problemi con app Electron/Node.js

3. **Alternative PTY**
   - `pty` package (pub.dev/packages/pty)
   - `dart_pty` package
   - `dart:io Process.start` (no PTY, solo pipes - Claude richiede TTY)

4. **Docker Sandbox**
   - Comando: `docker sandbox run claude`
   - Documentazione: https://docs.docker.com/ai/sandboxes/claude-code/
   - Claude funziona meglio su Linux in container

**Output investigazione**: Crea un documento `INVESTIGATION.md` con:
- Problemi trovati
- Soluzioni proposte
- Approcci da testare
- Rischi e limitazioni

---

## Requisiti Tecnici

### Piattaforme Target
- Windows 10/11
- macOS
- Linux

### Due Modalità Obbligatorie (entrambe devono funzionare)

#### 1. Docker Sandbox Mode
```bash
docker sandbox run claude
docker sandbox run -w /workspace claude
docker sandbox run claude -c  # continue session
```
- Docker Desktop sempre disponibile
- Claude NON autenticato in Docker (vedere schermata login = successo)

#### 2. Native Mode
- Windows: ConPTY via flutter_pty (con workaround per bug noti)
- macOS/Linux: PTY nativo
- Claude autenticato localmente (~/.claude/)

### Stack Tecnologico Consigliato
- Flutter 3.x desktop
- `xterm` package per rendering terminale
- `flutter_pty` per PTY (o `pty` package come alternativa)
- Test: `flutter_test`, `integration_test`

### ⚠️ Windows: Solo Release Mode
Su Windows, `flutter_pty` crasha in debug mode. Usare SEMPRE:
```bash
flutter run --release -d windows
```

---

## Criteri di Successo (TUTTI obbligatori)

Un test passa SOLO se:

| Criterio | Verifica |
|----------|----------|
| ✅ Claude si avvia | Exit code != crash codes (3221226505, -1, etc.) |
| ✅ Welcome message visibile | Output contiene testo Claude welcome/prompt |
| ✅ Input visibile | Caratteri digitati appaiono nel terminale |
| ✅ Claude risponde | Output dopo invio comando |
| ✅ Colori/formattazione | ANSI escape codes renderizzati correttamente |

### Timeout e Retry
- Timeout avvio: **15 secondi**
- Retry su fallimento: **3 tentativi**
- Delay tra retry: 2 secondi

---

## Struttura Test Richiesta

### 1. Widget Tests (con mock PTY)
```dart
// test/widgets/terminal_widget_test.dart
- testWidgets('Terminal renders correctly')
- testWidgets('Terminal shows output from PTY')
- testWidgets('Terminal sends input to PTY')
- testWidgets('Terminal handles ANSI colors')
```

### 2. Widget Tests (senza mock - PTY reale)
```dart
// test/widgets/terminal_real_pty_test.dart
- testWidgets('Real PTY starts cmd.exe/bash')
- testWidgets('Real PTY receives output')
- testWidgets('Real PTY sends input')
```

### 3. Integration Tests
```dart
// integration_test/terminal_integration_test.dart
- testWidgets('App launches terminal screen')
- testWidgets('Terminal starts process successfully')
- testWidgets('Terminal is interactive')
```

### 4. E2E Tests - Claude Specifici
```dart
// integration_test/claude_e2e_test.dart

group('Docker Sandbox Mode', () {
  testWidgets('Claude starts via docker sandbox', (tester) async {
    // 1. Avvia app
    // 2. Seleziona Docker mode
    // 3. Verifica Claude si avvia (o schermata login)
    // 4. Verifica output visibile
    // 5. Timeout 15s, 3 retry
  });

  testWidgets('Claude shows welcome or login screen', ...);
  testWidgets('User can type in terminal', ...);
});

group('Native Mode', () {
  testWidgets('Claude starts natively', ...);
  testWidgets('Claude responds to input', ...);
  testWidgets('Colors render correctly', ...);
});

group('Cross-platform', () {
  testWidgets('Works on current platform', ...);
});
```

### 5. Test Utilities
```dart
// test/helpers/claude_test_helpers.dart

class ClaudeTestHelper {
  static Future<bool> waitForClaudeStart(Terminal terminal, {
    Duration timeout = const Duration(seconds: 15),
    int maxRetries = 3,
  });

  static Future<bool> verifyWelcomeMessage(Terminal terminal);
  static Future<bool> verifyInputEcho(Terminal terminal, String input);
  static Future<bool> verifyClaudeResponse(Terminal terminal);
  static bool hasAnsiColors(String output);
}
```

---

## Anti-Pattern da Evitare

**NON FARE:**
- ❌ Test che passano sempre (mock che ritorna sempre successo)
- ❌ Test che verificano solo che "non ci sono eccezioni"
- ❌ Test che non aspettano effettivamente l'output
- ❌ Assumere che funzioni senza verificare visivamente
- ❌ Ignorare i problemi noti di ConPTY/Claude

**FARE:**
- ✅ Test che falliscono se Claude non mostra output
- ✅ Test con timeout realistici
- ✅ Test che verificano contenuto specifico nell'output
- ✅ Test separati per Docker e Native
- ✅ Log dettagliati per debug fallimenti

---

## Output Attesi

### File Structure
```
flutter_claude_terminal/
├── lib/
│   ├── main.dart
│   ├── screens/
│   │   └── terminal_screen.dart
│   ├── widgets/
│   │   └── terminal_widget.dart
│   ├── services/
│   │   ├── pty_service.dart
│   │   └── claude_launcher_service.dart
│   └── models/
│       └── terminal_config.dart
├── test/
│   ├── widgets/
│   │   ├── terminal_widget_test.dart
│   │   └── terminal_real_pty_test.dart
│   └── helpers/
│       ├── claude_test_helpers.dart
│       └── mock_pty.dart
├── integration_test/
│   ├── terminal_integration_test.dart
│   └── claude_e2e_test.dart
├── INVESTIGATION.md
└── README.md
```

### Comandi per Eseguire Test
```bash
# Widget tests
flutter test

# Integration tests (richiede device/emulator)
flutter test integration_test/

# Solo test Claude E2E
flutter test integration_test/claude_e2e_test.dart
```

---

## Processo di Sviluppo

### Fase 1: Investigazione (NON SALTARE)
1. Leggi le GitHub issues menzionate
2. Testa manualmente `docker sandbox run claude` da terminale Windows
3. Testa manualmente `claude` da terminale Windows
4. Documenta in INVESTIGATION.md

### Fase 2: Prototipo Minimale
1. Crea app Flutter con solo terminale
2. Testa con `cmd.exe` / `bash` (deve funzionare)
3. Aggiungi test per cmd/bash

### Fase 3: Integrazione Claude - Docker
1. Implementa Docker Sandbox mode
2. Scrivi test E2E per Docker
3. Verifica che tutti i test passino

### Fase 4: Integrazione Claude - Native
1. Implementa Native mode con workaround per bug noti
2. Scrivi test E2E per Native
3. Verifica che tutti i test passino

### Fase 5: Validazione Finale
1. Esegui TUTTI i test
2. Testa manualmente l'app
3. Verifica che i criteri di successo siano soddisfatti
4. Solo dopo: dichiara "pronto"

---

## Regole Fondamentali

1. **MAI dichiarare "funziona" senza aver eseguito i test E2E**
2. **MAI ignorare un test che fallisce** - fixalo o documentalo come known issue
3. **SEMPRE testare su Windows** (piattaforma più problematica)
4. **SEMPRE usare release mode** su Windows (`flutter run --release`)
5. **SEMPRE loggare** output PTY per debug

---

## Checklist Finale Prima di Dichiarare "Pronto"

- [ ] INVESTIGATION.md completato
- [ ] Tutti i widget test passano
- [ ] Tutti i integration test passano
- [ ] E2E Docker mode passa su Windows
- [ ] E2E Native mode passa su Windows (o documented known issue)
- [ ] E2E passa su macOS (se disponibile)
- [ ] E2E passa su Linux (se disponibile)
- [ ] App testata manualmente e Claude visibile/interattivo
- [ ] Nessun crash all'avvio
- [ ] Input utente visibile nel terminale
- [ ] Output Claude visibile nel terminale

---

## Informazioni Aggiuntive

### Link Utili
- flutter_pty: https://pub.dev/packages/flutter_pty
- xterm: https://pub.dev/packages/xterm
- Docker Sandbox Claude: https://docs.docker.com/ai/sandboxes/claude-code/
- Claude Code Issues: https://github.com/anthropics/claude-code/issues

### Exit Codes Noti
| Code | Significato |
|------|-------------|
| 3221226505 | STATUS_STACK_BUFFER_OVERRUN (crash ConPTY) |
| -1 | Errore generico / crash |
| 0 | Successo |

### Variabili Ambiente Utili
```bash
TERM=xterm-256color
COLORTERM=truecolor
FORCE_COLOR=1
```
