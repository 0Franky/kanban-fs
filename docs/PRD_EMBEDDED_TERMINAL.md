# PRD: Embedded Terminal for Agentic Claude Execution

**Version:** 1.0.0
**Date:** 2026-01-20
**Status:** Draft
**Author:** Development Team

---

## 1. Executive Summary

### 1.1 Problem Statement
Kanban-FS currently cannot execute Claude in agentic mode because:
- `claude --print` mode is non-interactive and doesn't support MCP tool calls
- Users cannot see real-time Claude output during analysis
- No way to interact with Claude during execution (add context, correct course)
- No sandboxing options for safe autonomous execution

### 1.2 Proposed Solution
Implement an embedded terminal widget that:
- Launches Claude in interactive mode with full MCP support
- Streams output in real-time to the user
- Allows user input during execution
- Supports Docker sandbox for safe YOLO mode execution

### 1.3 Success Metrics
- Claude can successfully use MCP tools (kanban_*) during analysis
- User can see real-time output and interact with Claude
- Analysis creates issues/tasks automatically via MCP
- Docker sandbox mode works on all desktop platforms

---

## 2. User Stories

### 2.1 Problem Analysis
**As a** developer using Kanban-FS
**I want to** click "AI Analysis" and see Claude analyze my problem in real-time
**So that** I can understand what Claude is doing and intervene if needed

**Acceptance Criteria:**
- [ ] Terminal opens when clicking "AI Analysis"
- [ ] Claude output streams in real-time
- [ ] User can type additional instructions
- [ ] Issues are created automatically via MCP
- [ ] Terminal can be closed/minimized

### 2.2 Task Execution
**As a** developer using Kanban-FS
**I want to** execute tasks with Claude in a visible terminal
**So that** I can monitor progress and provide guidance

**Acceptance Criteria:**
- [ ] Terminal shows task execution progress
- [ ] User can send Ctrl+C to interrupt
- [ ] Exit code and status are captured
- [ ] Session can be recorded for later review

### 2.3 Safe Execution (YOLO Mode)
**As a** developer who wants fast autonomous execution
**I want to** run Claude in YOLO mode inside a Docker sandbox
**So that** Claude can work autonomously without risking my system

**Acceptance Criteria:**
- [ ] Docker sandbox option available in settings
- [ ] YOLO mode only enabled when sandbox is active
- [ ] Project files mounted as volume
- [ ] Network isolation option available

### 2.4 Execution Modes
**As a** developer
**I want to** choose between different execution modes
**So that** I can balance speed vs safety based on the task

**Acceptance Criteria:**
- [ ] Mode selector in settings and/or per-execution
- [ ] Clear indication of current mode
- [ ] Warning when using risky modes

---

## 3. Functional Requirements

### 3.1 Terminal Widget (FR-TERM)

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-TERM-01 | Display terminal emulator with xterm compatibility | P0 |
| FR-TERM-02 | Support ANSI escape codes (colors, cursor) | P0 |
| FR-TERM-03 | Scrollback buffer with configurable size | P1 |
| FR-TERM-04 | Text selection and copy to clipboard | P1 |
| FR-TERM-05 | Dynamic resize with proper SIGWINCH | P1 |
| FR-TERM-06 | Configurable font family and size | P2 |
| FR-TERM-07 | Theme support (dark/light/custom) | P2 |
| FR-TERM-08 | Search in buffer | P3 |
| FR-TERM-09 | Clickable hyperlinks | P3 |

### 3.2 Process Management (FR-PROC)

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-PROC-01 | Spawn Claude process with PTY | P0 |
| FR-PROC-02 | Stream stdout/stderr in real-time | P0 |
| FR-PROC-03 | Accept stdin from user input | P0 |
| FR-PROC-04 | Send signals (SIGINT, SIGTERM, SIGKILL) | P0 |
| FR-PROC-05 | Configure environment variables | P1 |
| FR-PROC-06 | Set working directory | P0 |
| FR-PROC-07 | Capture exit code | P1 |
| FR-PROC-08 | Timeout with configurable duration | P1 |

### 3.3 Claude Integration (FR-CLAUDE)

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-CLAUDE-01 | Launch Claude without --print flag | P0 |
| FR-CLAUDE-02 | Pass initial prompt automatically | P0 |
| FR-CLAUDE-03 | Support --dangerously-skip-permissions flag | P1 |
| FR-CLAUDE-04 | Load MCP config for kanban tools | P0 |
| FR-CLAUDE-05 | Detect when Claude is waiting for input | P2 |
| FR-CLAUDE-06 | Parse Claude output for status updates | P2 |

