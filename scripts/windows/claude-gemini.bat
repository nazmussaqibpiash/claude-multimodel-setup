@echo off
REM 🔮 Claude Multi-Model: Google Gemini Mode
REM Google Gemini 2.5 Flash via Vercel Gateway

echo.
echo 🔮 Switching to GEMINI mode...
echo Model: Google Gemini 2.5 Flash
echo Cost: ~$0.15 per 1M tokens
echo Features: Good chat, basic tools
echo.

set "ANTHROPIC_MODEL=google/gemini-2.5-flash"
echo ✅ Model set to: %ANTHROPIC_MODEL%
echo 🚀 Launching Claude Code...
echo.

claude %*