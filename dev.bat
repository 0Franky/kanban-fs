@echo off
REM Kanban-AI Development Container Launcher for Windows
REM Usage: dev.bat [command]
REM   dev.bat         - Start container and enter shell
REM   dev.bat build   - Build container image
REM   dev.bat claude  - Start container and run Claude
REM   dev.bat mcp     - Start container and run MCP server
REM   dev.bat stop    - Stop running container

setlocal enabledelayedexpansion

set CONTAINER_NAME=kanban-ai-dev
set IMAGE_NAME=kanban-ai-dev

REM Get script directory without trailing backslash
set SCRIPT_DIR=%~dp0
if "%SCRIPT_DIR:~-1%"=="\" set SCRIPT_DIR=%SCRIPT_DIR:~0,-1%

if "%1"=="" goto start
if "%1"=="build" goto build
if "%1"=="claude" goto claude
if "%1"=="mcp" goto mcp
if "%1"=="stop" goto stop
if "%1"=="clean" goto clean
if "%1"=="status" goto status
if "%1"=="exec" goto exec
goto start

:build
echo Building container image...
echo Context: %SCRIPT_DIR%\.devcontainer
docker build -t %IMAGE_NAME% "%SCRIPT_DIR%\.devcontainer"
if %errorlevel%==0 (
    echo Build complete!
) else (
    echo Build FAILED!
)
goto end

:start
REM Check if already running
for /f %%i in ('docker ps -q -f name^=%CONTAINER_NAME% 2^>nul') do (
    echo Container already running. Attaching...
    docker exec -it %CONTAINER_NAME% zsh
    goto end
)

REM Check if exists but stopped
for /f %%i in ('docker ps -aq -f name^=%CONTAINER_NAME% 2^>nul') do (
    echo Starting existing container...
    docker start -ai %CONTAINER_NAME%
    goto end
)

REM Check if image exists
docker image inspect %IMAGE_NAME% >nul 2>&1
if %errorlevel%==1 (
    echo Image not found. Building first...
    call :build
)

echo Starting new container...
docker run -it ^
    --name %CONTAINER_NAME% ^
    --privileged ^
    --cap-add=NET_ADMIN ^
    --cap-add=NET_RAW ^
    -v "%USERPROFILE%\.claude:/home/node/.claude" ^
    -v "//var/run/docker.sock:/var/run/docker.sock" ^
    -v "%SCRIPT_DIR%:/workspace" ^
    -w /workspace ^
    -p 3333:3333 ^
    -p 6333:6333 ^
    -p 5037:5037 ^
    -e "CLAUDE_CONFIG_DIR=/home/node/.claude" ^
    -e "KANBAN_DIR=/workspace/kanban-ai-app/.kanban-ai" ^
    %IMAGE_NAME% ^
    zsh
goto end

:claude
REM Remove existing container if stopped
docker rm %CONTAINER_NAME% 2>nul

echo Starting Claude in container...
docker run -it ^
    --name %CONTAINER_NAME% ^
    --privileged ^
    --cap-add=NET_ADMIN ^
    --cap-add=NET_RAW ^
    -v "%USERPROFILE%\.claude:/home/node/.claude" ^
    -v "//var/run/docker.sock:/var/run/docker.sock" ^
    -v "%SCRIPT_DIR%:/workspace" ^
    -w /workspace ^
    -p 3333:3333 ^
    -e "CLAUDE_CONFIG_DIR=/home/node/.claude" ^
    %IMAGE_NAME% ^
    claude
goto end

:mcp
REM Remove existing container if stopped
docker rm %CONTAINER_NAME% 2>nul

echo Starting MCP server in container...
docker run -it ^
    --name %CONTAINER_NAME% ^
    --privileged ^
    -v "%USERPROFILE%\.claude:/home/node/.claude" ^
    -v "//var/run/docker.sock:/var/run/docker.sock" ^
    -v "%SCRIPT_DIR%:/workspace" ^
    -w /workspace ^
    -p 3333:3333 ^
    %IMAGE_NAME% ^
    bash -c "cd /workspace/kanban-ai-mcp && npm run start:http"
goto end

:stop
echo Stopping container...
docker stop %CONTAINER_NAME% 2>nul
echo Done.
goto end

:clean
echo Removing container and image...
docker rm -f %CONTAINER_NAME% 2>nul
docker rmi %IMAGE_NAME% 2>nul
echo Done.
goto end

:status
echo === Container Status ===
docker ps -a -f name=%CONTAINER_NAME%
echo.
echo === Image Status ===
docker images %IMAGE_NAME%
goto end

:exec
shift
docker exec -it %CONTAINER_NAME% %*
goto end

:end
endlocal
