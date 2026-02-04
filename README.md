# Kanban-FS

**Smart Multi-Repo Agent Orchestration System**

> *From problem definition to verified solution — with AI agents you can actually talk to.*

---

## [EN] English

### What is Kanban-FS?

Kanban-FS is an **AI agent orchestration platform** that transforms how you work with coding assistants. Instead of one-shot prompts, you describe a problem once, and the system:

1. **Refines specifications** through iterative AI loops
2. **Decomposes** problems into issues and executable tasks
3. **Orchestrates** AI agents across multiple repositories
4. **Verifies** that the collective work actually solves the original problem

**The key differentiator:** You can **interact with agents in real-time** through an embedded terminal. Watch what they do, course-correct on the fly, and pair-program when tasks are delicate.

### Why This Matters

Current AI coding tools have a fundamental limitation: **you can't see what they're doing until it's done**. By then, they may have gone in the wrong direction for hundreds of lines of code.

Kanban-FS solves this with:

| Problem | Kanban-FS Solution |
|---------|-------------------|
| No visibility into agent work | **Real-time terminal** — watch and intervene |
| Agents lose context on complex tasks | **Spec Refinement Phase** — thorough planning before execution |
| No guarantee the fix actually works | **Problem Compliance Verification** — validates aggregate solution |
| Memory loss between sessions | **Lessons Learned** — persistent knowledge base per project |
| Single-repo focus | **Multi-repo native** — coordinate across microservices |

### Real-Time Pair Programming

```
┌─────────────────────────────────────────────────────────────────┐
│  TASK T003: Implement GoogleAuthProvider                        │
│  ─────────────────────────────────────────────────────────────  │
│  Status: In Progress    Agent: Coder    Repo: auth-service      │
│                                                                 │
│  ┌─ Terminal ─────────────────────────────────────────────────┐ │
│  │ $ claude --task T003                                       │ │
│  │ ✓ Reading architecture-oauth2.md                           │ │
│  │ ✓ Analyzing existing AuthService                           │ │
│  │ ⟳ Implementing GoogleAuthProvider...                       │ │
│  │                                                             │ │
│  │ > Wait, use the OAuth2 library from shared-lib instead     │ │  ← YOU TYPE THIS
│  │                                                             │ │
│  │ ✓ Understood. Switching to shared-lib/oauth2 module...     │ │  ← AGENT RESPONDS
│  │ ⟳ Refactoring to use OAuth2Client from shared-lib...       │ │
│  └─────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

**This is the power of real-time intervention.** You don't wait for the agent to finish and then fix mistakes — you guide it as it works.

### The Three-View Architecture

```
┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
│  PROBLEM VIEW   │ ──▶ │   ISSUES VIEW   │ ──▶ │  KANBAN BOARD   │
│   (Strategic)   │     │   (Tactical)    │     │  (Operational)  │
│                 │     │                 │     │                 │
│ "Implement      │     │ ├─ I001: Setup  │     │ [Backlog]       │
│  OAuth2 auth"   │     │ │   providers   │     │ [In Progress]   │
│                 │     │ ├─ I002: Modify │     │ [AI Review]     │
│                 │     │ │   AuthService │     │ [Validation]    │
│                 │     │ └─ I003: Update │     │ [Human Review]  │
│                 │     │     login UI    │     │ [Done]          │
└─────────────────┘     └─────────────────┘     └─────────────────┘
```

### Example Workflow

**Scenario:** You need to migrate authentication from JWT to OAuth2 across three microservices.

```
Step 1: Define the Problem
─────────────────────────
You write: "Migrate authentication from custom JWT to OAuth2 with
Google and GitHub providers. Must maintain backward compatibility
during transition. Affects: auth-service, api-gateway, user-service."

Step 2: AI Validates Your Description
──────────────────────────────────────
AI asks: "Should existing sessions be invalidated? What's the
rollback strategy if OAuth providers fail?"

You answer. AI confirms: "100% complete. Ready for Spec Refinement."

