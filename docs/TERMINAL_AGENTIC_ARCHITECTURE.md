# Terminal Agentic Architecture - Kanban-FS

Data: 2026-01-20

## Il Problema Attuale

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  Flutter App                                                                 │
│      │                                                                       │
│      ▼                                                                       │
│  Process.run('claude', ['--print', '--mcp-config', '...', prompt])          │
│      │                                                                       │
│      ▼                                                                       │
│  Claude riceve il prompt MA:                                                │
│      - --print mode = NON-INTERATTIVO                                       │
│      - Claude VUOLE chiamare MCP tools                                      │
│      - Ma non può perché --print aspetta UNA risposta e basta              │
│      - Il ciclo tool_call → tool_result → continue NON funziona            │
│      - Claude rimane BLOCCATO in attesa                                     │
│                                                                              │
│  TIMEOUT dopo 10 minuti ❌                                                  │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Perché `--print` non funziona con MCP:

```
Modalità INTERATTIVA (normale):
┌──────────────────────────────────────────────────────────────────┐
│  User: "Analizza il problema"                                     │
│       ↓                                                           │
│  Claude: "Uso kanban_get_problem..." [TOOL_CALL]                 │
│       ↓                                                           │
│  MCP Server restituisce dati                                     │
│       ↓                                                           │
│  Claude: "Creo issue..." [TOOL_CALL]                             │
│       ↓                                                           │
│  MCP Server crea issue                                           │
│       ↓                                                           │
│  Claude: "Fatto! Ho creato 3 issue"                              │
└──────────────────────────────────────────────────────────────────┘

Modalità --print (NON-INTERATTIVA):
┌──────────────────────────────────────────────────────────────────┐
│  Process.run('claude --print "prompt"')                          │
│       ↓                                                           │
│  Claude: "Vorrei usare kanban_get_problem..." [TOOL_CALL]        │
│       ↓                                                           │
│  ??? Nessuno risponde al tool call                               │
│       ↓                                                           │
│  HANG/TIMEOUT ❌                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

## Soluzione: Terminal Embedded (stile Antigravity)

L'idea è creare un **terminale virtuale integrato** nell'app:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│  Kanban-FS App                                                              │
│ ┌─────────────────────────────────────────────────────────────────────────┐ │
│ │  Problem: P001 - Commenti hardcoded                                     │ │
│ │  [AI Analysis] [Execute] [Stop]                                         │ │
│ ├─────────────────────────────────────────────────────────────────────────┤ │
│ │  ╔═══════════════════════════════════════════════════════════════════╗  │ │
│ │  ║ Claude Terminal                                             [x]  ║  │ │
│ │  ╠═══════════════════════════════════════════════════════════════════╣  │ │
│ │  ║ > Analyzing problem P001...                                      ║  │ │
│ │  ║ > Reading src/services/comments.ts...                            ║  │ │
│ │  ║ > Found hardcoded comments at line 45-120                        ║  │ │
│ │  ║ > Creating issue I001 for nv-be...                               ║  │ │
│ │  ║ > Creating issue I002 for nv-app...                              ║  │ │
│ │  ║ ░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░  ║  │ │
│ │  ╠═══════════════════════════════════════════════════════════════════╣  │ │
│ │  ║ [Input: anche l'endpoint /reviews va modificato            ] [↵] ║  │ │
│ │  ╚═══════════════════════════════════════════════════════════════════╝  │ │
│ └─────────────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Architettura Proposta:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           FLUTTER APP                                        │
│  ┌─────────────────┐    ┌──────────────────┐    ┌───────────────────────┐  │
│  │  Terminal        │    │  Process Manager  │    │  PTY (pseudo-terminal)│  │
│  │  Widget          │◄──►│                   │◄──►│                       │  │
│  │  (xterm.dart)    │    │  - stdin/stdout   │    │  - dart:ffi + pty    │  │
│  └─────────────────┘    │  - user input     │    │  - o Process.start   │  │
│         ▲                └──────────────────┘    └───────────────────────┘  │
│         │                        │                          │               │
│         │                        ▼                          ▼               │
│         │               ┌──────────────────────────────────────────────┐   │
│         │               │           Claude Process                      │   │
│         │               │  claude --dangerously-skip-permissions        │   │
│         │               │         (interactive mode, NO --print)        │   │
│         └───────────────│◄─────── stdout streaming ────────────────────│   │
│                         │         stdin ◄── user input                  │   │
│                         └──────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Docker Sandbox + YOLO Mode

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         HOST (Windows/macOS/Linux)                          │
│                                                                              │
│  ┌────────────────────────────────────────────────────────────────────────┐ │
│  │                    DOCKER CONTAINER (sandbox)                          │ │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │ │
│  │  │  claude --dangerously-skip-permissions                           │  │ │
│  │  │                                                                   │  │ │
│  │  │  ✅ Può eseguire QUALSIASI comando senza chiedere               │  │ │
│  │  │  ✅ Può modificare file liberamente                              │  │ │
│  │  │  ✅ Può installare pacchetti                                     │  │ │
│  │  │  ✅ È SICURO perché isolato nel container                        │  │ │
│  │  └──────────────────────────────────────────────────────────────────┘  │ │
│  │                                                                         │ │
│  │  Volume mounts:                                                         │ │
│  │  - /workspace ← progetto (read-write o read-only)                      │ │
│  │  - /home/claude/.kanban-ai ← kanban data                               │ │
│  │                                                                         │ │
│  │  Network: isolated (opzionale: no internet per max sicurezza)          │ │
│  └────────────────────────────────────────────────────────────────────────┘ │
│                                                                              │
│  Flutter App ◄──────────── docker exec -it container claude ... ──────────► │
└─────────────────────────────────────────────────────────────────────────────┘
```

