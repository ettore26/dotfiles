# Dotfiles

Personal configuration files for my development environment.

## Contents

- **alacritty** - Terminal emulator configuration
- **backgrounds** - Desktop wallpapers and backgrounds
- **ccmux** - AI agent session tracker for tmux (preferences only)
- **darkman** - Dark/light mode switching automation
- **ghostty** - Terminal emulator configuration
- **hyprland** - Wayland compositor configuration (hypridle, hyprlock, hyprpaper, waybar, wofi)
- **nvim** - Neovim configuration with plugins and custom settings
- **scripts** - Utility scripts for system automation
- **shell** - Shell configuration (bash, zsh)
- **tmux** - Terminal multiplexer configuration
- **tools** - Configuration for various tools (btop, yazi, ripgrep)
- **vim** - Vim/IdeaVim configuration
- **zed** - Zed editor configuration

## Installation

This repo lives at `~/Projects/dotfiles` (no longer `~/dotfiles`). Stow links into the parent of the
repo by default, so `.stowrc` sets the target to `~`. Run Stow from the repo root, where it reads
that file:

```bash
git clone git@github.com:ettore26/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles

# Install specific configuration (add -n -v to preview)
stow nvim
stow hyprland

# Install all configurations (not on Omarchy, see below)
stow */
```

### Omarchy

Omarchy ships its own Hyprland, bash, terminal, tmux and btop configs, so don't run `stow */`
there. Only nvim, chrome, zsh and what zsh needs are linked, and `~/.bashrc` stays Omarchy's:

```bash
stow --ignore='\.bashrc' shell
stow scripts fzf chrome

# Move Omarchy's ~/.config/nvim and ~/.local/share/nvim away first
stow nvim
```

The tmux keybindings are copied, not stowed, into `~/.config/tmux/tmux.conf`.

## Requirements

- GNU Stow for managing symlinks
- Individual tools as needed for each configuration
