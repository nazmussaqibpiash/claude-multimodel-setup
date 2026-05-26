@echo off
REM 🧪 Claude Multi-Model: Test Connectivity and Configuration

echo.
echo ╔══════════════════════════════════════════════════════════════════════╗
echo ║                      🧪 CONNECTIVITY TEST 🧪                        ║
echo ╚══════════════════════════════════════════════════════════════════════╝
echo.

echo 🔍 Testing Claude Code setup...
echo.

REM Test 1: Check Claude CLI
echo 1. Testing Claude Code CLI...
claude --version >nul 2>&1
if %errorlevel%==0 (
    echo    ✅ Claude Code CLI found
    claude --version
) else (
    echo    ❌ Claude Code CLI not found
    echo    💡 Install from: https://claude.com/code
    goto :end
)
echo.

REM Test 2: Check settings file
echo 2. Testing settings file...
if exist "%USERPROFILE%\.claude\settings.json" (
    echo    ✅ Settings file found
) else (
    echo    ⚠️  Settings file not found
    echo    💡 Run setup.ps1 or setup.bat to create settings
)
echo.

REM Test 3: Check environment
echo 3. Testing environment variables...
if defined ANTHROPIC_MODEL (
    echo    ✅ ANTHROPIC_MODEL: %ANTHROPIC_MODEL%
) else (
    echo    ⚠️  ANTHROPIC_MODEL not set (will use default)
)

if defined ANTHROPIC_BASE_URL (
    echo    ✅ ANTHROPIC_BASE_URL: %ANTHROPIC_BASE_URL%
) else (
    echo    ⚠️  ANTHROPIC_BASE_URL not set
)

if defined ANTHROPIC_AUTH_TOKEN (
    echo    ✅ ANTHROPIC_AUTH_TOKEN: vck_****...%ANTHROPIC_AUTH_TOKEN:~-4%
) else (
    echo    ❌ ANTHROPIC_AUTH_TOKEN not set
    echo    💡 Add your Vercel API key to settings.json
)
echo.

REM Test 4: Check Vercel Gateway
echo 4. Testing Vercel AI Gateway connectivity...
curl -s --max-time 10 "https://ai-gateway.vercel.sh/v1/models" >nul 2>&1
if %errorlevel%==0 (
    echo    ✅ Vercel AI Gateway accessible
) else (
    echo    ⚠️  Vercel AI Gateway connection issue
    echo    💡 Check your internet connection
)
echo.

REM Test 5: List available models
echo 5. Available model shortcuts...
if exist "%USERPROFILE%\.claude\claude-budget.bat" (
    echo    ✅ claude-budget.bat found
) else (
    echo    ❌ claude-budget.bat missing
)

if exist "%USERPROFILE%\.claude\claude-gpt.bat" (
    echo    ✅ claude-gpt.bat found
) else (
    echo    ❌ claude-gpt.bat missing
)

if exist "%USERPROFILE%\.claude\claude-gemini.bat" (
    echo    ✅ claude-gemini.bat found
) else (
    echo    ❌ claude-gemini.bat missing
)

if exist "%USERPROFILE%\.claude\claude-default.bat" (
    echo    ✅ claude-default.bat found
) else (
    echo    ❌ claude-default.bat missing
)

if exist "%USERPROFILE%\.claude\claude-max.bat" (
    echo    ✅ claude-max.bat found
) else (
    echo    ❌ claude-max.bat missing
)
echo.

echo 🎯 QUICK TESTS:
echo.
echo Try these commands to test each model:
echo   claude-budget --help    # Test DeepSeek connectivity
echo   claude-gpt --help       # Test OpenAI connectivity
echo   claude-gemini --help    # Test Gemini connectivity
echo   claude-default --help   # Test Claude Sonnet
echo   claude-max --help       # Test Claude Opus
echo.

:end
echo 📋 Test complete! Run claude-help.bat for usage guide.
echo.