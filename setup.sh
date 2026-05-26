#!/bin/bash

# 🚀 Claude Code Multi-Model Interactive Setup
# Cross-platform installer for macOS and Linux

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Emojis
ROCKET="🚀"
CHECK="✅"
WARNING="⚠️"
ERROR="❌"
MONEY="💰"
ROBOT="🤖"
BRAIN="🧠"
SPARKLE="✨"

# Configuration
CLAUDE_DIR="$HOME/.claude"
BACKUP_DIR="$CLAUDE_DIR/backups"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Print banner
print_banner() {
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════════════════════════════════╗"
    echo "║                    ${ROCKET} CLAUDE MULTI-MODEL SETUP ${ROCKET}                    ║"
    echo "║                                                                   ║"
    echo "║              Save up to 90% on AI costs with smart               ║"
    echo "║              model switching across all providers!               ║"
    echo "╚═══════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Print section header
print_header() {
    echo -e "\n${BLUE}▶ $1${NC}"
    echo -e "${BLUE}$(printf '─%.0s' $(seq 1 ${#1}))${NC}"
}

# Print success message
print_success() {
    echo -e "${GREEN}${CHECK} $1${NC}"
}

# Print warning message
print_warning() {
    echo -e "${YELLOW}${WARNING} $1${NC}"
}

# Print error message
print_error() {
    echo -e "${RED}${ERROR} $1${NC}"
}

# Print info message
print_info() {
    echo -e "${CYAN}ℹ️  $1${NC}"
}

# Detect platform
detect_platform() {
    case "$(uname -s)" in
        Darwin*)    echo "macos";;
        Linux*)     echo "linux";;
        *)          echo "unknown";;
    esac
}

# Check if Claude Code is installed
check_claude_installation() {
    if command -v claude &> /dev/null; then
        print_success "Claude Code CLI detected"
        return 0
    else
        print_error "Claude Code CLI not found in PATH"
        print_info "Please install Claude Code first: https://claude.com/code"
        return 1
    fi
}

# Create necessary directories
setup_directories() {
    print_header "Setting up directories"

    mkdir -p "$CLAUDE_DIR"
    mkdir -p "$BACKUP_DIR"

    print_success "Directories created"
}

# Backup existing settings
backup_settings() {
    print_header "Backing up existing settings"

    if [ -f "$CLAUDE_DIR/settings.json" ]; then
        local backup_file="$BACKUP_DIR/settings-$(date +%Y%m%d-%H%M%S).json"
        cp "$CLAUDE_DIR/settings.json" "$backup_file"
        print_success "Settings backed up to: $(basename "$backup_file")"
    else
        print_info "No existing settings.json found (first time setup)"
    fi
}

# Copy settings template
install_settings() {
    print_header "Installing multi-model settings"

    local settings_source="$SCRIPT_DIR/settings/settings-template.json"

    if [ ! -f "$settings_source" ]; then
        print_error "Settings template not found: $settings_source"
        return 1
    fi

    cp "$settings_source" "$CLAUDE_DIR/settings.json"
    print_success "Multi-model settings installed"
    print_warning "Remember to add your API keys to the settings!"
}

# Install platform-specific scripts
install_scripts() {
    local platform=$(detect_platform)
    print_header "Installing scripts for $platform"

    local script_source="$SCRIPT_DIR/scripts/$platform"

    if [ ! -d "$script_source" ]; then
        print_error "Platform scripts not found: $script_source"
        return 1
    fi

    # Copy all scripts to Claude directory
    cp "$script_source"/* "$CLAUDE_DIR/" 2>/dev/null || true

    # Make scripts executable
    chmod +x "$CLAUDE_DIR"/*.sh 2>/dev/null || true

    print_success "Platform scripts installed"
}

# Add to PATH
setup_path() {
    print_header "Setting up PATH"

    local shell_config=""

    # Detect shell
    case "$SHELL" in
        */zsh)  shell_config="$HOME/.zshrc";;
        */bash) shell_config="$HOME/.bashrc";;
        */fish) shell_config="$HOME/.config/fish/config.fish";;
        *)      shell_config="$HOME/.profile";;
    esac

    # Check if already in PATH
    if echo "$PATH" | grep -q "$CLAUDE_DIR"; then
        print_success "Claude directory already in PATH"
        return 0
    fi

    # Add to shell config
    echo "export PATH=\"\$PATH:$CLAUDE_DIR\"" >> "$shell_config"
    print_success "Added Claude directory to PATH in $shell_config"
    print_info "Restart your terminal or run: source $shell_config"
}

# Test model connectivity
test_connectivity() {
    print_header "Testing model connectivity"

    print_info "Testing Vercel AI Gateway connection..."

    if curl -s --max-time 10 "https://ai-gateway.vercel.sh/v1/models" | head -1 | grep -q "{"; then
        print_success "Vercel AI Gateway accessible"
    else
        print_warning "Vercel AI Gateway connection issue (check your internet)"
    fi
}

