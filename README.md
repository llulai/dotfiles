# Dotfiles

Personal configuration files managed with symlinks.

## Contents

- **cursor/** - Cursor editor configuration
  - `settings.json` - Editor settings
  - `keybindings.json` - Keyboard shortcuts

## Installation

### Fresh Setup

Clone this repository and run the install script:

```bash
git clone <your-repo-url> ~/.dotfiles
cd ~/.dotfiles
./install.sh
```

### What the Install Script Does

1. Creates symlinks from this repository to their proper locations
2. Backs up any existing configuration files to `~/.dotfiles-backup-<timestamp>`
3. Can be run multiple times safely (idempotent)

## Structure

```
~/.dotfiles/
├── cursor/              # Cursor editor configs
│   ├── settings.json
│   └── keybindings.json
├── install.sh          # Installation script
└── README.md          # This file
```

## Adding New Dotfiles

To add more configuration files to this repository:

1. **Copy the file to the appropriate directory:**
   ```bash
   cp ~/.bashrc ~/.dotfiles/
   ```

2. **Update `install.sh` to create the symlink:**
   ```bash
   link_file "$DOTFILES_DIR/.bashrc" "$HOME/.bashrc"
   ```

3. **Run the install script:**
   ```bash
   ./install.sh
   ```

4. **Commit the changes:**
   ```bash
   git add .
   git commit -m "Add bashrc configuration"
   git push
   ```

## Updating Configurations

Since the files are symlinked, any changes you make to the configuration files in their original locations will automatically be reflected in this repository. Just commit and push:

```bash
cd ~/.dotfiles
git add .
git commit -m "Update cursor settings"
git push
```

## Restoring from Backup

If the install script created backups, they'll be in a directory like `~/.dotfiles-backup-<timestamp>`. To restore a file:

```bash
cp ~/.dotfiles-backup-<timestamp>/settings.json ~/Library/Application\ Support/Cursor/User/
```

## Uninstalling

To remove the symlinks and restore original files:

```bash
# Remove symlinks
rm ~/Library/Application\ Support/Cursor/User/settings.json
rm ~/Library/Application\ Support/Cursor/User/keybindings.json

# Restore from backup if needed
cp ~/.dotfiles-backup-<timestamp>/* <original-location>
```