### 3.4 Docker Integration (FR-DOCKER)

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-DOCKER-01 | Check if Docker is installed and running | P1 |
| FR-DOCKER-02 | Build/pull Claude sandbox image | P1 |
| FR-DOCKER-03 | Run Claude in Docker container | P1 |
| FR-DOCKER-04 | Mount project directory as volume | P1 |
| FR-DOCKER-05 | Mount .kanban-ai directory | P1 |
| FR-DOCKER-06 | Configure network isolation | P2 |
| FR-DOCKER-07 | Clean up containers after execution | P1 |
| FR-DOCKER-08 | Show container resource usage | P3 |

### 3.5 User Interface (FR-UI)

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-UI-01 | Terminal panel in problem detail screen | P0 |
| FR-UI-02 | Toolbar with Stop/Kill buttons | P0 |
| FR-UI-03 | Input field for additional commands | P0 |
| FR-UI-04 | Status indicator (running/stopped/error) | P1 |
| FR-UI-05 | Minimize/maximize terminal panel | P2 |
| FR-UI-06 | Detachable terminal window | P3 |
| FR-UI-07 | Multiple terminal tabs | P3 |

### 3.6 Settings (FR-SET)

| ID | Requirement | Priority |
|----|-------------|----------|
| FR-SET-01 | Execution mode selector | P0 |
| FR-SET-02 | Docker sandbox toggle | P1 |
| FR-SET-03 | YOLO mode toggle (with warnings) | P1 |
| FR-SET-04 | Default timeout configuration | P2 |
| FR-SET-05 | Terminal appearance settings | P2 |
| FR-SET-06 | Session recording toggle | P3 |

---

## 4. Non-Functional Requirements

### 4.1 Performance
- Terminal rendering at 60fps minimum
- Output latency < 50ms
- Memory usage < 100MB for terminal buffer

### 4.2 Compatibility
- Windows 10/11 (ConPTY)
- macOS 11+
- Linux (major distros)
- Docker Desktop or Docker Engine

### 4.3 Security
- YOLO mode only available with Docker sandbox by default
- Warning dialogs for dangerous operations
- No credential exposure in terminal output
- Sandboxed network by default

### 4.4 Reliability
- Graceful handling of process crashes
- Automatic cleanup of orphaned processes
- Session recovery after app crash

---

## 5. Technical Architecture

