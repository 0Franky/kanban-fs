@echo off
echo ============================================
echo    TERMINAL TEST - Claude Code via PTY
echo ============================================
echo.

cd /d D:\Users\frhae\gitProjects\NetVision\kanban-ai\kanban-ai-app

set LOGFILE=terminal_test_output.log
echo Logging to: %LOGFILE%
echo.

echo [1] Building release version...
call flutter build windows --release >> %LOGFILE% 2>&1
if %errorlevel% neq 0 (
    echo Flutter build failed! Check %LOGFILE%
    pause
    exit /b 1
)

echo [2] Build complete. Running app...
echo     Close the app window when done.
echo     Debug output will be saved to %LOGFILE%
echo.

REM Run the app and capture stderr (where debugPrint goes)
build\windows\x64\runner\Release\kanban_ai.exe 2>> %LOGFILE%

echo.
echo ============================================
echo    TEST COMPLETE - Output saved to:
echo    %LOGFILE%
echo ============================================
echo.
echo Last 50 lines of log:
echo --------------------------------------------
powershell -Command "Get-Content %LOGFILE% -Tail 50"
echo.
pause
