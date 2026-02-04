@echo off
echo ============================================
echo    CLAUDE CLI DIAGNOSTIC SUITE
echo ============================================
echo.

cd /d D:\Users\frhae\gitProjects\NetVision\kanban-ai\kanban-ai-app

echo [1/4] Running Dart diagnostic tests...
echo.
dart test/full_claude_diagnostic.dart
echo.

echo ============================================
echo [2/4] Testing flutter_pty in RELEASE mode...
echo ============================================
echo.
echo Building release version...
call flutter build windows --release
if %errorlevel% neq 0 (
    echo Flutter build failed!
    pause
    exit /b 1
)

echo.
echo Running release build...
echo NOTE: Close the app window when done testing to continue.
start /wait build\windows\x64\runner\Release\kanban_ai.exe

echo.
echo ============================================
echo [3/4] Quick Process.run tests
echo ============================================
echo.

echo Test A: claude.exe --version (direct)
"C:\Users\frhae\.local\bin\claude.exe" --version
echo Exit code: %errorlevel%
echo.

echo Test B: claude --version (via PATH)
claude --version
echo Exit code: %errorlevel%
echo.

echo Test C: node --version (control)
node --version
echo Exit code: %errorlevel%
echo.

echo ============================================
echo [4/4] Docker test
echo ============================================
docker --version 2>nul
if %errorlevel% equ 0 (
    echo Docker is available
    docker images --format "{{.Repository}}:{{.Tag}}" | findstr /i "claude sandbox"
) else (
    echo Docker not available
)

echo.
echo ============================================
echo    DIAGNOSTIC COMPLETE
echo ============================================
echo.
echo Results saved. Check output above.
pause
