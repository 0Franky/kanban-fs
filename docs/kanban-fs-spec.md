# Kanban-FS — Architectural Specification

## Agile (Spec) AI Driven Development Platform

**Version:** 0.2.0-draft
**Last Updated:** 2026-02-04

---

## 1. Vision & Purpose

Kanban-FS è un sistema di orchestrazione per agenti AI che gestisce il ciclo completo dallo **specificare** un problema fino alla sua **esecuzione verificata**. Il flusso si divide in due macro-fasi:

1. **Spec Refinement Phase** — Loop iterativo AI-driven per raffinare specifiche (max X round configurabili)
2. **Execution Phase** — Kanban board operativa con agenti AI, verification e compliance check

L'obiettivo è garantire che il lavoro collettivo dei task risolva **effettivamente** il problema originale (Problem Compliance Verification).

---

## 2. Core Hierarchy

```
Problem
├── Architecture (docs generata dall'agente Architect, se applicabile)
├── Issue A (sotto-problema)
│   ├── Task Spec A1
│   │   └── Task A1 (esecuzione)
│   └── Task Spec A2
│       └── Task A2
└── Issue B
    └── Task Spec B1
        └── Task B1
```

### Entity Details

| Entity | Descrizione | Generato da |
|---|---|---|
| **Problem** | Problema di alto livello descritto dall'utente | Utente |
| **Architecture** | Documento architetturale (se applicabile) | Agente Architect |
| **Issue** | Sotto-problema derivato dal problema | Agente Planner/Orchestrator |
| **Task Spec** | Specifica dettagliata del task | Agente Planner |
| **Task** | Unità eseguibile nel Kanban | Derivato da Task Spec |

---

## 3. Spec Refinement Phase

### 3.1 Problem Description Validation Loop

Prima ancora di avviare la Spec Refinement, l'utente descrive il problema. Un bottone **"Valida Descrizione"** invia il tutto all'agente che valuta se le informazioni sono sufficienti al 100%.

```
Utente scrive problema
       ↓
  [Valida Descrizione]
       ↓
  AI valuta completezza
       ↓
  ┌─ 100% info? → Procedi a Spec Refinement
  └─ < 100%? → AI aggiunge domande alla descrizione
                    ↓
              Utente risponde
                    ↓
              [Ri-sottometti]
                    ↓
              (loop fino al 100%)
              
  Se l'utente non vuole rispondere più:
  → AI risponde autonomamente a tutte le domande
  → Utente verifica e approva
```

### 3.2 Spec Refinement Loop

```
Problema (validato)
    ↓
Spec Alto Livello
    ↓
Architettura (se applicabile: fix complessi, infrastruttura, nuove implementazioni)
    ↓
Issues (descrizione sotto-problemi)
    ↓
Task Specs (specifiche per ogni task)
    ↓
Validazione AI: Problema + Architettura + Issues + Task Specs → completo?
    ├── NO → Migliora e torna a Issues (round N+1)
    └── SI → Pronto per review utente
    
Max round configurabile: default 3 (range 3-5)
```

### 3.3 UI — Tutto nella Problem Modal

La modale del problema ha uno **step indicator** visuale:

```
✓ ─── ✓ ─── ● ─── ○ ─── ○
Create  Validate  Spec     Review   Execute
                Refinement  Specs
```

**Step 1 — Create:** Titolo, descrizione, repo coinvolte
**Step 2 — Validate:** Loop domande/risposte AI (Problem Description Validation)
**Step 3 — Spec Refinement:** Automatico, mostra "Round 2/5", spec + architettura + issues generate
**Step 4 — Review Specs:** Utente vede risultato finale, approva/modifica
**Step 5 — Execute:** Lista task con stato, link al Kanban, accesso terminale

Nella modale sono visibili:
- Issues generate (lista card cliccabili)
- Task specs per ogni issue (cliccabili per dettaglio)
- Docs generate dagli agenti (bottone con nome file → modale contenuto)

### 3.4 Task Detail View

