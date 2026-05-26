#!/bin/bash

# 🚀 Professional GitHub Repository Publisher
# This script sets up and publishes the claude-multimodel-setup repository

set -e

GITHUB_USER="nazmussaqibpiash"
REPO_NAME="claude-multimodel-setup"
REPO_DESCRIPTION="🚀 Cost-effective AI model switching toolkit for Claude Code - Save up to 90% on AI costs with smart model switching"

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║       🚀 Claude Multi-Model Setup - GitHub Publisher 🚀      ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo "⚠️  GitHub CLI (gh) is not installed."
    echo "Install from: https://cli.github.com/"
    echo ""
    echo "Or we'll use git commands instead..."
    USE_GH_CLI=false
else
    USE_GH_CLI=true
fi

# Initialize git repository
echo "📂 Initializing git repository..."
git init

# Add all files
echo "📄 Adding all files..."
git add .

# Create initial commit
echo "💾 Creating initial commit..."
git commit -m "🎉 Initial commit: Claude Multi-Model Setup v1.0.0

- Two optimized configurations (Claude Enhanced & Multi-Model)
- Smart switching with cost optimization
- Cross-platform support (Windows, macOS, Linux)
- Interactive setup wizard
- Comprehensive documentation
- Save up to 90% on AI costs!"

# Create repository on GitHub
if [ "$USE_GH_CLI" = true ]; then
    echo "🌐 Creating GitHub repository using gh CLI..."
    gh repo create "$GITHUB_USER/$REPO_NAME" \
        --public \
        --description "$REPO_DESCRIPTION" \
        --homepage "https://claude-multimodel.dev" \
        --clone=false \
        --license MIT \
        --add-readme=false
else
    echo "📝 Please create the repository manually on GitHub:"
    echo "   1. Go to: https://github.com/new"
    echo "   2. Repository name: $REPO_NAME"
    echo "   3. Description: $REPO_DESCRIPTION"
    echo "   4. Make it PUBLIC"
    echo "   5. Don't initialize with README"
    echo ""
    read -p "Press Enter when you've created the repository..."
fi

# Add remote origin
echo "🔗 Adding remote origin..."
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

# Push to main branch
echo "⬆️  Pushing to GitHub..."
git branch -M main
git push -u origin main

# Add repository topics
if [ "$USE_GH_CLI" = true ]; then
    echo "🏷️  Adding repository topics..."
    gh repo edit "$GITHUB_USER/$REPO_NAME" \
        --add-topic "claude-code" \
        --add-topic "ai" \
        --add-topic "cost-optimization" \
        --add-topic "multi-model" \
        --add-topic "claude" \
        --add-topic "openai" \
        --add-topic "gemini" \
        --add-topic "deepseek" \
        --add-topic "cross-platform" \
        --add-topic "cli-tool" \
        --enable-wiki=false \
        --enable-issues=true \
        --enable-projects=true
fi

# Create first release
echo "🏷️  Creating first release..."
if [ "$USE_GH_CLI" = true ]; then
    gh release create v1.0.0 \
        --title "Claude Multi-Model Setup v1.0.0" \
        --notes "## 🎉 Initial Release

### ✨ Features
- 🧠 **Claude Enhanced Mode**: Smart switching between Claude models
- 💰 **Multi-Model Mode**: Cost-optimized switching across all providers
- 🎯 **Smart Switching**: Automatic model selection based on task complexity
- 🌍 **Cross-Platform**: Works on Windows, macOS, and Linux
- 🚀 **Easy Setup**: Interactive wizard and one-command installation
- 📊 **Cost Tracking**: Monitor and optimize your AI spending

### 💡 Configurations
1. **Claude Enhanced** - For maximum Claude experience (40% savings)
2. **Multi-Model** - For maximum cost savings (60-90% savings)

### 🔧 Installation
\`\`\`bash
curl -sSL https://raw.githubusercontent.com/nazmussaqibpiash/claude-multimodel-setup/main/install.sh | bash
\`\`\`

### 📚 Documentation
- [Setup Guide](https://github.com/nazmussaqibpiash/claude-multimodel-setup/blob/main/SETUP_GUIDE.md)
- [Cost Optimization](https://github.com/nazmussaqibpiash/claude-multimodel-setup/blob/main/docs/COST_OPTIMIZATION.md)
- [Contributing](https://github.com/nazmussaqibpiash/claude-multimodel-setup/blob/main/CONTRIBUTING.md)

**Full Changelog**: https://github.com/nazmussaqibpiash/claude-multimodel-setup/commits/v1.0.0" \
        --latest
else
    echo "📝 Create release manually at:"
    echo "   https://github.com/$GITHUB_USER/$REPO_NAME/releases/new"
fi

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    ✅ SUCCESSFULLY PUBLISHED! ✅             ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "🌐 Repository URL: https://github.com/$GITHUB_USER/$REPO_NAME"
echo "⭐ Don't forget to star your own repository!"
echo ""
echo "📋 Next steps:"
echo "1. Add a professional repository image/logo"
echo "2. Enable GitHub Pages for documentation"
echo "3. Set up GitHub Discussions for community"
echo "4. Configure branch protection rules"
echo "5. Add collaborators if needed"
echo ""
echo "🎯 Promotion tips:"
echo "- Share on Twitter/X with #ClaudeCode #AI #CostOptimization"
echo "- Post on Reddit: r/ClaudeAI, r/LocalLLaMA, r/OpenAI"
echo "- Write a blog post about cost savings"
echo "- Submit to Awesome lists"
echo "- Share in AI/Dev Discord communities"
echo ""
echo "Good luck! 🚀"