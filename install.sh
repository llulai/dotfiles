#!/bin/bash

# Dotfiles installation script
# This script creates symlinks from the dotfiles directory to their proper locations

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

DOTFILES_DIR="$HOME/.dotfiles"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

echo -e "${GREEN}Installing dotfiles...${NC}"

# Function to create symlink with backup
link_file() {
    local src=$1
    local dest=$2

    # Create destination directory if it doesn't exist
    mkdir -p "$(dirname "$dest")"

    # If destination exists and is not a symlink, back it up
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        echo -e "${YELLOW}Backing up existing file: $dest${NC}"
        mkdir -p "$BACKUP_DIR"
        mv "$dest" "$BACKUP_DIR/"
    fi

    # If destination is already a symlink to the correct location, skip
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
        echo -e "${GREEN}Already linked: $dest${NC}"
        return
    fi

    # Remove existing symlink if it points somewhere else
    if [ -L "$dest" ]; then
        echo -e "${YELLOW}Removing old symlink: $dest${NC}"
        rm "$dest"
    fi

    # Create the symlink
    ln -s "$src" "$dest"
    echo -e "${GREEN}Linked: $dest -> $src${NC}"
}

# Cursor configuration
echo -e "\n${GREEN}Setting up Cursor configuration...${NC}"
link_file "$DOTFILES_DIR/cursor/settings.json" "$HOME/Library/Application Support/Cursor/User/settings.json"
link_file "$DOTFILES_DIR/cursor/keybindings.json" "$HOME/Library/Application Support/Cursor/User/keybindings.json"

echo -e "\n${GREEN}Dotfiles installation complete!${NC}"

if [ -d "$BACKUP_DIR" ]; then
    echo -e "${YELLOW}Backups saved to: $BACKUP_DIR${NC}"
fi
