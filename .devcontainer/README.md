# Kanban-AI Dev Container

Development container for running Claude Code with full access to host tools.

> **Cos'è Kanban-FS?** Vedi il [README principale](../README.md) per una panoramica completa del progetto.

## Features

| Feature | Description |
|---------|-------------|
| **Claude Code** | Pre-installed, sessions shared with Windows host |
| **Docker** | Uses host Docker (docker-outside-of-docker) |
| **Flutter** | Uses host Flutter SDK or container fallback |
| **Android SDK** | Mounted from host for mobile builds |
| **Chrome/Playwright** | Browser automation ready |
| **Node.js 20** | For MCP server development |

## Session Sharing

**Le sessioni Claude sono CONDIVISE tra container e host Windows!**

```
Windows: C:\Users\<user>\.claude\
   ↕ (stesso storage)
Container: /home/node/.claude/
```

Tutte le conversazioni Claude (sia in Docker che su Windows) sono visibili ovunque.

## Prerequisites

1. **Docker Desktop** - https://www.docker.com/products/docker-desktop
2. **VS Code** o **Cursor** con estensione "Dev Containers"
3. (Opzionale) Flutter SDK installato su Windows per `flutter run`

## Quick Start

```bash
# 1. Apri VS Code/Cursor nella cartella kanban-ai
# 2. F1 → "Dev Containers: Rebuild and Reopen in Container"
# 3. Attendi il build (~10 min prima volta)
# 4. Usa Claude:
claude              # Interattivo
c-dsp               # Skip permissions (autonomo)
```

## Available Commands

### Claude Code
```bash
claude                    # Start Claude Code
c-dsp                     # --dangerously-skip-permissions
```

### Flutter
```bash
flutter --version         # Check version (host or container)
fpg                       # flutter pub get
fclean                    # flutter clean
ftest                     # flutter test
fanalyze                  # flutter analyze
frun                      # flutter run (richiede host Flutter)
brb                       # build_runner build
```

### Docker (Host)
```bash
docker ps                 # List containers (host Docker!)
docker stop <id>          # Stop container on host
docker start <id>         # Start container on host
dps                       # Alias for docker ps
```

### MCP Server
```bash
mcp-start                 # Start HTTP server (port 3333)
mcp-dev                   # Dev mode with hot reload
```

### Chrome/Playwright
```bash
chrome                    # Open Chrome (headless available)
npx playwright test       # Run Playwright tests
```

## Port Forwarding

| Port | Service |
|------|---------|
| 3333 | MCP HTTP Server + WebSocket Terminal |
| 6333 | Qdrant Vector Database |
| 5037 | ADB (Android Debug Bridge) |

## Host Mounts

| Host Path | Container Path | Purpose |
|-----------|----------------|---------|
| `%USERPROFILE%\.claude` | `/home/node/.claude` | Claude sessions (SHARED!) |
| `/var/run/docker.sock` | `/var/run/docker.sock` | Docker socket |
| `%USERPROFILE%\flutter` | `/opt/flutter-host` | Flutter SDK |
| `%LOCALAPPDATA%\Android\Sdk` | `/opt/android-sdk` | Android SDK |

## First Time Setup

1. **Il container fa tutto automaticamente:**
   - Installa dipendenze MCP
   - Configura Flutter
   - Configura Docker

2. **Autentica Claude (se non già fatto su Windows):**
   ```bash
   claude
   # Segui le istruzioni di autenticazione
   ```

3. **Verifica Docker host:**
   ```bash
   docker ps
   # Deve mostrare i container dell'host Windows
   ```

## Troubleshooting

### Docker non funziona
```bash
# Verifica socket
ls -la /var/run/docker.sock

# Fix permessi
sudo chmod 666 /var/run/docker.sock
```

### Flutter non trovato
```bash
# Verifica quale Flutter è attivo
which flutter

# Usa container Flutter se host non disponibile
export PATH="/opt/flutter/bin:$PATH"
```

### Sessioni Claude non sincronizzate
```bash
# Verifica mount
ls -la /home/node/.claude/

# Se vuoto, ricrea la cartella su Windows:
# C:\Users\<user>\.claude\
```

### Chrome crash
```bash
# Usa flag no-sandbox
google-chrome-stable --no-sandbox
```

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     HOST (Windows)                           │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │ Docker      │  │ Flutter SDK │  │ ~/.claude/          │  │
│  │ Desktop     │  │             │  │ (sessions)          │  │
│  └──────┬──────┘  └──────┬──────┘  └──────────┬──────────┘  │
│         │                │                     │             │
└─────────┼────────────────┼─────────────────────┼─────────────┘
          │                │                     │
          ▼                ▼                     ▼
┌─────────────────────────────────────────────────────────────┐
│                   DEVCONTAINER                               │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │ docker CLI  │  │ flutter     │  │ /home/node/.claude  │  │
│  │ (socket)    │  │ (host/local)│  │ (SAME sessions!)    │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
│                                                              │
│  ┌─────────────┐  ┌─────────────┐  ┌─────────────────────┐  │
│  │ Claude Code │  │ Chrome      │  │ MCP Server          │  │
│  │ CLI         │  │ Playwright  │  │ (port 3333)         │  │
│  └─────────────┘  └─────────────┘  └─────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
```