### Opzioni utente:

| Modalità | Sandbox | YOLO | Sicurezza | Velocità |
|----------|---------|------|-----------|----------|
| **Safe** | ✅ Docker | ❌ | Massima | Lenta (chiede permessi) |
| **YOLO Sandbox** | ✅ Docker | ✅ | Alta (isolato) | Veloce |
| **YOLO Native** | ❌ | ✅ | ⚠️ Rischiosa | Velocissima |
| **Default** | ❌ | ❌ | Media | Media |

---

## Implementazione Proposta

### Componenti necessari:

1. **Terminal Widget** (xterm_flutter o flutter_pty)
2. **Process Manager** con stdin/stdout streaming
3. **Docker integration** (opzionale, tramite docker CLI)
4. **Settings screen** per scegliere modalità (Safe/YOLO/Sandbox)

### Pacchetti Flutter consigliati:

```yaml
dependencies:
  xterm: ^4.0.0           # Terminal emulator widget
  flutter_pty: ^0.4.0     # PTY support for desktop
  docker_client: ^0.1.0   # Docker API client (opzionale)
```

### Tempo stimato:
- ~2-3 ore per il terminale base
- +1-2 ore per Docker integration

---

## Vantaggi dell'approccio Terminal Embedded

1. **Interattività**: L'utente può intervenire durante l'esecuzione
2. **Trasparenza**: Si vede esattamente cosa fa Claude
3. **Controllo**: Si può fermare/modificare l'esecuzione
4. **Debug**: Facile capire cosa va storto
5. **MCP funzionante**: Claude può usare tool calls normalmente

## Rischi e Mitigazioni

| Rischio | Mitigazione |
|---------|-------------|
| Claude esegue comandi pericolosi | Docker sandbox |
| Modifica file di sistema | Volume mount limitato |
| Accesso a credenziali | No mount di ~/.ssh, ~/.aws |
| Loop infinito | Timeout + kill button |
| Costi API elevati | Budget limit in settings |
