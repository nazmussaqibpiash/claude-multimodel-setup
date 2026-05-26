# 🚀 Claude Code Multi-Model Interactive Setup (Windows PowerShell)
# Interactive installer for Windows

param(
    [string]$Command = ""
)

# Set error handling
$ErrorActionPreference = "Stop"

# Configuration
$ClaudeDir = "$env:USERPROFILE\.claude"
$BackupDir = "$ClaudeDir\backups"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# Print banner
function Print-Banner {
    Write-Host ""
    Write-Host "╔═══════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                    🚀 CLAUDE MULTI-MODEL SETUP 🚀                    ║" -ForegroundColor Cyan
    Write-Host "║                                                                   ║" -ForegroundColor Cyan
    Write-Host "║              Save up to 90% on AI costs with smart               ║" -ForegroundColor Cyan
    Write-Host "║              model switching across all providers!               ║" -ForegroundColor Cyan
    Write-Host "╚═══════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
}

# Print section header
function Print-Header($message) {
    Write-Host ""
    Write-Host "▶ $message" -ForegroundColor Blue
    Write-Host ("-" * $message.Length) -ForegroundColor Blue
}

# Print success message
function Print-Success($message) {
    Write-Host "✅ $message" -ForegroundColor Green
}

# Print warning message
function Print-Warning($message) {
    Write-Host "⚠️ $message" -ForegroundColor Yellow
}

# Print error message
function Print-Error($message) {
    Write-Host "❌ $message" -ForegroundColor Red
}

# Print info message
function Print-Info($message) {
    Write-Host "ℹ️  $message" -ForegroundColor Cyan
}

# Check if Claude Code is installed
function Test-ClaudeInstallation {
    try {
        $null = Get-Command claude -ErrorAction Stop
        Print-Success "Claude Code CLI detected"
        return $true
    } catch {
        Print-Error "Claude Code CLI not found in PATH"
        Print-Info "Please install Claude Code first: https://claude.com/code"
        return $false
    }
}

# Create necessary directories
function Initialize-Directories {
    Print-Header "Setting up directories"

    if (!(Test-Path $ClaudeDir)) {
        New-Item -ItemType Directory -Path $ClaudeDir -Force | Out-Null
    }
    if (!(Test-Path $BackupDir)) {
        New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null
    }

    Print-Success "Directories created"
}

# Backup existing settings
function Backup-Settings {
    Print-Header "Backing up existing settings"

    $settingsPath = "$ClaudeDir\settings.json"

    if (Test-Path $settingsPath) {
        $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
        $backupFile = "$BackupDir\settings-$timestamp.json"
        Copy-Item $settingsPath $backupFile
        Print-Success "Settings backed up to: settings-$timestamp.json"
    } else {
        Print-Info "No existing settings.json found (first time setup)"
    }
}

# Install settings template
function Install-Settings {
    Print-Header "Installing multi-model settings"

    $settingsSource = "$ScriptDir\settings\settings-template.json"

    if (!(Test-Path $settingsSource)) {
        Print-Error "Settings template not found: $settingsSource"
        return $false
    }

    Copy-Item $settingsSource "$ClaudeDir\settings.json"
    Print-Success "Multi-model settings installed"
    Print-Warning "Remember to add your API keys to the settings!"
    return $true
}

# Install Windows scripts
function Install-Scripts {
    Print-Header "Installing Windows scripts"

    $scriptSource = "$ScriptDir\scripts\windows"

    if (!(Test-Path $scriptSource)) {
        Print-Error "Windows scripts not found: $scriptSource"
        return $false
    }

    # Copy all scripts to Claude directory
    Get-ChildItem "$scriptSource\*" | Copy-Item -Destination $ClaudeDir -Force

    Print-Success "Windows scripts installed"
    return $true
}

# Add to PATH
function Add-ToPath {
    Print-Header "Setting up PATH"

    $userPath = [Environment]::GetEnvironmentVariable("Path", "User")

    if ($userPath -like "*$ClaudeDir*") {
        Print-Success "Claude directory already in PATH"
        return
    }

    try {
        [Environment]::SetEnvironmentVariable("Path", "$userPath;$ClaudeDir", "User")
        Print-Success "Added Claude directory to PATH"
        Print-Info "Restart your terminal or PowerShell session to use new PATH"
    } catch {
        Print-Warning "Could not modify PATH automatically. Please add manually:"
        Print-Info "Add this to your PATH: $ClaudeDir"
    }
}

# Test model connectivity
function Test-Connectivity {
    Print-Header "Testing model connectivity"

    Print-Info "Testing Vercel AI Gateway connection..."

    try {
        $response = Invoke-RestMethod -Uri "https://ai-gateway.vercel.sh/v1/models" -TimeoutSec 10 -ErrorAction Stop
        if ($response) {
            Print-Success "Vercel AI Gateway accessible"
        }
    } catch {
        Print-Warning "Vercel AI Gateway connection issue (check your internet)"
    }
}