# Show usage instructions
show_usage() {
    print_header "Setup Complete! ${CHECK}"

    echo -e "${GREEN}"
    echo "╔══════════════════════════════════════════════════════════════════════╗"
    echo "║                         🎯 NEXT STEPS                               ║"
    echo "╚══════════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"

    echo -e "${YELLOW}1. Add your API keys:${NC}"
    echo "   Edit: $CLAUDE_DIR/settings.json"
    echo "   Add your Vercel API key to ANTHROPIC_AUTH_TOKEN"
    echo ""

    echo -e "${YELLOW}2. Test the setup:${NC}"
    echo "   ${CYAN}claude-test${NC}     # Test connectivity"
    echo "   ${CYAN}claude-models${NC}   # List available models"
    echo ""

    echo -e "${YELLOW}3. Start using different models:${NC}"
    echo "   ${PURPLE}claude-budget${NC}   # ${MONEY} Ultra cheap (DeepSeek)"
    echo "   ${BLUE}claude-gpt${NC}      # ${ROBOT} OpenAI GPT-4o"
    echo "   ${GREEN}claude-gemini${NC}   # 🔮 Google Gemini"
    echo "   ${CYAN}claude-default${NC}  # ${BRAIN} Claude Sonnet"
    echo "   ${RED}claude-max${NC}      # ${ROCKET} Claude Opus"
    echo ""

    echo -e "${YELLOW}4. Cost optimization tips:${NC}"
    echo "   • Start with claude-budget for exploration"
    echo "   • Use claude-default for development work"
    echo "   • Save claude-max for complex problems"
    echo "   • Mix models to save 60-70% on costs!"
    echo ""

    echo -e "${GREEN}💡 Pro tip: Run 'claude-help' anytime for quick reference!${NC}"
}

# Interactive menu
interactive_menu() {
    while true; do
        echo -e "\n${CYAN}🎮 What would you like to do?${NC}"
        echo "1) ${SPARKLE} Full setup (recommended)"
        echo "2) ${CHECK} Install settings only"
        echo "3) ${ROBOT} Install scripts only"
        echo "4) 🧪 Test current setup"
        echo "5) 🔄 Restore from backup"
        echo "6) ℹ️  Show usage instructions"
        echo "7) 🚪 Exit"
        echo ""

        read -p "Enter your choice (1-7): " choice

        case $choice in
            1)
                print_info "Running full setup..."
                setup_directories
                backup_settings
                install_settings
                install_scripts
                setup_path
                test_connectivity
                show_usage
                break
                ;;
            2)
                setup_directories
                backup_settings
                install_settings
                print_success "Settings installed!"
                ;;
            3)
                setup_directories
                install_scripts
                setup_path
                print_success "Scripts installed!"
                ;;
            4)
                test_connectivity
                check_claude_installation
                ;;
            5)
                restore_from_backup
                ;;
            6)
                show_usage
                ;;
            7)
                print_info "Goodbye! 👋"
                exit 0
                ;;
            *)
                print_error "Invalid choice. Please enter 1-7."
                ;;
        esac
    done
}

# Restore from backup
restore_from_backup() {
    print_header "Restore from backup"

    if [ ! -d "$BACKUP_DIR" ] || [ -z "$(ls -A "$BACKUP_DIR" 2>/dev/null)" ]; then
        print_error "No backups found in $BACKUP_DIR"
        return 1
    fi

    echo "Available backups:"
    ls -la "$BACKUP_DIR"/*.json 2>/dev/null | awk '{print $9, $6, $7, $8}' | nl

    read -p "Enter backup number to restore (or 0 to cancel): " backup_num

    if [ "$backup_num" = "0" ]; then
        print_info "Restore cancelled"
        return 0
    fi

    local backup_file=$(ls "$BACKUP_DIR"/*.json 2>/dev/null | sed -n "${backup_num}p")

    if [ -n "$backup_file" ] && [ -f "$backup_file" ]; then
        cp "$backup_file" "$CLAUDE_DIR/settings.json"
        print_success "Settings restored from $(basename "$backup_file")"
    else
        print_error "Invalid backup selection"
    fi
}

# Main execution
main() {
    print_banner

    # Check prerequisites
    if ! check_claude_installation; then
        exit 1
    fi

    local platform=$(detect_platform)

    if [ "$platform" = "unknown" ]; then
        print_error "Unsupported platform. This script supports macOS and Linux only."
        print_info "For Windows, use setup.ps1 or setup.bat"
        exit 1
    fi

    print_success "Detected platform: $platform"

    # Check for command line arguments
    if [ $# -eq 0 ]; then
        # Interactive mode
        interactive_menu
    else
        # Command line mode
        case "$1" in
            install|setup)
                setup_directories
                backup_settings
                install_settings
                install_scripts
                setup_path
                test_connectivity
                show_usage
                ;;
            test)
                test_connectivity
                check_claude_installation
                ;;
            restore)
                restore_from_backup
                ;;
            help|--help|-h)
                echo "Usage: $0 [install|test|restore|help]"
                echo ""
                echo "Commands:"
                echo "  install   - Full setup (default interactive)"
                echo "  test      - Test connectivity and Claude installation"
                echo "  restore   - Restore from backup"
                echo "  help      - Show this help"
                echo ""
                echo "Run without arguments for interactive mode"
                ;;
            *)
                print_error "Unknown command: $1"
                echo "Run '$0 help' for usage information"
                exit 1
                ;;
        esac
    fi
}

# Run main function with all arguments
main "$@"