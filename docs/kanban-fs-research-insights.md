# Kanban-FS — Insights from External Research

## Sources Analyzed

| Project | Stars | Core Concept |
|---|---|---|
| **BMAD Method** | 33.7k | 4-phase agile lifecycle with 21+ specialized agents, scale-adaptive planning |
| **Ralph** | 9.2k | Autonomous AI agent loop with fresh context per iteration, PRD-driven |
| **GSD (Get Shit Done)** | 11k | Lightweight spec-driven dev with goal-backward verification, subagent system |

---

## Key Insights per Project

### BMAD Method — What Kanban-FS Can Learn

1. **Agent-as-Code Paradigm**: BMAD definisce ogni agente come un file Markdown con expertise, responsabilità, vincoli e output attesi. Kanban-FS dovrebbe adottare questo approccio — i system prompt degli agenti dovrebbero essere file `.md` versionabili e portabili.

2. **Scale-Adaptive Planning**: BMAD adatta automaticamente la profondità di pianificazione in base alla complessità del progetto. Un fix di un bug non ha bisogno della stessa pianificazione di un sistema enterprise. Kanban-FS dovrebbe implementare un "complexity detector" nella Spec Refinement Phase che adatta automaticamente il numero di round e la profondità dell'analisi.

3. **4-Phase Lifecycle Mapping**: BMAD usa Analysis → Planning → Solutioning → Implementation. Questo mappa bene con il flusso di Kanban-FS:
   - Analysis = Problem Description Validation
   - Planning = Spec Refinement (Issues + Task Specs)
   - Solutioning = Architecture generation
   - Implementation = Kanban Execution

4. **Governance & Compliance Ledger**: BMAD enfatizza la tracciabilità completa. Ogni decisione architetturale, requirement e modifica è versionata. Kanban-FS dovrebbe mantenere un log immutabile di tutte le decisioni prese durante Spec Refinement → utile per Problem Compliance Verification.

5. **Party Mode**: BMAD permette di portare più agenti in una sessione per discussione collaborativa. Kanban-FS potrebbe implementare una "multi-agent session" dove Architect + Planner + Reviewer discutono insieme durante la Spec Refinement.

### Ralph — What Kanban-FS Can Learn

1. **Fresh Context per Iteration**: Ralph spawna una nuova istanza AI con contesto pulito per ogni iterazione. Questo valida la scelta "New Session" di Kanban-FS come default — evita bias accumulato. La "memoria" tra sessioni passa attraverso file (AGENTS.md), non attraverso il contesto della conversazione.

2. **AGENTS.md — Accumulated Learnings**: Dopo ogni iterazione, Ralph aggiorna file AGENTS.md con le lezioni apprese. Kanban-FS dovrebbe implementare un meccanismo simile — ogni agente che completa un task aggiorna un file di "lessons learned" che viene letto dalle sessioni successive. Questo è più potente del semplice RAG.

3. **PRD → JSON Task Decomposition**: Ralph converte PRD markdown in `prd.json` strutturato per l'esecuzione. Kanban-FS fa già qualcosa di simile (Problem → Issues → Task Specs → Tasks JSON), ma potrebbe beneficiare di un formato standardizzato per i task specs che sia leggibile sia dall'AI che dall'UI.

4. **Context Window Management**: Ralph enfatizza che ogni task deve essere abbastanza piccolo da completarsi in una singola context window. Se un task è troppo grande, l'AI produce codice scadente. Kanban-FS dovrebbe avere un "task size validator" nella Spec Refinement che avvisa se un task sembra troppo complesso per una singola sessione.

5. **Auto-Handoff su Context Overflow**: Quando il contesto si riempie, Ralph gestisce automaticamente il passaggio di consegne a una nuova sessione. Kanban-FS dovrebbe implementare un meccanismo simile per i task lunghi — se l'agente è vicino al limite del contesto, salva lo stato e continua in una nuova sessione.

### GSD (Get Shit Done) — What Kanban-FS Can Learn

1. **Goal-Backward Verification**: GSD usa un approccio "goal-backward" — verifica se gli obiettivi della fase sono effettivamente raggiunti, non solo se i task sono completati. Questo è esattamente il concetto di Problem Compliance Verification di Kanban-FS, ma GSD lo implementa anche a livello di singola fase/milestone.

2. **Subagent Architecture**: GSD ha agenti specializzati (researcher, debugger, executor, verifier, codebase-mapper) che vengono spawnati dinamicamente. Kanban-FS potrebbe beneficiare di agenti come:
   - **Codebase Mapper**: Analizza il codebase prima dell'esecuzione per dare contesto
   - **Debugger**: Specializzato in debug quando i test falliscono
   - **Researcher**: Cerca soluzioni e best practices prima dell'implementazione

