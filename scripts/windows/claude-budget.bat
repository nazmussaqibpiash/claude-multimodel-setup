@echo off
REM 💰 Claude Multi-Model: Ultra Budget Mode
REM DeepSeek V4 Flash - Save up to 90% on costs!

echo.
echo 💰 Switching to ULTRA BUDGET mode...
echo Model: DeepSeek V4 Flash
echo Cost: ~$0.14 per 1M tokens (90%% savings!)
echo Features: Basic chat, limited tools
echo.

set "ANTHROPIC_MODEL=deepseek/deepseek-v4-flash"
echo ✅ Model set to: %ANTHROPIC_MODEL%
echo 🚀 Launching Claude Code...
echo.

claude %*