# Show usage instructions
function Show-Usage {
    Print-Header "Setup Complete! ✅"

    Write-Host ""
    Write-Host "╔══════════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                         🎯 NEXT STEPS                               ║" -ForegroundColor Green
    Write-Host "╚══════════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""

    Write-Host "1. Add your API keys:" -ForegroundColor Yellow
    Write-Host "   Edit: $ClaudeDir\settings.json"
    Write-Host "   Add your Vercel API key to ANTHROPIC_AUTH_TOKEN"
    Write-Host ""

    Write-Host "2. Test the setup:" -ForegroundColor Yellow
    Write-Host "   claude-test.bat     # Test connectivity" -ForegroundColor Cyan
    Write-Host "   claude-models.bat   # List available models" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "3. Start using different models:" -ForegroundColor Yellow
    Write-Host "   claude-budget.bat   # 💰 Ultra cheap (DeepSeek)" -ForegroundColor Magenta
    Write-Host "   claude-gpt.bat      # 🤖 OpenAI GPT-4o" -ForegroundColor Blue
    Write-Host "   claude-gemini.bat   # 🔮 Google Gemini" -ForegroundColor Green
    Write-Host "   claude-default.bat  # 🧠 Claude Sonnet" -ForegroundColor Cyan
    Write-Host "   claude-max.bat      # 🚀 Claude Opus" -ForegroundColor Red
    Write-Host ""

    Write-Host "4. Cost optimization tips:" -ForegroundColor Yellow
    Write-Host "   • Start with claude-budget for exploration"
    Write-Host "   • Use claude-default for development work"
    Write-Host "   • Save claude-max for complex problems"
    Write-Host "   • Mix models to save 60-70% on costs!"
    Write-Host ""

    Write-Host "💡 Pro tip: Run 'claude-help.bat' anytime for quick reference!" -ForegroundColor Green
}

# Interactive menu
function Show-InteractiveMenu {
    while ($true) {
        Write-Host ""
        Write-Host "🎮 What would you like to do?" -ForegroundColor Cyan
        Write-Host "1) ✨ Full setup (recommended)"
        Write-Host "2) ✅ Install settings only"
        Write-Host "3) 🤖 Install scripts only"
        Write-Host "4) 🧪 Test current setup"
        Write-Host "5) 🔄 Restore from backup"
        Write-Host "6) ℹ️  Show usage instructions"
        Write-Host "7) 🚪 Exit"
        Write-Host ""

        $choice = Read-Host "Enter your choice (1-7)"

        switch ($choice) {
            "1" {
                Print-Info "Running full setup..."
                Initialize-Directories
                Backup-Settings
                if (Install-Settings) {
                    if (Install-Scripts) {
                        Add-ToPath
                        Test-Connectivity
                        Show-Usage
                        break
                    }
                }
            }
            "2" {
                Initialize-Directories
                Backup-Settings
                Install-Settings
                Print-Success "Settings installed!"
            }
            "3" {
                Initialize-Directories
                Install-Scripts
                Add-ToPath
                Print-Success "Scripts installed!"
            }
            "4" {
                Test-Connectivity
                Test-ClaudeInstallation
            }
            "5" {
                Restore-FromBackup
            }
            "6" {
                Show-Usage
            }
            "7" {
                Print-Info "Goodbye! 👋"
                exit 0
            }
            default {
                Print-Error "Invalid choice. Please enter 1-7."
            }
        }
    }
}

# Restore from backup
function Restore-FromBackup {
    Print-Header "Restore from backup"

    if (!(Test-Path $BackupDir) -or ((Get-ChildItem $BackupDir -Filter "*.json" -ErrorAction SilentlyContinue).Count -eq 0)) {
        Print-Error "No backups found in $BackupDir"
        return
    }

    Write-Host "Available backups:"
    $backups = Get-ChildItem $BackupDir -Filter "*.json" | Sort-Object LastWriteTime -Descending

    for ($i = 0; $i -lt $backups.Count; $i++) {
        $backup = $backups[$i]
        Write-Host "$($i + 1)) $($backup.Name) ($(($backup.LastWriteTime).ToString('yyyy-MM-dd HH:mm:ss')))"
    }

    $backupNum = Read-Host "Enter backup number to restore (or 0 to cancel)"

    if ($backupNum -eq "0") {
        Print-Info "Restore cancelled"
        return
    }

    try {
        $selectedIndex = [int]$backupNum - 1
        if ($selectedIndex -ge 0 -and $selectedIndex -lt $backups.Count) {
            $selectedBackup = $backups[$selectedIndex]
            Copy-Item $selectedBackup.FullName "$ClaudeDir\settings.json"
            Print-Success "Settings restored from $($selectedBackup.Name)"
        } else {
            Print-Error "Invalid backup selection"
        }
    } catch {
        Print-Error "Invalid backup number"
    }
}

# Main execution
function Main {
    Print-Banner

    # Check prerequisites
    if (!(Test-ClaudeInstallation)) {
        exit 1
    }

    Print-Success "Detected platform: Windows"

    # Check for command line arguments
    if ([string]::IsNullOrEmpty($Command)) {
        # Interactive mode
        Show-InteractiveMenu
    } else {
        # Command line mode
        switch ($Command.ToLower()) {
            "install" {
                Initialize-Directories
                Backup-Settings
                if (Install-Settings) {
                    if (Install-Scripts) {
                        Add-ToPath
                        Test-Connectivity
                        Show-Usage
                    }
                }
            }
            "setup" {
                Initialize-Directories
                Backup-Settings
                if (Install-Settings) {
                    if (Install-Scripts) {
                        Add-ToPath
                        Test-Connectivity
                        Show-Usage
                    }
                }
            }
            "test" {
                Test-Connectivity
                Test-ClaudeInstallation
            }
            "restore" {
                Restore-FromBackup
            }
            "help" {
                Write-Host "Usage: .\setup.ps1 [install|test|restore|help]"
                Write-Host ""
                Write-Host "Commands:"
                Write-Host "  install   - Full setup (default interactive)"
                Write-Host "  test      - Test connectivity and Claude installation"
                Write-Host "  restore   - Restore from backup"
                Write-Host "  help      - Show this help"
                Write-Host ""
                Write-Host "Run without arguments for interactive mode"
            }
            default {
                Print-Error "Unknown command: $Command"
                Write-Host "Run '.\setup.ps1 help' for usage information"
                exit 1
            }
        }
    }
}

# Run main function
Main