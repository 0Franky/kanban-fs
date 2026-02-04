#!/bin/bash
# Setup script for host tools integration
# This script configures access to Flutter, Android SDK, Docker from the host

set -e

echo "=========================================="
echo "Setting up host tools integration..."
echo "=========================================="

# ═══════════════════════════════════════════════════════════════
# FLUTTER - Use host Flutter if available, otherwise use container's
# ═══════════════════════════════════════════════════════════════

if [ -d "/opt/flutter-host/bin" ]; then
    echo "[OK] Host Flutter SDK found at /opt/flutter-host"

    # Create symlink to use host Flutter
    if [ ! -L "/usr/local/bin/flutter-host" ]; then
        sudo ln -sf /opt/flutter-host/bin/flutter /usr/local/bin/flutter-host
        sudo ln -sf /opt/flutter-host/bin/dart /usr/local/bin/dart-host
    fi

    # Add to PATH in .zshrc if not already there
    if ! grep -q "flutter-host" ~/.zshrc 2>/dev/null; then
        echo 'export PATH="/opt/flutter-host/bin:$PATH"' >> ~/.zshrc
    fi

    # Configure git safe directory
    git config --global --add safe.directory /opt/flutter-host

    echo "  Flutter version: $(/opt/flutter-host/bin/flutter --version --machine 2>/dev/null | head -1 || echo 'checking...')"
else
    echo "[INFO] Host Flutter not mounted, using container Flutter"

    # Make sure container Flutter is in PATH
    if [ -d "/opt/flutter/bin" ]; then
        if ! grep -q "/opt/flutter/bin" ~/.zshrc 2>/dev/null; then
            echo 'export PATH="/opt/flutter/bin:$PATH"' >> ~/.zshrc
        fi
    fi
fi

# ═══════════════════════════════════════════════════════════════
# ANDROID SDK - Configure if available
# ═══════════════════════════════════════════════════════════════

if [ -d "/opt/android-sdk" ]; then
    echo "[OK] Host Android SDK found at /opt/android-sdk"

    # Add platform-tools to PATH for adb
    if [ -d "/opt/android-sdk/platform-tools" ]; then
        if ! grep -q "android-sdk/platform-tools" ~/.zshrc 2>/dev/null; then
            echo 'export PATH="/opt/android-sdk/platform-tools:$PATH"' >> ~/.zshrc
        fi
        echo "  ADB available: $(ls /opt/android-sdk/platform-tools/adb 2>/dev/null && echo 'yes' || echo 'no')"
    fi

    # Configure Flutter to use this SDK
    if command -v flutter &> /dev/null; then
        flutter config --android-sdk=/opt/android-sdk 2>/dev/null || true
    fi
else
    echo "[INFO] Host Android SDK not mounted"
fi

# ═══════════════════════════════════════════════════════════════
# DOCKER - Verify host Docker socket access
# ═══════════════════════════════════════════════════════════════

if [ -S "/var/run/docker.sock" ]; then
    echo "[OK] Docker socket available"

    # Add node user to docker group if needed
    if ! groups node | grep -q docker 2>/dev/null; then
        sudo groupadd -f docker 2>/dev/null || true
        sudo usermod -aG docker node 2>/dev/null || true
    fi

    # Fix socket permissions
    sudo chmod 666 /var/run/docker.sock 2>/dev/null || true

    # Verify docker works
    if docker version &> /dev/null; then
        echo "  Docker version: $(docker version --format '{{.Server.Version}}' 2>/dev/null || echo 'connected')"
        echo "  Containers: $(docker ps -q 2>/dev/null | wc -l) running"
    else
        echo "  [WARN] Docker socket exists but cannot connect"
    fi
else
    echo "[WARN] Docker socket not available"
fi

# ═══════════════════════════════════════════════════════════════
# CLAUDE CONFIG - Verify sessions directory
# ═══════════════════════════════════════════════════════════════

CLAUDE_DIR="/home/node/.claude"

if [ -d "$CLAUDE_DIR" ]; then
    echo "[OK] Claude config directory mounted at $CLAUDE_DIR"

    # Count existing sessions
    if [ -d "$CLAUDE_DIR/projects" ]; then
        SESSION_COUNT=$(find "$CLAUDE_DIR/projects" -name "*.jsonl" 2>/dev/null | wc -l)
        echo "  Existing sessions: $SESSION_COUNT"
    fi

    # Ensure proper permissions
    if [ "$(stat -c '%U' $CLAUDE_DIR 2>/dev/null)" != "node" ]; then
        echo "  [INFO] Fixing Claude config permissions..."
        sudo chown -R node:node "$CLAUDE_DIR" 2>/dev/null || true
    fi
else
    echo "[INFO] Claude config directory not found, will be created on first run"
    mkdir -p "$CLAUDE_DIR"
fi

# ═══════════════════════════════════════════════════════════════
# MCP SERVER - Install dependencies
# ═══════════════════════════════════════════════════════════════

if [ -d "/workspace/kanban-ai-mcp" ]; then
    echo "[OK] Installing MCP server dependencies..."
    cd /workspace/kanban-ai-mcp
    npm install 2>&1 | tail -5
    npm run build 2>&1 | tail -3
    echo "  MCP server ready"
fi

# ═══════════════════════════════════════════════════════════════
# FLUTTER APP - Get dependencies
# ═══════════════════════════════════════════════════════════════

if [ -d "/workspace/kanban-ai-app" ]; then
    echo "[OK] Getting Flutter app dependencies..."
    cd /workspace/kanban-ai-app

    # Use whichever Flutter is available
    if command -v flutter &> /dev/null; then
        flutter pub get 2>&1 | tail -3
        echo "  Flutter app ready"
    else
        echo "  [WARN] Flutter not available, skipping pub get"
    fi
fi

# ═══════════════════════════════════════════════════════════════
# SUMMARY
# ═══════════════════════════════════════════════════════════════

echo ""
echo "=========================================="
echo "Setup complete!"
echo "=========================================="
echo ""
echo "Available commands:"
echo "  claude            - Start Claude Code (sessions shared with host)"
echo "  c-dsp             - Claude with --dangerously-skip-permissions"
echo "  docker ps         - List containers (uses host Docker)"
echo "  flutter --version - Check Flutter version"
echo "  mcp-start         - Start MCP HTTP server"
echo ""
echo "Sessions are stored in: $CLAUDE_DIR"
echo "These are the SAME sessions visible on your Windows host!"
echo ""
