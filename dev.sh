#!/bin/bash
# Kanban-AI Development Container Launcher
# Usage: ./dev.sh [command]
#   ./dev.sh         - Start container and enter shell
#   ./dev.sh build   - Build container image
#   ./dev.sh claude  - Start container and run Claude
#   ./dev.sh mcp     - Start container and run MCP server
#   ./dev.sh stop    - Stop running container

set -e

CONTAINER_NAME="kanban-ai-dev"
IMAGE_NAME="kanban-ai-dev"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Detect OS for path handling
if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OS" == "Windows_NT" ]]; then
    # Windows (Git Bash, MSYS, Cygwin)
    USERPROFILE_PATH="${USERPROFILE//\\//}"
    LOCALAPPDATA_PATH="${LOCALAPPDATA//\\//}"
    DOCKER_SOCK="/var/run/docker.sock"
else
    # Linux/macOS
    USERPROFILE_PATH="$HOME"
    LOCALAPPDATA_PATH="$HOME/.local"
    DOCKER_SOCK="/var/run/docker.sock"
fi

build() {
    echo "Building container image..."
    docker build -t "$IMAGE_NAME" "$SCRIPT_DIR/.devcontainer/"
    echo "Build complete!"
}

start() {
    # Check if already running
    if docker ps -q -f name="$CONTAINER_NAME" | grep -q .; then
        echo "Container already running. Attaching..."
        docker exec -it "$CONTAINER_NAME" zsh
        return
    fi

    # Check if exists but stopped
    if docker ps -aq -f name="$CONTAINER_NAME" | grep -q .; then
        echo "Starting existing container..."
        docker start -ai "$CONTAINER_NAME"
        return
    fi

    # Check if image exists
    if ! docker image inspect "$IMAGE_NAME" &>/dev/null; then
        echo "Image not found. Building..."
        build
    fi

    echo "Starting new container..."
    docker run -it \
        --name "$CONTAINER_NAME" \
        --privileged \
        --cap-add=NET_ADMIN \
        --cap-add=NET_RAW \
        -v "$USERPROFILE_PATH/.claude:/home/node/.claude" \
        -v "$DOCKER_SOCK:/var/run/docker.sock" \
        -v "$USERPROFILE_PATH/flutter:/opt/flutter-host:ro" \
        -v "$LOCALAPPDATA_PATH/Android/Sdk:/opt/android-sdk:ro" \
        -v "$SCRIPT_DIR:/workspace" \
        -w /workspace \
        -p 3333:3333 \
        -p 6333:6333 \
        -p 5037:5037 \
        -e "CLAUDE_CONFIG_DIR=/home/node/.claude" \
        -e "KANBAN_DIR=/workspace/kanban-ai-app/.kanban-ai" \
        "$IMAGE_NAME" \
        "${@:-zsh}"
}

run_claude() {
    start claude
}

run_mcp() {
    start bash -c "cd /workspace/kanban-ai-mcp && npm run start:http"
}

stop() {
    echo "Stopping container..."
    docker stop "$CONTAINER_NAME" 2>/dev/null || true
    echo "Done."
}

clean() {
    echo "Removing container and image..."
    docker rm -f "$CONTAINER_NAME" 2>/dev/null || true
    docker rmi "$IMAGE_NAME" 2>/dev/null || true
    echo "Done."
}

status() {
    echo "=== Container Status ==="
    if docker ps -q -f name="$CONTAINER_NAME" | grep -q .; then
        echo "Status: RUNNING"
        docker ps -f name="$CONTAINER_NAME" --format "ID: {{.ID}}\nPorts: {{.Ports}}\nUptime: {{.Status}}"
    elif docker ps -aq -f name="$CONTAINER_NAME" | grep -q .; then
        echo "Status: STOPPED"
    else
        echo "Status: NOT CREATED"
    fi
    echo ""
    echo "=== Image Status ==="
    if docker image inspect "$IMAGE_NAME" &>/dev/null; then
        docker images "$IMAGE_NAME" --format "Size: {{.Size}}\nCreated: {{.CreatedSince}}"
    else
        echo "Image not built"
    fi
}

case "${1:-}" in
    build)
        build
        ;;
    claude)
        run_claude
        ;;
    mcp)
        run_mcp
        ;;
    stop)
        stop
        ;;
    clean)
        clean
        ;;
    status)
        status
        ;;
    exec)
        shift
        docker exec -it "$CONTAINER_NAME" "$@"
        ;;
    *)
        start "$@"
        ;;
esac