### 5.1 Component Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                        Flutter App                               │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────────┐  │
│  │ Terminal    │  │ Terminal    │  │ Execution               │  │
│  │ Widget      │◄─┤ Controller  │◄─┤ Service                 │  │
│  │ (xterm)     │  │             │  │                         │  │
│  └─────────────┘  └─────────────┘  └───────────┬─────────────┘  │
│                                                 │                 │
│                          ┌──────────────────────┼──────────────┐ │
│                          │                      │              │ │
│                          ▼                      ▼              │ │
│                   ┌─────────────┐        ┌─────────────┐       │ │
│                   │ Native PTY  │        │ Docker      │       │ │
│                   │ (flutter_pty│        │ Executor    │       │ │
│                   └──────┬──────┘        └──────┬──────┘       │ │
│                          │                      │              │ │
└──────────────────────────┼──────────────────────┼──────────────┘ │
                           │                      │
                           ▼                      ▼
                    ┌─────────────┐        ┌─────────────┐
                    │ Claude CLI  │        │ Docker      │
                    │ (native)    │        │ Container   │
                    └─────────────┘        │ + Claude    │
                                           └─────────────┘
```

### 5.2 Class Diagram

```
┌────────────────────────────────────────┐
│ TerminalService                        │
├────────────────────────────────────────┤
│ + terminal: Terminal                   │
│ + pty: Pty?                            │
│ + isRunning: bool                      │
│ + exitCode: int?                       │
├────────────────────────────────────────┤
│ + start(config: ExecutionConfig)       │
│ + write(data: String)                  │
│ + sendSignal(signal: ProcessSignal)    │
│ + resize(cols: int, rows: int)         │
│ + stop()                               │
│ + kill()                               │
└────────────────────────────────────────┘
                    │
                    │ uses
                    ▼
┌────────────────────────────────────────┐
│ ExecutionConfig                        │
├────────────────────────────────────────┤
│ + mode: ExecutionMode                  │
│ + workingDirectory: String             │
│ + prompt: String                       │
│ + timeout: Duration                    │
│ + environment: Map<String, String>     │
│ + useDocker: bool                      │
│ + yoloMode: bool                       │
│ + dockerImage: String?                 │
│ + volumeMounts: List<VolumeMount>      │
│ + networkMode: NetworkMode             │
└────────────────────────────────────────┘

┌────────────────────────────────────────┐
│ enum ExecutionMode                     │
├────────────────────────────────────────┤
│ + safe        // Normal with prompts   │
│ + yoloSandbox // YOLO in Docker        │
│ + yoloNative  // YOLO native (danger)  │
└────────────────────────────────────────┘

┌────────────────────────────────────────┐
│ enum NetworkMode                       │
├────────────────────────────────────────┤
│ + none        // No network            │
│ + host        // Host network          │
│ + bridge      // Isolated bridge       │
└────────────────────────────────────────┘
```

### 5.3 Sequence Diagram - Problem Analysis

```
User          UI            TerminalService    Claude        MCP Server
  │            │                  │              │               │
  │──[Click    │                  │              │               │
  │  Analyze]─►│                  │              │               │
  │            │──[start()]──────►│              │               │
  │            │                  │──[spawn]────►│               │
  │            │                  │              │               │
  │            │◄─[output]────────│◄─[stdout]───│               │
  │            │                  │              │               │
  │            │                  │              │──[tool_call]─►│
  │            │                  │              │◄─[result]─────│
  │            │                  │              │               │
  │            │◄─[output]────────│◄─[stdout]───│               │
  │            │                  │              │               │
  │──[type     │                  │              │               │
  │  input]───►│──[write()]──────►│──[stdin]───►│               │
  │            │                  │              │               │
  │            │◄─[output]────────│◄─[stdout]───│               │
  │            │                  │              │               │
  │            │◄─[completed]─────│◄─[exit]─────│               │
  │            │                  │              │               │
```

---

## 6. Implementation Phases

### Phase 1: Core Terminal (MVP)
**Duration:** 2-3 days

- [ ] Add xterm and flutter_pty dependencies
- [ ] Create TerminalService with basic PTY support
- [ ] Create TerminalWidget with xterm
- [ ] Integrate into ProblemDetailScreen
- [ ] Basic start/stop/input functionality
- [ ] Test on Windows, macOS, Linux

### Phase 2: Claude Integration
**Duration:** 1-2 days

- [ ] Update ClaudeLauncherService to use TerminalService
- [ ] Configure MCP for interactive mode
- [ ] Auto-send initial prompt
- [ ] Handle Claude completion detection
- [ ] Capture and display status

### Phase 3: Docker Sandbox
**Duration:** 2-3 days

- [ ] Docker availability detection
- [ ] Create Dockerfile for Claude sandbox
- [ ] DockerExecutor service
- [ ] Volume mount configuration
- [ ] Network isolation options
- [ ] Container lifecycle management

### Phase 4: Settings & Polish
**Duration:** 1-2 days

- [ ] Execution mode settings
- [ ] Terminal appearance settings
- [ ] Warning dialogs
- [ ] Session recording (optional)
- [ ] Documentation

---

## 7. Risks & Mitigations

| Risk | Impact | Probability | Mitigation |
|------|--------|-------------|------------|
| flutter_pty Windows debug issues | Medium | High | Test in release mode, document workaround |
| Docker not available | Medium | Medium | Graceful fallback to native mode |
| Claude hangs without output | High | Medium | Implement timeout with clear feedback |
| Security of YOLO mode | High | Low | Require Docker sandbox, show warnings |
| Performance on large output | Medium | Low | Limit scrollback buffer, virtual scrolling |

---

## 8. Dependencies

### 8.1 Flutter Packages
```yaml
dependencies:
  xterm: ^4.0.0
  flutter_pty: ^0.4.2
```

### 8.2 External
- Docker Desktop (optional, for sandbox mode)
- Claude CLI installed and authenticated

---

## 9. Open Questions

1. Should we support multiple concurrent terminals?
2. Should terminal sessions be persisted for later review?
3. What Docker image should we use/create for Claude sandbox?
4. Should we implement cost tracking for API usage?

---

## 10. Appendix

### A. Execution Modes Comparison

| Mode | Docker | YOLO | Risk | Speed | Use Case |
|------|--------|------|------|-------|----------|
| Safe | ❌ | ❌ | Low | Slow | Default, learning |
| YOLO Sandbox | ✅ | ✅ | Low | Fast | Trusted tasks |
| YOLO Native | ❌ | ✅ | HIGH | Fastest | Expert users only |

### B. Docker Sandbox Dockerfile (Draft)

```dockerfile
FROM ubuntu:22.04

# Install dependencies
RUN apt-get update && apt-get install -y \
    curl \
    git \
    nodejs \
    npm \
    && rm -rf /var/lib/apt/lists/*

# Install Claude CLI
RUN npm install -g @anthropic-ai/claude-code

# Create non-root user
RUN useradd -m -s /bin/bash claude
USER claude
WORKDIR /workspace

# Default command
CMD ["claude"]
```
