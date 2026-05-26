@echo off
REM 🤖 Claude Multi-Model: OpenAI GPT Mode
REM OpenAI GPT-4o via Vercel Gateway

echo.
echo 🤖 Switching to GPT mode...
echo Model: OpenAI GPT-4o
echo Cost: ~$5 per 1M tokens
echo Features: Good chat, basic tools
echo.

set "ANTHROPIC_MODEL=openai/gpt-4o"
echo ✅ Model set to: %ANTHROPIC_MODEL%
echo 🚀 Launching Claude Code...
echo.

claude %*