Step 3: Spec Refinement (Automatic)
───────────────────────────────────
Round 1/3: AI generates architecture document
Round 2/3: AI creates issues with acceptance criteria
Round 3/3: AI produces detailed task specs

Output:
├── architecture-oauth-migration.md
├── I001: Setup OAuth providers (3 tasks)
├── I002: Modify AuthService (4 tasks)
├── I003: Update API Gateway (2 tasks)
└── I004: Migration scripts (3 tasks)

Step 4: You Review and Approve
──────────────────────────────
Specs look good. You click "Start Execution."

Step 5: Agents Execute Tasks
────────────────────────────
Tasks flow through the Kanban board:
Backlog → In Progress → AI Review → Validation → Human Review → Done

For T007 (critical migration script), you open the terminal:
"This modifies user data. Let me watch."

You see the agent's approach, type corrections:
> "Add a dry-run mode before actual migration"
Agent adapts immediately.

Step 6: Problem Compliance Verification
───────────────────────────────────────
All 12 tasks complete. But did they actually solve the problem?

AI Reviewer analyzes:
- Original problem statement
- All completed tasks
- Test results
- Acceptance criteria

Verdict: "✓ All OAuth providers functional. ✓ Backward compatibility
verified. ✓ Rollback tested. Problem SOLVED."
```

### Configurable Column Actions

Each Kanban column can have custom actions:

```
┌── AI Review Column ──────────────────────────────────────┐
│                                                          │
│  Actions:                                                │
│  ┌────────────────────────────────────────────────────┐  │
│  │ 🤖 AI Action: "Code Review"         Agent: Reviewer│  │
│  ├────────────────────────────────────────────────────┤  │
│  │ 🤖 AI Action: "Run and fix tests"   Agent: Tester  │  │
│  ├────────────────────────────────────────────────────┤  │
│  │ 🧪 Test Action: npm run test                       │  │
│  ├────────────────────────────────────────────────────┤  │
│  │ 🔒 Security Scan: npm audit                        │  │
│  └────────────────────────────────────────────────────┘  │
│                                                          │
│  [+ Add Action]                                          │
└──────────────────────────────────────────────────────────┘
```

Actions can be: AI prompts, test commands, shell scripts, approval gates, webhooks.

### Self-Healing: Automatic Failure Handling

Kanban-FS doesn't stop at failures — it handles them automatically at two levels:

#### Level 1: Test Failure on Individual Task

When tests fail during task execution, the system:

```
TASK T003: Implement GoogleAuthProvider
───────────────────────────────────────

Execution completed, but tests failed:

  FAILED: test/auth/google_provider_test.dart
  ├─ Expected: valid OAuth token
  ├─ Actual: null
  └─ Line 45: token = await provider.authenticate()

AUTOMATIC ACTION:
┌─────────────────────────────────────────────────────────────┐
│  Task T003 REOPENED                                         │
│                                                             │
│  Context added:                                             │
│  ├─ Test output: "Expected valid OAuth token, got null"     │
│  ├─ Failed file: test/auth/google_provider_test.dart:45     │
│  ├─ Stack trace: [attached]                                 │
│  └─ Previous attempts: 1                                    │
│                                                             │
│  → Coder agent automatically reassigned                     │
│  → New attempt with error context                           │
└─────────────────────────────────────────────────────────────┘

Agent reads failure context and applies fix:
"Token is null because client initialization is missing.
 Adding await client.initialize() before authenticate()."

Tests re-run: ✓ PASSED
Task T003: ✓ COMPLETED
```

#### Level 2: Problem Compliance Verification Failure

When all tasks are completed but aggregate verification fails:

```
PROBLEM: "Reduce API latency by 50%"
────────────────────────────────────

All tasks completed:
✓ T001: Install Redis
✓ T002: Create CacheService
✓ T003: Integrate with endpoints
✓ T004: Write performance tests

COMPLIANCE CHECK: ❌ FAILED
├─ Target: 50% reduction
├─ Result: 23% reduction
└─ Gap: -27%

