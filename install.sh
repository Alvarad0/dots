#!/bin/bash

# Dotfiles Installation Script
# This script creates symlinks from your home directory to the dotfiles in this repo

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing dotfiles from: $DOTFILES_DIR"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to create symlink with backup
create_symlink() {
    local source="$1"
    local target="$2"
    local target_dir="$(dirname "$target")"

    # Create parent directory if it doesn't exist
    if [ ! -d "$target_dir" ]; then
        echo -e "${YELLOW}Creating directory: $target_dir${NC}"
        mkdir -p "$target_dir"
    fi

    # If target exists and is not a symlink, back it up
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        local backup="${target}.backup.$(date +%Y%m%d_%H%M%S)"
        echo -e "${YELLOW}Backing up existing file: $target -> $backup${NC}"
        mv "$target" "$backup"
    fi

    # Remove existing symlink if it exists
    if [ -L "$target" ]; then
        rm "$target"
    fi

    # Create the symlink
    ln -s "$source" "$target"
    echo -e "${GREEN}Linked: $target -> $source${NC}"
}

echo "================================================"
echo "Creating symlinks..."
echo "================================================"
echo ""

# ZSH
create_symlink "$DOTFILES_DIR/shell/.zshrc" "$HOME/.zshrc"

# TMUX
create_symlink "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"

# NVIM (entire lua directory and individual files)
create_symlink "$DOTFILES_DIR/nvim/init.lua" "$HOME/.config/nvim/init.lua"
create_symlink "$DOTFILES_DIR/nvim/lazy-lock.json" "$HOME/.config/nvim/lazy-lock.json"
create_symlink "$DOTFILES_DIR/nvim/lua" "$HOME/.config/nvim/lua"

# OpenCode
create_symlink "$DOTFILES_DIR/opencode/opencode.json" "$HOME/.config/opencode/opencode.json"

# WezTerm - Check if running on WSL
if grep -qi microsoft /proc/version 2>/dev/null; then
    # WSL detected - link to Windows user directory
    WIN_USER=$(cmd.exe /c "echo %USERNAME%" 2>/dev/null | tr -d '\r')
    WEZTERM_TARGET="/mnt/c/Users/$WIN_USER/.wezterm.lua"
    create_symlink "$DOTFILES_DIR/wezterm/.wezterm.lua" "$WEZTERM_TARGET"
else
    # Native Linux
    create_symlink "$DOTFILES_DIR/wezterm/.wezterm.lua" "$HOME/.wezterm.lua"
fi

echo ""
echo "================================================"
echo -e "${GREEN}Dotfiles installation complete!${NC}"
echo "================================================"
echo ""
echo "You may need to:"
echo "  - Restart your shell or run: source ~/.zshrc"
echo "  - Restart tmux"
echo "  - Restart WezTerm"
echo "  - Restart Neovim"
