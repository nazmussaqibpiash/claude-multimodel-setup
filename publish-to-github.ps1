# 🚀 Professional GitHub Repository Publisher (Windows PowerShell)
# This script sets up and publishes the claude-multimodel-setup repository

$ErrorActionPreference = "Stop"

$GITHUB_USER = "nazmussaqibpiash"
$REPO_NAME = "claude-multimodel-setup"
$REPO_DESCRIPTION = "🚀 Cost-effective AI model switching toolkit for Claude Code - Save up to 90% on AI costs with smart model switching"

Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║       🚀 Claude Multi-Model Setup - GitHub Publisher 🚀      ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
try {
    $null = git --version
    Write-Host "✅ Git is installed" -ForegroundColor Green
} catch {
    Write-Host "❌ Git is not installed. Please install git first." -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# Check if gh CLI is installed
$USE_GH_CLI = $false
try {
    $null = gh --version
    $USE_GH_CLI = $true
    Write-Host "✅ GitHub CLI is installed" -ForegroundColor Green
} catch {
    Write-Host "⚠️  GitHub CLI (gh) is not installed." -ForegroundColor Yellow
    Write-Host "Install from: https://cli.github.com/" -ForegroundColor Yellow
    Write-Host "Or we'll provide manual instructions..." -ForegroundColor Yellow
}

# Initialize git repository
Write-Host "`n📂 Initializing git repository..." -ForegroundColor Cyan
git init

# Configure git if needed
$gitUser = git config user.name 2>$null
$gitEmail = git config user.email 2>$null

if ([string]::IsNullOrEmpty($gitUser) -or [string]::IsNullOrEmpty($gitEmail)) {
    Write-Host "⚙️  Configuring git user..." -ForegroundColor Yellow
    git config user.name "Nazmus"
    git config user.email "nazmus@example.com"  # Replace with your email
}

# Add all files
Write-Host "📄 Adding all files..." -ForegroundColor Cyan
git add .

# Create initial commit
Write-Host "💾 Creating initial commit..." -ForegroundColor Cyan
$commitMessage = @"
🎉 Initial commit: Claude Multi-Model Setup v1.0.0

- Two optimized configurations (Claude Enhanced & Multi-Model)
- Smart switching with cost optimization
- Cross-platform support (Windows, macOS, Linux)
- Interactive setup wizard
- Comprehensive documentation
- Save up to 90% on AI costs!
"@

git commit -m $commitMessage

# Create repository on GitHub
if ($USE_GH_CLI) {
    Write-Host "`n🌐 Creating GitHub repository using gh CLI..." -ForegroundColor Cyan
    gh repo create "$GITHUB_USER/$REPO_NAME" `
        --public `
        --description "$REPO_DESCRIPTION" `
        --homepage "https://claude-multimodel.dev" `
        --clone=false `
        --license MIT `
        --add-readme=false
} else {
    Write-Host "`n📝 Please create the repository manually on GitHub:" -ForegroundColor Yellow
    Write-Host "   1. Open: https://github.com/new" -ForegroundColor White
    Write-Host "   2. Repository name: $REPO_NAME" -ForegroundColor White
    Write-Host "   3. Description: $REPO_DESCRIPTION" -ForegroundColor White
    Write-Host "   4. Make it PUBLIC" -ForegroundColor Green
    Write-Host "   5. Don't initialize with README" -ForegroundColor Red
    Write-Host ""
    Read-Host "Press Enter when you've created the repository"
}

# Add remote origin
Write-Host "`n🔗 Adding remote origin..." -ForegroundColor Cyan
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

# Push to main branch
Write-Host "⬆️  Pushing to GitHub..." -ForegroundColor Cyan
git branch -M main
git push -u origin main

# Add repository topics
if ($USE_GH_CLI) {
    Write-Host "`n🏷️  Adding repository topics..." -ForegroundColor Cyan
    $topics = @(
        "claude-code",
        "ai",
        "cost-optimization",
        "multi-model",
        "claude",
        "openai",
        "gemini",
        "deepseek",
        "cross-platform",
        "cli-tool"
    )

    foreach ($topic in $topics) {
        gh repo edit "$GITHUB_USER/$REPO_NAME" --add-topic $topic
    }

    gh repo edit "$GITHUB_USER/$REPO_NAME" `
        --enable-wiki=false `
        --enable-issues=true `
        --enable-projects=true
}

# Create release notes
$releaseNotes = @"
## 🎉 Initial Release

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
```bash
curl -sSL https://raw.githubusercontent.com/nazmussaqibpiash/claude-multimodel-setup/main/install.sh | bash
```

### 📚 Documentation
- [Setup Guide](https://github.com/nazmussaqibpiash/claude-multimodel-setup/blob/main/SETUP_GUIDE.md)
- [Cost Optimization](https://github.com/nazmussaqibpiash/claude-multimodel-setup/blob/main/docs/COST_OPTIMIZATION.md)
- [Contributing](https://github.com/nazmussaqibpiash/claude-multimodel-setup/blob/main/CONTRIBUTING.md)

**Full Changelog**: https://github.com/nazmussaqibpiash/claude-multimodel-setup/commits/v1.0.0
"@

# Create first release
if ($USE_GH_CLI) {
    Write-Host "`n🏷️  Creating first release..." -ForegroundColor Cyan
    gh release create v1.0.0 `
        --title "Claude Multi-Model Setup v1.0.0" `
        --notes $releaseNotes `
        --latest
} else {
    Write-Host "`n📝 Create release manually at:" -ForegroundColor Yellow
    Write-Host "   https://github.com/$GITHUB_USER/$REPO_NAME/releases/new" -ForegroundColor White

    # Save release notes to file for easy copy/paste
    $releaseNotes | Out-File -FilePath "RELEASE_NOTES_v1.0.0.md"
    Write-Host "   Release notes saved to: RELEASE_NOTES_v1.0.0.md" -ForegroundColor Green
}

Write-Host ""
Write-Host "╔══════════════════════════════════════════════════════════════╗" -ForegroundColor Green
Write-Host "║                    ✅ SUCCESSFULLY PUBLISHED! ✅             ║" -ForegroundColor Green
Write-Host "╚══════════════════════════════════════════════════════════════╝" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Repository URL: https://github.com/$GITHUB_USER/$REPO_NAME" -ForegroundColor Cyan
Write-Host "⭐ Don't forget to star your own repository!" -ForegroundColor Yellow
Write-Host ""
Write-Host "📋 Next steps:" -ForegroundColor White
Write-Host "1. Add a professional repository image/logo" -ForegroundColor Gray
Write-Host "2. Enable GitHub Pages for documentation" -ForegroundColor Gray
Write-Host "3. Set up GitHub Discussions for community" -ForegroundColor Gray
Write-Host "4. Configure branch protection rules" -ForegroundColor Gray
Write-Host "5. Add collaborators if needed" -ForegroundColor Gray
Write-Host ""
Write-Host "🎯 Promotion tips:" -ForegroundColor White
Write-Host "- Share on Twitter/X with #ClaudeCode #AI #CostOptimization" -ForegroundColor Gray
Write-Host "- Post on Reddit: r/ClaudeAI, r/LocalLLaMA, r/OpenAI" -ForegroundColor Gray
Write-Host "- Write a blog post about cost savings" -ForegroundColor Gray
Write-Host "- Submit to Awesome lists" -ForegroundColor Gray
Write-Host "- Share in AI/Dev Discord communities" -ForegroundColor Gray
Write-Host ""
Write-Host "Good luck! 🚀" -ForegroundColor Green