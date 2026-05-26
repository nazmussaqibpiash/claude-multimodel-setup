# Add this FAQ section to your README.md

## ❓ Frequently Asked Questions

### General Questions

<details>
<summary><b>What is Claude Multi-Model Setup?</b></summary>

It's a cost-optimization toolkit that enables smart model switching in Claude Code, allowing you to use cheaper models for simple tasks and premium models only when needed. Save up to 90% on AI costs!
</details>

<details>
<summary><b>Do I need to modify Claude Code itself?</b></summary>

No! This setup only modifies your settings.json configuration file. Claude Code remains untouched and can be restored to defaults anytime.
</details>

<details>
<summary><b>Is this official from Anthropic?</b></summary>

No, this is a community project that uses Claude Code's built-in configuration options to enable multi-model support through Vercel AI Gateway.
</details>

### Setup Questions

<details>
<summary><b>Which configuration should I choose?</b></summary>

- **Claude Enhanced**: If you want to stay within Claude models only (Haiku/Sonnet/Opus) with smart switching
- **Multi-Model**: If you want maximum cost savings using DeepSeek, GPT-4o-mini, Gemini Flash, etc.
</details>

<details>
<summary><b>How do I get a Vercel API key?</b></summary>

1. Sign up at [vercel.com](https://vercel.com) (free)
2. Go to Account Settings → Tokens
3. Create a new token
4. Copy and add to your settings.json
</details>

<details>
<summary><b>Can I switch between configurations?</b></summary>

Yes! Use the provided scripts:
- `claude-default` - Back to Claude Sonnet
- `claude-budget` - Switch to DeepSeek (cheapest)
- `claude-gpt` - Switch to GPT-4o-mini
- `claude-max` - Switch to Claude Opus
</details>

### Cost Questions

<details>
<summary><b>How much can I really save?</b></summary>

Real-world savings depend on usage:
- **DeepSeek R1**: 45% cheaper than Claude Haiku
- **GPT-4o-mini**: 40% cheaper than Claude Haiku  
- **Gemini Flash**: 92.5% cheaper than Claude Haiku

For typical development work, expect 60-90% cost reduction!
</details>

<details>
<summary><b>Do I pay Vercel for API usage?</b></summary>

No, Vercel AI Gateway is free. You only pay the underlying model providers (OpenAI, Google, etc.) for actual usage.
</details>

### Technical Questions

<details>
<summary><b>Will all Claude features work with other models?</b></summary>

Most features work, but some Claude-specific features may not:
- ✅ Basic chat, code generation, explanations
- ⚠️ Claude Artifacts (limited support)
- ❌ Claude-specific thinking modes
</details>

<details>
<summary><b>Can I add custom models?</b></summary>

Yes! Edit the `availableModels` array in settings.json to add any model supported by Vercel AI Gateway.
</details>

<details>
<summary><b>How do I uninstall?</b></summary>

Simply restore your original settings.json or delete the custom scripts from ~/.claude directory. No other cleanup needed!
</details>

### Troubleshooting

<details>
<summary><b>Models not showing up in /model command</b></summary>

Make sure:
1. You've restarted Claude Code after setup
2. Your Vercel API key is correctly set
3. The model IDs include provider prefix (e.g., "openai/gpt-4o-mini")
</details>

<details>
<summary><b>Getting authentication errors</b></summary>

1. Verify your Vercel API key is correct
2. Check if you've hit rate limits
3. Ensure your API keys for other providers are valid
</details>

<details>
<summary><b>Scripts not working on Windows</b></summary>

Make sure to:
1. Run PowerShell as Administrator
2. Enable script execution: `Set-ExecutionPolicy RemoteSigned`
3. Use the .bat versions for Command Prompt
</details>

---

### 🆘 Still need help?

- 💬 Ask in [Discussions](https://github.com/nazmussaqibpiash/claude-multimodel-setup/discussions)
- 🐛 Report bugs in [Issues](https://github.com/nazmussaqibpiash/claude-multimodel-setup/issues)
- 📧 Contact: support@claude-multimodel.dev