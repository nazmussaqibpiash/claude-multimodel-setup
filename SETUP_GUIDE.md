# 🎯 Setup Guide: Choose Your Claude Experience

## 🤔 **Which Setup Should You Choose?**

We provide **TWO optimized configurations** for different use cases:

### **🧠 Claude Enhanced** (Recommended for Claude users)
- **Best for**: Maximum Claude experience with smart switching
- **Models**: Only Claude models (Haiku → Sonnet → Opus)
- **Features**: ✅ **ALL** Claude features (thinking mode, fast mode, memory, etc.)
- **Smart Switching**: Automatically escalates between Claude models based on complexity
- **Cost**: Moderate savings (40% vs always-Opus) with maximum quality
- **Use if**: You want the full Claude experience with intelligent cost optimization

### **💰 Multi-Model** (Recommended for cost optimization)
- **Best for**: Maximum cost savings across all AI providers
- **Models**: All providers (DeepSeek, GPT, Gemini, Claude)
- **Features**: ✅ Full features with Claude, ⚠️ limited with others
- **Smart Switching**: Cost-optimized model selection (90% savings possible)
- **Cost**: Massive savings (60-90%) with strategic model mixing
- **Use if**: You want to minimize costs while maintaining quality when needed

---

## 🚀 **Quick Setup**

### **Option 1: Interactive Setup** ⭐ **RECOMMENDED**
```bash
# One command setup with choices
curl -sSL https://raw.githubusercontent.com/YOUR-REPO/claude-multimodel-setup/main/install.sh | bash
```

### **Option 2: Choose Your Configuration**

#### **🧠 Claude Enhanced Setup**
```bash
# Download repository
git clone https://github.com/YOUR-REPO/claude-multimodel-setup.git
cd claude-multimodel-setup

# Use Claude-optimized settings
cp settings/settings-claude-enhanced.json ~/.claude/settings.json

# Run setup
./setup.sh claude-enhanced
```

#### **💰 Multi-Model Setup**
```bash
# Download repository  
git clone https://github.com/YOUR-REPO/claude-multimodel-setup.git
cd claude-multimodel-setup

# Use multi-model settings
cp settings/settings-multimodel.json ~/.claude/settings.json

# Run setup
./setup.sh multimodel
```

---

## ⚙️ **Configuration Details**

### **🧠 Claude Enhanced Configuration**

**Smart Switching Logic:**
```
Simple tasks     → Haiku   (Quick responses, documentation)
Development work → Sonnet  (Code generation, debugging)
Complex problems → Opus    (Architecture, optimization)
```

**Environment Variables:**
```bash
CLAUDE_SMART_SWITCH_ENABLED=true          # Enable auto-switching
CLAUDE_SMART_SWITCH_MODE=task-based       # Switch based on task complexity
ANTHROPIC_MODEL=anthropic/claude-sonnet-4-20250514  # Default model
```

**Enhanced Features Available:**
- ✅ **Thinking Mode**: Deep reasoning and analysis
- ✅ **Fast Mode**: Accelerated responses (Opus only)
- ✅ **Auto Memory**: Persistent conversation memory
- ✅ **Auto Dream**: Enhanced creativity and insights
- ✅ **MCP Plugins**: All plugins work perfectly
- ✅ **Voice Mode**: Full voice interaction support

**Model Shortcuts:**
```bash
claude-haiku     # Quick tasks, documentation
claude-sonnet    # Balanced development work  
claude-opus      # Complex problem solving
```

### **💰 Multi-Model Configuration**

**Cost-Optimized Switching Logic:**
```
Exploration      → DeepSeek    ($0.14/1M - 90% savings!)
Simple coding    → GPT/Gemini  ($0.50-2.00/1M - 60-80% savings)
Complex work     → Claude      ($3-15/1M - Full features)
Critical tasks   → Claude Opus ($15/1M - Maximum capability)
```

**Environment Variables:**
```bash
MULTIMODEL_SMART_SWITCH_ENABLED=true           # Enable cost-optimization
MULTIMODEL_SMART_SWITCH_MODE=cost-optimized    # Prioritize cost savings
MULTIMODEL_FALLBACK_TO_CLAUDE=true            # Ensure quality for complex tasks
ANTHROPIC_MODEL=anthropic/claude-sonnet-4-20250514  # Default model
```

**Feature Compatibility:**
```bash
# Enhanced features work with Claude models
fastMode=true              # ✅ Claude only
alwaysThinkingEnabled=true # ✅ Claude only, ✅ DeepSeek v3.2-thinking
autoMemoryEnabled=true     # ✅ Claude only
voiceEnabled=true          # ✅ All models

# Basic features work with all models
tool_use                   # ✅ Claude (optimized), ⚠️ Others (basic)
code_editing              # ✅ Claude (best), ⚠️ Others (variable)
```