Il dettaglio del task mostra:
- Integrazione del task con il problema originale e le altre issue associate
- Architettura e nome della docs generata
- Issue description
- Task specs
- Colonne assegnate al task (selezionabili/deselezionabili dall'utente)
- Comandi test (ereditati da repo config, modificabili per singolo task)
- Terminale collassabile per pair programming con l'agente

---

## 4. Kanban Board — Execution Phase

### 4.1 Column System

#### Default Column Layout (in ordine)

| # | Colonna | Tipo | Descrizione |
|---|---|---|---|
| 1 | **Backlog** | 🔒 Fissa | Task creati, non avviati |
| 2 | **In Progress** | 🔒 Fissa | Task in esecuzione dall'agente |
| 3 | **AI Review** | ⚙️ Default (rimuovibile) | Verifica AI del lavoro svolto |
| 4 | **Validation** | ⚙️ Default (rimuovibile) | Run automatico test/script |
| 5 | **Failed/Blocked** | 🚨 Speciale (nascosta se vuota) | Task fallito, richiede intervento umano |
| 6 | **Waiting** | 🔄 Speciale | Aggregazione task → card problema |
| 7 | **Problem Verification** | 🔄 Speciale | Compliance verification problema aggregato |
| 8 | **Human Review** | 🔒 Fissa | Approvazione umana |
| 9 | **Done** | 🔒 Fissa | Problema completamente verificato e chiuso |

#### Column Types

- **🔒 Fissa:** Non rimuovibile, sempre presente
- **⚙️ Default:** Presente di default, rimuovibile dall'utente
- **🚨 Speciale:** Nascosta automaticamente quando vuota, appare solo quando necessaria
- **🔄 Speciale:** Colonne di aggregazione/verifica problema
- **📌 Custom:** Create dall'utente, posizionabili via drag & drop

#### Colonne Custom

L'utente può creare colonne custom (es. "Pre-Deploy", "Staging", "Security Scan") e posizionarle dove vuole nella board tramite drag & drop. Ogni colonna custom ha le sue actions configurabili.

### 4.2 Column Actions System

Ogni colonna (eccetto Backlog, Done, Waiting, Failed/Blocked) ha **actions configurabili**.

#### Action Types

| Tipo | Descrizione | Configurazione |
|---|---|---|
| **AI Action** | Prompt eseguito da un agente AI | Prompt text + classe agente |
| **Test Action** | Esecuzione comandi test | Comando shell + env vars |
| **Command Action** | Comando shell generico | Comando shell |
| **Approval Action** | Richiede approvazione umana | Messaggio/criterio |
| **Script Execution** | Esecuzione script generico | Path script + args |

#### Action Configuration per Colonna

Le actions sono configurabili:
- **Dalla board:** Click su header colonna → panel configurazione
- **Dai settings progetto:** Sezione Kanban Columns → configurazione completa

Esempio di configurazione colonna "AI Review":

```
┌── AI Review Column ──────────────────────┐
│                                          │
│ Actions:                                 │
│ ┌─────────────────────────────────────┐  │
│ │ 🤖 AI Action                       │  │
│ │    Agent: Reviewer                  │  │
│ │    Prompt: "Task Compliance         │  │
│ │    Verification"                    │  │
│ ├─────────────────────────────────────┤  │
│ │ 🤖 AI Action                       │  │
│ │    Agent: Tester                    │  │
│ │    Prompt: "Run and fix tests"      │  │
│ ├─────────────────────────────────────┤  │
│ │ 🧪 Test Action                     │  │
│ │    cmd: npm run test                │  │
│ ├─────────────────────────────────────┤  │
│ │ 🧪 Test Action                     │  │
│ │    cmd: npm run pre-deploy-test     │  │
│ │    env: ENABLE_PAYMENT=true         │  │
│ └─────────────────────────────────────┘  │
│                                          │
│ [+ Add Action ▼]                         │
└──────────────────────────────────────────┘
```

Actions predefinite disponibili via drag & drop o dropdown:
- AI Action (vuota, da configurare)
- Test Action (comando da repo config)
- Command Action
- Approval Action
- Script Execution

#### Action Execution

- L'AI decide se eseguire actions in **parallelo** (se indipendenti) o **sequenziale**
- Ogni action mostra stato: ✓ completata | ⟳ in esecuzione | ○ pending | ✗ fallita
- Se un'action fallisce:
  1. Risultato del fallimento → AI che gestisce il task (stessa sessione o nuova, configurabile)
  2. AI tenta il fix
  3. Se richiede modifica infrastrutturale/decisione importante → **ferma e chiedi all'utente**
  4. Se irrisolvibile → task va in **Failed/Blocked**

### 4.3 Task Flow

#### Per-Task Column Assignment

Ogni task ha una lista di colonne che attraverserà. Questa lista è:
- **Selezionata inizialmente dall'AI** in base alla natura del task
- **Modificabile dall'utente** nella modale di dettaglio task (checkbox per ogni colonna)
- Task che non necessitano di certe colonne le saltano direttamente

#### Card Lifecycle

```
[Problema in Backlog]
  = 1 card aggregata con pallini vuoti (N task non avviati)

[Avvio esecuzione]
  = N card individuali, ognuna con colore/ID del problema

[Task completati individualmente]
  = Ogni task attraversa le sue colonne assegnate
  = Supera verification individuali

[Tutti i task del problema completati]
  = Card si aggregano in Waiting (progresso: "3/5 completati")
  = Quando 5/5 → card aggregata va in Problem Verification

[Problem Verification superata]
  = Card aggregata → Human Review → Done

[Problem Verification fallita]
  = Task specifici riaprono con report dell'agente reviewer
  = Tornano in Backlog
  = Avvio opportuno: parallelo per indipendenti, sequenziale per task con prerequisiti
```

### 4.4 Card Design

#### Task Card (nella board)

```
┌──────────────────────────────────────┐
│ 🟦 P001                        T003 │  ← colore problema + IDs
│ Creare OAuthConfig model             │  ← titolo task
│ ┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄ │
│ 📁 auth-service  📁 shared-lib      │  ← repo tags
│ ✓✓⟳○○                         2/5  │  ← progress actions
│ 🔴 High Priority                    │  ← priorità
└──────────────────────────────────────┘
```

#### Problem Card — Backlog (aggregata, pre-esecuzione)

```
┌──────────────────────────────────────┐
│ 🟦 P001                             │
│ Implementare OAuth2                  │
│ ┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄ │
│ ○○○○○                    0/5 tasks  │
│ 📁 auth-service  📁 shared-lib      │
└──────────────────────────────────────┘
```

#### Problem Card — Waiting (aggregata, in attesa)

```
┌──────────────────────────────────────┐
│ 🟦 P001                             │
│ Implementare OAuth2                  │
│ ┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄┄ │
│ ✓✓✓○○                   3/5 tasks  │
│ In attesa di T004, T005             │
└──────────────────────────────────────┘
```

### 4.5 Problem Verification Column

Ha un prompt **predefinito** (editabile) che verifica:
- Tutti i task + problema originale
- Compliance totale
- Completezza della soluzione

Non ha actions configurabili come le altre colonne. È un'unica AI verification con prompt dedicato.

### 4.6 Failed/Blocked Column

- **Nascosta** di default (non visibile se nessun task è in errore)
- **Appare automaticamente** quando un task fallisce
- Richiede **intervento umano**
- Notifica: **notifica OS**
- Posizione: tra Validation e Waiting (indice 5)

---

## 5. Agent System

### 5.1 Preconfigured Agent Classes

| Agente | Ruolo | Genera Docs? |
|---|---|---|
| **Architect** | Design architetturale, decisioni tecniche | ✅ |
| **Planner / Orchestrator** | Scomposizione problemi, pianificazione task, orchestrazione | ✅ |
| **Coder** | Implementazione codice | Configurabile |
| **Reviewer** | Code review, compliance verification | Configurabile |
| **Tester** | Scrittura/esecuzione test | Configurabile |

### 5.2 Agent Features

- **System prompt editabile** per ogni classe (da Settings → Agents)
- **Agenti custom** creabili dall'utente
- **Agenti runtime** generabili dall'orchestratore/planner a runtime
- **Spunta "Genera docs"** per ogni agente
- **Docs generate:** visibili nel dettaglio problema/task come bottone con nome file → modale contenuto
- **Assegnazione per colonna:** ogni colonna può avere un agente di default

### 5.3 Session Management

- **In Session:** L'agente verifica nella stessa sessione (rischio bias)
- **New Session:** Nuova istanza agente per la verifica (default, più obiettivo)
- Configurabile a livello di: **Progetto** (default) → **Task** (override)
- Default: **New Session**

### 5.4 Agent Execution Mode

Configurabile in Settings → Execution:
- **Locale:** Avvio del programma `claude` direttamente sul PC
- **Docker:** Sandboxato in un container (più sicuro)

---

## 6. Testing System

### 6.1 Configuration Hierarchy

```
Repo Settings (comandi test di default per repo)
    ↓ ereditato automaticamente
Task (copia dei comandi, modificabile per singolo task)
    ↓ eseguito in
Column Actions (Test Actions configurate nella colonna)
```

- I comandi test sono definiti nelle **settings della singola repo** (es. `npm run test`)
- Quando un task è associato a una repo, il comando test viene **copiato** nei dettagli del task
- L'utente può **modificare la copia** nel task senza influenzare la config repo
- L'AI reviewer può **suggerire** comandi aggiuntivi (es. aggiungere `ENABLE_PAYMENT=true`)
- Supporta qualsiasi runner: npm, pytest, cargo, flutter, etc. (campo testo libero)

---

## 7. Multi-Repository Support

- Configurazione repo: da **Settings → Repositories** (path locale, auto-index RAG)
- Task può operare su **più repo contemporaneamente** (parallelizzazione)
- Visualizzazione: **tag sulla card** con nome repo (es. `📁 auth-service`)
- Ogni repo ha i propri comandi test configurati

---

## 8. Terminal & Pair Programming

- Terminale integrato nella **modale dettaglio task** (collassato di default)
- Si espande on-demand per interazione diretta con l'agente
- **Comunicazione bidirezionale:** utente può fare domande, aggiungere info, dare istruzioni in tempo reale
- Più task in esecuzione = più terminali attivi simultaneamente
- Input utente può influenzare il flusso (es. "skip questo test")

---

## 9. Application Layout

### 9.1 Navigation

```
┌──────────────────────────────────────────────┐
│  [Logo]     │                                │
│  ─────────  │                                │
│  💡 Problems │                                │
│  🌳 Issues   │        CONTENT AREA            │
│  📋 Kanban   │     (cambia in base alla       │
│  📅 Roadmap  │      voce selezionata)         │
│  📊 Analytics│                                │
│  ⚙️ Settings │                                │
└──────────────────────────────────────────────┘
```

NavigationRail verticale a sinistra con icone + label.

### 9.2 Views

#### Problem View
- **Lista card problemi** (switchabile: griglia ↔ lista verticale)
- Ogni card mostra: titolo, stato (Draft/Spec Refinement/In Progress/Done), round corrente, N task/issues
- Bottone **"Nuovo Problema"** in alto
- Click su card → Problem Modal (step indicator)

#### Issues View
- **Default:** Raggruppate per problema (albero collassabile: Problem > Issues > Tasks)
- **Switch:** Vista flat (tutte le issues)
- Selettore per switchare tra le due viste

#### Kanban Board
- Mostra **tutti i task di tutti i problemi** contemporaneamente
- **Filtri** per: problema, issue, repo, priorità, stato
- Cards colorate per problema
- Drag & drop per spostamento manuale

#### Roadmap
- 🚧 Placeholder (futuro)

#### Analytics
- 🚧 Placeholder (futuro)

#### Settings
- Configurazione completa del progetto (vedi sezione 10)

---

## 10. Project Settings

### 10.1 Structure

```
1. General
   ├── Project Name
   ├── Version (read-only)
   ├── Default Agent (claude-code, github-copilot, cursor)
   └── Max Rounds Spec Refinement (default: 3, range: 1-10)

2. Kanban Columns
   ├── Gestione colonne (aggiungi/rimuovi/riordina drag & drop)
   ├── Per ogni colonna: configurazione Actions
   └── Per ogni colonna: agente di default

3. Repositories
   ├── Add/Edit/Delete repos
   ├── Path locale
   ├── Auto-index on add (RAG)
   └── Comandi test per repo (es. npm run test)

4. Agents
   ├── Classi agente preconfigurate (Architect, Planner/Orchestrator, Coder, Reviewer, Tester)
   ├── Agenti custom (creazione utente)
   ├── System prompt editabile per classe
   └── Spunta "Genera docs" per agente

5. Execution
   ├── Agent Execution Mode (Locale / Docker)
   ├── Session Management (default: New Session)
   ├── YOLO Mode (skip conferme permessi)
   ├── Docker Sandbox (image, network mode)
   ├── MCP Configuration (path .mcp.json)
   └── Execution Timeout (minuti)

6. Indexing
   ├── Scheduler Status (start/stop)
   ├── Trigger Now (forza indicizzazione)
   ├── Indexed Data Stats
   └── Last Results

7. Workflow
   └── TDD Settings
       ├── Enable TDD by default
       ├── Auto-generate test files
       ├── Run full test suite on completion
       └── Coverage threshold (slider 0-100%)

8. About
   └── Info versione app e crediti
```

---

## 11. Notifications

- **Task fallito:** Notifica OS
- **Problem Verification completata:** Notifica OS
- **Spec Refinement completata:** Notifica OS
- **Domande AI (Problem Description Validation):** Notifica OS
- Futuro: chatbot AI dedicato per monitoring e supporto utente

---

## 12. Future TODOs

- [ ] Mostrare dipendenze tra task sulla card (bloccato da T001)
- [ ] Mostrare quale agente sta lavorando sulla card
- [ ] Chatbot AI dedicato per monitoring e supporto utente
- [ ] Logging completo delle sessioni agente
- [ ] Roadmap view
- [ ] Analytics view
- [ ] Webhook Action type
- [ ] Deploy Action type
- [ ] Notifiche avanzate (email, Slack, etc.)