AUTOMATIC ACTION:
┌─────────────────────────────────────────────────────────────┐
│  NEW TASK T005 GENERATED                                    │
│                                                             │
│  Title: "Fix compliance: optimize cache strategy"           │
│                                                             │
│  Context:                                                   │
│  ├─ Original problem: reduce latency 50%                    │
│  ├─ Current result: 23%                                     │
│  ├─ Gap to close: 27%                                       │
│  ├─ Previous tasks: T001-T004 (completed)                   │
│  └─ AI analysis: "Low cache hit rate (34%). Suggestion:     │
│       implement cache warming and increase TTL"             │
│                                                             │
│  → Task added to Backlog                                    │
│  → Dependencies: none (T001-T004 already done)              │
│  → Priority: High                                           │
└─────────────────────────────────────────────────────────────┘

After T005 completed:
├─ Re-run compliance check
├─ New result: 58% reduction
└─ VERDICT: ✅ PROBLEM SOLVED
```

**The system is self-correcting:** no manual intervention needed for common failures. Humans only step in when the system can't resolve after N attempts (configurable).

### Tech Stack

| Component | Technology | Purpose |
|-----------|------------|---------|
| **Frontend** | Flutter (Desktop) | Cross-platform UI |
| **State** | Riverpod + Freezed | Reactive state management |
| **Backend** | Node.js + TypeScript | MCP server + HTTP API |
| **Vector DB** | Qdrant | RAG semantic search |
| **AI** | Claude Code + MCP | Agent execution |
| **Terminal** | PTY + WebSocket | Real-time interaction |

### Current Status

**Early Development** — Core architecture is functional, key features are being refined.

- [x] Flutter app with Kanban board
- [x] MCP server with kanban tools
- [x] RAG indexing and search
- [x] Multi-repo support
- [] Lessons learned persistence
- [ ] Interactive terminal (in progress)
- [ ] Spec Refinement Phase UI
- [ ] Problem Compliance Verification

---

## [IT] Italiano

### Cos'è Kanban-FS?

Kanban-FS è una **piattaforma di orchestrazione per agenti AI** che trasforma il modo in cui lavori con gli assistenti di coding. Invece di prompt one-shot, descrivi un problema una volta, e il sistema:

1. **Raffina le specifiche** attraverso loop iterativi con l'AI
2. **Scompone** i problemi in issue e task eseguibili
3. **Orchestra** agenti AI su più repository
4. **Verifica** che il lavoro collettivo risolva effettivamente il problema originale

**Il differenziatore chiave:** Puoi **interagire con gli agenti in tempo reale** attraverso un terminale embedded. Osserva cosa fanno, correggi il tiro al volo, e fai pair-programming quando i task sono delicati.

### Perché è Importante

Gli strumenti di coding AI attuali hanno un limite fondamentale: **non puoi vedere cosa stanno facendo finché non hanno finito**. A quel punto, potrebbero aver preso la direzione sbagliata per centinaia di righe di codice.

Kanban-FS risolve questo con:

| Problema | Soluzione Kanban-FS |
|----------|---------------------|
| Nessuna visibilità sul lavoro dell'agente | **Terminale real-time** — osserva e intervieni |
| Gli agenti perdono contesto su task complessi | **Spec Refinement Phase** — pianificazione accurata prima dell'esecuzione |
| Nessuna garanzia che il fix funzioni | **Problem Compliance Verification** — valida la soluzione aggregata |
| Perdita di memoria tra sessioni | **Lessons Learned** — knowledge base persistente per progetto |
| Focus su singolo repo | **Multi-repo nativo** — coordina tra microservizi |

### Pair Programming in Tempo Reale

```
┌─────────────────────────────────────────────────────────────────┐
│  TASK T003: Implementare GoogleAuthProvider                     │
│  ─────────────────────────────────────────────────────────────  │
│  Stato: In Progress    Agente: Coder    Repo: auth-service      │
│                                                                 │
│  ┌─ Terminale ────────────────────────────────────────────────┐ │
│  │ $ claude --task T003                                       │ │
│  │ ✓ Lettura architecture-oauth2.md                           │ │
│  │ ✓ Analisi AuthService esistente                            │ │
│  │ ⟳ Implementazione GoogleAuthProvider...                    │ │
│  │                                                             │ │
│  │ > Aspetta, usa la libreria OAuth2 da shared-lib            │ │  ← TU SCRIVI QUESTO
│  │                                                             │ │
│  │ ✓ Capito. Passo al modulo shared-lib/oauth2...             │ │  ← L'AGENTE RISPONDE
│  │ ⟳ Refactoring per usare OAuth2Client da shared-lib...      │ │
│  └─────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────┘
```

**Questo è il potere dell'intervento in tempo reale.** Non aspetti che l'agente finisca per poi correggere gli errori — lo guidi mentre lavora.

### Esempio: Task Critico con Supervisione

Immagina di avere un task che modifica dati utente in produzione. Non vuoi lanciarlo "fire and forget":

```
Scenario: T012 - Script di migrazione dati utente
─────────────────────────────────────────────────