3. **Context Compliance Verification**: GSD verifica che i piani non contraddicano le decisioni dell'utente. Kanban-FS dovrebbe fare lo stesso — durante l'esecuzione, verificare che ogni task rispetti le decisioni prese durante la Spec Refinement (architettura, scelte tecniche, etc.).

4. **Branching Strategy Integration**: GSD supporta strategie di branching Git configurabili (none, per-phase, per-milestone). Kanban-FS potrebbe integrare questo — ogni task o problema potrebbe automaticamente creare branch Git appropriati e gestire merge alla completion.

5. **Quick Mode per Task Semplici**: GSD ha una modalità "quick" per task piccoli che skippa agenti opzionali. Kanban-FS dovrebbe avere un'opzione simile — per bug fix o task semplici, saltare la Spec Refinement completa e andare direttamente all'esecuzione con meno round.

---

## Suggested Improvements for Kanban-FS

### Priorità Alta (Core Experience)

| # | Improvement | Source | Impact |
|---|---|---|---|
| 1 | **Agent-as-Code**: Agenti definiti come file `.md` versionabili, non solo prompt in DB | BMAD | Portabilità, riusabilità, versionamento |
| 2 | **Lessons Learned per Agente**: File che accumula learnings tra sessioni, letto automaticamente | Ralph | Miglioramento continuo automatico |
| 3 | **Task Size Validator**: Warning se un task è troppo grande per una singola context window | Ralph | Previene fallimenti per overflow |
| 4 | **Scale-Adaptive Planning**: Adatta profondità analisi in base a complessità | BMAD | Efficienza, meno overhead per task semplici |
| 5 | **Goal-Backward Verification**: Verifica obiettivi raggiunti, non solo task completati | GSD | Qualità output superiore |

### Priorità Media (Enhanced Workflow)

| # | Improvement | Source | Impact |
|---|---|---|---|
| 6 | **Quick Mode**: Skip Spec Refinement per task semplici (bug fix, small features) | GSD | Velocità per task banali |
| 7 | **Context Compliance Check**: Verifica che esecuzione rispetti decisioni Spec Refinement | GSD | Coerenza architetturale |
| 8 | **Auto-Handoff**: Salva stato e continua in nuova sessione se context overflow | Ralph | Robustezza task lunghi |
| 9 | **Git Branch Strategy**: Auto-creazione branch per task/problema, merge automatico | GSD | Integrazione VCS |
| 10 | **Decision Ledger**: Log immutabile delle decisioni per tracciabilità e audit | BMAD | Governance |

### Priorità Bassa (Future Enhancements)

| # | Improvement | Source | Impact |
|---|---|---|---|
| 11 | **Multi-Agent Discussion**: Sessione collaborativa multi-agente per Spec Refinement | BMAD | Qualità specs |
| 12 | **Researcher Agent**: Ricerca best practices e soluzioni prima dell'implementazione | GSD | Decisioni informate |
| 13 | **Codebase Mapper Agent**: Analisi automatica del codebase per contesto | GSD | Contesto migliore per agenti |
| 14 | **Debugger Agent**: Specializzato in debug quando test falliscono | GSD | Fix più rapidi |
| 15 | **Agent Marketplace**: Community di agenti condivisi e riutilizzabili | BMAD | Ecosistema |

---

## Key Differentiator di Kanban-FS

Rispetto ai tre progetti analizzati, Kanban-FS ha alcuni vantaggi unici:

1. **Visual Management**: BMAD, Ralph e GSD sono tutti CLI-based. Kanban-FS offre un'interfaccia visuale completa (Kanban board, modali, terminale integrato) — molto più accessibile.

2. **Multi-Repo Native**: Nessuno dei tre gestisce nativamente più repository. Kanban-FS lo fa come feature core.

3. **Real-Time Pair Programming**: Il terminale integrato con comunicazione bidirezionale è unico — gli altri hanno esecuzione "fire and forget".

4. **Problem Compliance Verification**: Solo GSD ha qualcosa di simile (goal-backward verification), ma Kanban-FS lo implementa a livello di problema aggregato — verificando che TUTTI i task insieme risolvano il problema originale.

5. **Configurabile Action-Level**: Il sistema di colonne con actions configurabili (AI, Test, Command, etc.) è più flessibile di qualsiasi dei tre tool analizzati.
