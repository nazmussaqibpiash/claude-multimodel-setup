@echo off
REM 🧠 Claude Multi-Model: Default/Balanced Mode
REM Claude Sonnet 4.6 - Best balance of features and cost

echo.
echo 🧠 Switching to DEFAULT mode...
echo Model: Claude Sonnet 4.6
echo Cost: ~$3 per 1M tokens
echo Features: Full Claude Code features
echo.

set "ANTHROPIC_MODEL=anthropic/claude-sonnet-4.6"
echo ✅ Model set to: %ANTHROPIC_MODEL%
echo 🚀 Launching Claude Code...
echo.

claude %*