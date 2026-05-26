#!/bin/bash
# 🚀 Claude Code Multi-Model One-Command Installer
# Usage: curl -sSL https://raw.githubusercontent.com/your-repo/claude-multimodel-setup/main/install.sh | bash

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Configuration
REPO_URL="https://github.com/nazmussaqibpiash/claude-multimodel-setup"
RAW_URL="https://raw.githubusercontent.com/nazmussaqibpiash/claude-multimodel-setup/main"
CLAUDE_DIR="$HOME/.claude"
TEMP_DIR="/tmp/claude-multimodel-setup"

print_banner() {
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════════════════════════════════╗"
    echo "║                 🚀 CLAUDE MULTI-MODEL INSTALLER 🚀               ║"
    echo "║                                                                   ║"
    echo "║           One-command setup for cost-effective AI                ║"
    echo "║                    Save up to 90% on costs!                      ║"
    echo "╚═══════════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

print_info() {
    echo -e "${CYAN}ℹ️  $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

detect_platform() {
    case "$(uname -s)" in
        Darwin*)    echo "macos";;
        Linux*)     echo "linux";;
        *)          echo "unknown";;
    esac
}

check_dependencies() {
    local missing_deps=()

    if ! command -v curl &> /dev/null; then
        missing_deps+=("curl")
    fi

    if ! command -v claude &> /dev/null; then
        print_error "Claude Code CLI not found!"
        print_info "Please install Claude Code first: https://claude.com/code"
        exit 1
    fi

    if [ ${#missing_deps[@]} -ne 0 ]; then
        print_error "Missing dependencies: ${missing_deps[*]}"
        print_info "Please install the missing dependencies and try again"
        exit 1
    fi
}

download_file() {
    local url="$1"
    local output="$2"
    local description="$3"

    if curl -sSL "$url" -o "$output"; then
        print_success "Downloaded $description"
        return 0
    else
        print_error "Failed to download $description from $url"
        return 1
    fi
}

install_settings() {
    print_info "Installing settings template..."

    local settings_url="$RAW_URL/settings/settings-template.json"
    local settings_file="$CLAUDE_DIR/settings.json"

    # Backup existing settings
    if [ -f "$settings_file" ]; then
        local backup_file="$CLAUDE_DIR/settings-backup-$(date +%Y%m%d-%H%M%S).json"
        cp "$settings_file" "$backup_file"
        print_success "Backed up existing settings to $(basename "$backup_file")"
    fi

    if download_file "$settings_url" "$settings_file" "settings template"; then
        print_success "Settings template installed"
        print_warning "Remember to add your Vercel API key to $settings_file"
        return 0
    else
        return 1
    fi
}

install_scripts() {
    local platform="$1"
    print_info "Installing $platform scripts..."

    local scripts=(
        "claude-budget"
        "claude-gpt"
        "claude-gemini"
        "claude-default"
        "claude-max"
        "claude-help"
    )

    local failed_scripts=()

    for script in "${scripts[@]}"; do
        local script_url="$RAW_URL/scripts/$platform/$script"
        local script_file="$CLAUDE_DIR/$script"

        if download_file "$script_url" "$script_file" "$script"; then
            chmod +x "$script_file"
        else
            failed_scripts+=("$script")
        fi
    done

    if [ ${#failed_scripts[@]} -eq 0 ]; then
        print_success "All scripts installed successfully"
        return 0
    else
        print_error "Failed to install some scripts: ${failed_scripts[*]}"
        return 1
    fi
}

setup_path() {
    print_info "Setting up PATH..."

    # Check if already in PATH
    if echo "$PATH" | grep -q "$CLAUDE_DIR"; then
        print_success "Claude directory already in PATH"
        return 0
    fi

    # Detect shell and add to appropriate config file
    local shell_config=""
    case "$SHELL" in
        */zsh)  shell_config="$HOME/.zshrc";;
        */bash) shell_config="$HOME/.bashrc";;
        */fish) shell_config="$HOME/.config/fish/config.fish"; return 0;;  # Fish syntax different
        *)      shell_config="$HOME/.profile";;
    esac

    echo "export PATH=\"\$PATH:$CLAUDE_DIR\"" >> "$shell_config"
    print_success "Added Claude directory to PATH in $shell_config"
    print_info "Restart your terminal or run: source $shell_config"
}

test_installation() {
    print_info "Testing installation..."

    # Test Vercel connectivity
    if curl -s --max-time 10 "https://ai-gateway.vercel.sh/v1/models" | head -1 | grep -q "{"; then
        print_success "Vercel AI Gateway accessible"
    else
        print_warning "Vercel AI Gateway connection issue (check your internet)"
    fi

    # Test scripts
    local test_scripts=("claude-budget" "claude-gpt" "claude-default")
    for script in "${test_scripts[@]}"; do
        if [ -x "$CLAUDE_DIR/$script" ]; then
            print_success "$script installed and executable"
        else
            print_error "$script not found or not executable"
        fi
    done
}

show_next_steps() {
    echo -e "\n${GREEN}╔══════════════════════════════════════════════════════════════════════╗"
    echo "║                         🎉 INSTALLATION COMPLETE! 🎉               ║"
    echo "╚══════════════════════════════════════════════════════════════════════╝${NC}"

    echo -e "\n${YELLOW}🎯 NEXT STEPS:${NC}"
    echo ""
    echo "1. Add your Vercel API key:"
    echo "   Edit: $CLAUDE_DIR/settings.json"
    echo "   Set: ANTHROPIC_AUTH_TOKEN with your Vercel API key"
    echo ""
    echo "2. Restart your terminal or run:"
    echo "   ${CYAN}source ~/.bashrc${NC}  # or ~/.zshrc"
    echo ""
    echo "3. Test your setup:"
    echo "   ${CYAN}claude-help${NC}      # Show help"
    echo "   ${CYAN}claude-budget${NC}    # Try ultra-cheap DeepSeek"
    echo "   ${CYAN}claude-default${NC}   # Use Claude Sonnet"
    echo ""
    echo "4. Start saving money:"
    echo "   💰 Use ${CYAN}claude-budget${NC} for exploration (90% savings!)"
    echo "   🧠 Use ${CYAN}claude-default${NC} for development work"
    echo "   🚀 Use ${CYAN}claude-max${NC} for complex problems only"
    echo ""
    echo "📚 Documentation: $REPO_URL"
    echo "🎮 Quick help anytime: ${CYAN}claude-help${NC}"
}

main() {
    print_banner

    # Detect platform
    local platform=$(detect_platform)
    if [ "$platform" = "unknown" ]; then
        print_error "Unsupported platform. This installer supports macOS and Linux only."
        print_info "For Windows, download and run: setup.ps1 or setup.bat"
        exit 1
    fi

    print_success "Detected platform: $platform"

    # Check dependencies
    check_dependencies

    # Create directories
    mkdir -p "$CLAUDE_DIR"
    mkdir -p "$CLAUDE_DIR/backups"

    # Install components
    if install_settings && install_scripts "$platform"; then
        setup_path
        test_installation
        show_next_steps
        print_success "Setup completed successfully! 🚀"
    else
        print_error "Installation failed. Please check the errors above and try again."
        exit 1
    fi
}

# Run installer
main "$@"