L'agente sta per eseguire una migrazione che tocca 50,000 record utente.
Decidi di supervisionare.

TU:    "Prima di migrare, mostrami quanti record verranno modificati"
AGENT: "Query in esecuzione... 47,832 record matchano i criteri."
TU:    "Ok, parti con un batch di 100 per test"
AGENT: "Migrazione batch test: 100/100 completati. 0 errori."
TU:    "Verifica che i 100 utenti possano ancora fare login"
AGENT: "Test login eseguito: 100/100 successo."
TU:    "Perfetto, procedi con il resto in batch da 1000"
AGENT: "Avvio migrazione completa in batch da 1000..."

─ 10 minuti dopo ─

AGENT: "Migrazione completata: 47,832/47,832. 0 errori. 0 rollback necessari."
```

**Senza questa capacità**, avresti dovuto o fidarti ciecamente o scrivere tu stesso tutti i safety check.

### L'Architettura a Tre Viste

```
┌─────────────────┐      ┌─────────────────┐     ┌─────────────────┐
│   PROBLEM VIEW  │ ──▶ │   ISSUES VIEW   │ ──▶ │  KANBAN BOARD   │
│   (Strategico)  │      │    (Tattico)    │     │  (Operativo)    │
│                 │      │                 │     │                 │
│ "Implementare   │      │ ├─ I001: Setup  │     │ [Backlog]       │
│  auth OAuth2"   │      │ │   providers   │     │ [In Progress]   │
│                 │      │ ├─ I002: Modif. │     │ [AI Review]     │
│                 │      │ │   AuthService │     │ [Validation]    │
│                 │      │ └─ I003: Update │     │ [Human Review]  │
│                 │      │     login UI    │     │ [Done]          │
└─────────────────┘      └─────────────────┘     └─────────────────┘
```

### La Spec Refinement Phase

Prima di eseguire qualsiasi codice, Kanban-FS attraversa una fase di raffinamento:

```
PROBLEMA (dall'utente)
    │
    ▼
┌───────────────────────────────────────┐
│        VALIDATION LOOP                │
│  AI verifica: "Ho tutte le info?"     │
│  NO → Pone domande → Utente risponde  │
│  SI → Procedi                         │
└───────────────────────────────────────┘
    │
    ▼
┌───────────────────────────────────────┐
│        SPEC REFINEMENT                │
│  Round 1: Genera architettura         │
│  Round 2: Genera issue + criteri      │
│  Round 3: Genera task specs           │
│  (Max round configurabile: 3-5)       │
└───────────────────────────────────────┘
    │
    ▼
┌───────────────────────────────────────┐
│        USER REVIEW                    │
│  Utente verifica specs generate       │
│  Approva o richiede modifiche         │
└───────────────────────────────────────┘
    │
    ▼
ESECUZIONE (Kanban Board)
```

### Problem Compliance Verification

Quando tutti i task di un problema sono completati, non basta dire "fatto". Kanban-FS verifica che il lavoro aggregato risolva effettivamente il problema originale:

```
PROBLEMA: "Implementare caching Redis per ridurre latenza API del 50%"

TASK COMPLETATI:
✓ T001: Installare Redis
✓ T002: Creare CacheService
✓ T003: Integrare con endpoints
✓ T004: Scrivere test performance

COMPLIANCE CHECK:
├─ Originale richiede: riduzione latenza 50%
├─ Test mostrano: riduzione 67%
├─ Tutti i criteri di accettazione: ✓
└─ VERDICT: ✅ PROBLEMA RISOLTO

Se invece:
├─ Test mostrano: riduzione 23%
└─ VERDICT: ❌ NON CONFORME
    → Task T005 generato: "Ottimizzare strategia cache"
```

### Self-Healing: Gestione Automatica dei Fallimenti

Kanban-FS non si ferma ai fallimenti — li gestisce automaticamente a due livelli:

#### Livello 1: Fallimento Test su Singolo Task

Quando i test falliscono durante l'esecuzione di un task, il sistema:

```
TASK T003: Implementare GoogleAuthProvider
─────────────────────────────────────────

Esecuzione completata, ma test falliti:

  FAILED: test/auth/google_provider_test.dart
  ├─ Expected: valid OAuth token
  ├─ Actual: null
  └─ Line 45: token = await provider.authenticate()

AZIONE AUTOMATICA:
┌─────────────────────────────────────────────────────────────┐
│  Task T003 RIAPERTO                                         │
│                                                             │
│  Contesto aggiunto:                                         │
│  ├─ Output test: "Expected valid OAuth token, got null"     │
│  ├─ File fallito: test/auth/google_provider_test.dart:45    │
│  ├─ Stack trace: [allegato]                                 │
│  └─ Tentativi precedenti: 1                                 │
│                                                             │
│  → Agente Coder riassegnato automaticamente                 │
│  → Nuovo tentativo con contesto di errore                   │
└─────────────────────────────────────────────────────────────┘

L'agente legge il contesto di fallimento e applica il fix:
"Il token è null perché manca l'inizializzazione del client.
 Aggiungo await client.initialize() prima di authenticate()."

Test ri-eseguiti: ✓ PASSED
Task T003: ✓ COMPLETATO
```

#### Livello 2: Fallimento Problem Compliance Verification

Quando tutti i task sono completati ma la verifica aggregata fallisce:

```
PROBLEMA: "Ridurre latenza API del 50%"
───────────────────────────────────────

Tutti i task completati:
✓ T001: Installare Redis
✓ T002: Creare CacheService
✓ T003: Integrare con endpoints
✓ T004: Scrivere test performance

COMPLIANCE CHECK: ❌ FALLITO
├─ Obiettivo: riduzione 50%
├─ Risultato: riduzione 23%
└─ Gap: -27%

AZIONE AUTOMATICA:
┌─────────────────────────────────────────────────────────────┐
│  NUOVO TASK T005 GENERATO                                   │
│                                                             │
│  Titolo: "Correggere conformità: ottimizzare cache strategy"│
│                                                             │
│  Contesto:                                                  │
│  ├─ Problema originale: ridurre latenza 50%                 │
│  ├─ Risultato attuale: 23%                                  │
│  ├─ Gap da colmare: 27%                                     │
│  ├─ Task precedenti: T001-T004 (completati)                 │
│  └─ Analisi AI: "Cache hit rate basso (34%). Suggerimento:  │
│       implementare cache warming e aumentare TTL"           │
│                                                             │
│  → Task aggiunto al Backlog                                 │
│  → Dipendenze: nessuna (T001-T004 già completati)           │
│  → Priorità: Alta                                           │
└─────────────────────────────────────────────────────────────┘

Dopo T005 completato:
├─ Re-run compliance check
├─ Nuovo risultato: riduzione 58%
└─ VERDICT: ✅ PROBLEMA RISOLTO
```

**Il sistema è auto-correttivo:** non richiede intervento manuale per gestire fallimenti comuni. L'umano interviene solo quando il sistema non riesce a risolvere dopo N tentativi (configurabile).

### Stack Tecnologico

| Componente | Tecnologia | Scopo |
|------------|------------|-------|
| **Frontend** | Flutter (Desktop) | UI cross-platform |
| **State** | Riverpod + Freezed | State management reattivo |
| **Backend** | Node.js + TypeScript | MCP server + HTTP API |
| **Vector DB** | Qdrant | Ricerca semantica RAG |
| **AI** | Claude Code + MCP | Esecuzione agenti |
| **Terminale** | PTY + WebSocket | Interazione real-time |

### Stato Attuale

**Sviluppo Iniziale** — L'architettura core è funzionale, le feature chiave sono in fase di rifinitura.

- [x] App Flutter con Kanban board
- [x] MCP server con kanban tools
- [x] Indicizzazione RAG e ricerca
- [x] Supporto multi-repo
- [ ] Persistenza lessons learned
- [ ] Terminale interattivo (in corso)
- [ ] UI Spec Refinement Phase
- [ ] Problem Compliance Verification

---

## Quick Start

### Prerequisites

- Docker Desktop
- Node.js 22+
- Flutter 3.x (for app development)

### Start Services

```bash
# Terminal 1: Qdrant
docker run -p 6333:6333 qdrant/qdrant

# Terminal 2: MCP Server
cd kanban-ai-mcp
npm install && npm run start:http

# Terminal 3: Flutter App
cd kanban-ai-app
flutter pub get && flutter run -d windows
```

### Configure Claude Code

Add to `~/.claude/settings.json`:

```json
{
  "mcpServers": {
    "kanban-fs": {
      "command": "node",
      "args": ["/path/to/kanban-ai-mcp/dist/index.js"],
      "env": {
        "KANBAN_DIR": "/path/to/project/.kanban-ai"
      }
    }
  }
}
```

---

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────────┐
│                           FLUTTER DESKTOP APP                            │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌───────────────┐  │
│  │  Problem    │  │   Issues    │  │   Kanban    │  │   Terminal    │  │
│  │    View     │→ │    View     │→ │    Board    │  │   (Claude)    │  │
│  │ (Strategic) │  │ (Tactical)  │  │(Operational)│  │  Interactive  │  │
│  └─────────────┘  └─────────────┘  └─────────────┘  └───────────────┘  │
│                          │                │                 │           │
│                          ▼                ▼                 ▼           │
│                   ┌─────────────────────────────────────────────┐       │
│                   │           Riverpod Providers                │       │
│                   └───────────────────┬─────────────────────────┘       │
└───────────────────────────────────────┼─────────────────────────────────┘
                                        │
                         ┌──────────────┼──────────────┐
                         ▼              ▼              ▼
                 ┌─────────────┐ ┌───────────┐ ┌─────────────┐
                 │ JSON Files  │ │ HTTP API  │ │  WebSocket  │
                 │ (.kanban-ai)│ │ (RAG)     │ │ (Terminal)  │
                 └──────┬──────┘ └─────┬─────┘ └──────┬──────┘
                        │              │              │
                        ▼              ▼              ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                           MCP SERVER (Node.js)                           │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────┐  ┌───────────────┐  │
│  │   Kanban    │  │     RAG     │  │  Terminal   │  │   Scheduler   │  │
│  │   Tools     │  │   Service   │  │   Service   │  │   Service     │  │
│  └──────┬──────┘  └──────┬──────┘  └──────┬──────┘  └───────────────┘  │
│         │                │                │                             │
│         │                ▼                │                             │
│         │         ┌─────────────┐         │                             │
│         │         │   Qdrant    │         │                             │
│         │         │ Vector DB   │         │                             │
│         │         └─────────────┘         │                             │
└─────────┼─────────────────────────────────┼─────────────────────────────┘
          │                                 │
          ▼                                 ▼
  ┌─────────────────┐              ┌─────────────────┐
  │   Claude Code   │◄────MCP────► │   Claude Code   │
  │   (Headless)    │              │   (Terminal)    │
  └─────────────────┘              └─────────────────┘
```

---

## Contributing

This project is in early development. Contributions, ideas, and feedback are welcome.

## License

Apache 2.0