**Model Shortcuts:**
```bash
claude-budget    # DeepSeek V4 Flash (90% savings)
claude-gpt       # OpenAI GPT-4o
claude-gemini    # Google Gemini Flash
claude-default   # Claude Sonnet (balanced)
claude-max       # Claude Opus (premium)
```

---

## 🎮 **Usage Examples**

### **🧠 Claude Enhanced Workflow**
```bash
# Morning planning (auto-selects Haiku)
claude-sonnet
# Ask: "Plan today's development tasks"

# Development work (auto-escalates to Sonnet if needed)
# Ask: "Implement user authentication with error handling"

# Complex architecture (auto-escalates to Opus if needed)  
# Ask: "Design a scalable microservices architecture"
```

### **💰 Multi-Model Workflow**
```bash
# Start cheap for exploration
claude-budget
# Ask: "Analyze this codebase structure" (DeepSeek - $0.001)

# Switch to Claude for implementation
claude-default  
# Ask: "Implement the planned features" (Claude Sonnet - $0.15)

# Use premium only for complex issues
claude-max
# Ask: "Debug this distributed system race condition" (Claude Opus - $0.75)

# Result: $0.901 instead of $3.00 (70% savings!)
```

---

## 🔄 **Switching Between Configurations**

### **Switch to Claude Enhanced**
```bash
# Backup current settings
cp ~/.claude/settings.json ~/.claude/settings-backup.json

# Activate Claude Enhanced
cp ~/.claude/settings-claude-enhanced.json ~/.claude/settings.json

# Restart Claude Code
```

### **Switch to Multi-Model**
```bash
# Backup current settings  
cp ~/.claude/settings.json ~/.claude/settings-backup.json

# Activate Multi-Model
cp ~/.claude/settings-multimodel.json ~/.claude/settings.json

# Restart Claude Code
```

### **Restore Backup**
```bash
# Restore previous settings
cp ~/.claude/settings-backup.json ~/.claude/settings.json
```

---

## 📊 **Smart Switching Controls**

### **Enable/Disable Smart Switching**

#### **Claude Enhanced**
```bash
# Enable smart switching between Claude models
export CLAUDE_SMART_SWITCH_ENABLED=true

# Disable (manual model selection)
export CLAUDE_SMART_SWITCH_ENABLED=false
```

#### **Multi-Model** 
```bash
# Enable cost-optimized smart switching
export MULTIMODEL_SMART_SWITCH_ENABLED=true

# Disable (manual model selection)
export MULTIMODEL_SMART_SWITCH_ENABLED=false

# Enable Claude fallback for quality
export MULTIMODEL_FALLBACK_TO_CLAUDE=true
```

### **Smart Switching Modes**

#### **Claude Enhanced Modes**
```bash
CLAUDE_SMART_SWITCH_MODE=task-based     # Switch based on task complexity
CLAUDE_SMART_SWITCH_MODE=manual         # No automatic switching
```

#### **Multi-Model Modes**
```bash
MULTIMODEL_SMART_SWITCH_MODE=cost-optimized  # Prioritize cost savings
MULTIMODEL_SMART_SWITCH_MODE=quality-first   # Prioritize quality over cost
MULTIMODEL_SMART_SWITCH_MODE=balanced        # Balance cost and quality
```

---

## 🎯 **Recommendation Matrix**

| Your Priority | Configuration | Smart Switching | Expected Savings | Feature Level |
|---------------|---------------|-----------------|------------------|---------------|
| **Maximum Quality** | Claude Enhanced | `task-based` | 40% vs Opus-only | ✅ Full |
| **Balanced** | Multi-Model | `balanced` | 60% vs Claude-only | ✅🔄⚠️ Mixed |
| **Maximum Savings** | Multi-Model | `cost-optimized` | 90% vs Claude-only | ⚠️✅ Selective |
| **Development Work** | Claude Enhanced | `task-based` | 40% vs Opus-only | ✅ Full |
| **Exploration** | Multi-Model | `cost-optimized` | 90% vs Claude-only | ⚠️ Basic |

## 💡 **Pro Tips**

1. **Start with Claude Enhanced** if you're unsure - you get full features
2. **Switch to Multi-Model** after you understand your usage patterns
3. **Use smart switching** - it learns and optimizes over time
4. **Monitor costs** with `CLAUDE_CODE_COST_TRACKING=1`
5. **Test both configurations** with your typical workflows

**Both configurations are optimized and ready for production use!** 🚀