# Dotfiles

Personal configuration files for my development environment.

## Contents

- **alacritty** - Terminal emulator configuration
- **backgrounds** - Desktop wallpapers and backgrounds
- **ccmux** - AI agent session tracker for tmux (preferences only)
- **ghostty** - Terminal emulator configuration
- **hyprland** - Wayland compositor configuration (hypridle, hyprlock, hyprpaper, waybar, wofi)
- **nvim** - Neovim configuration with plugins and custom settings
- **omarchy** - Omarchy light/dark switching by time of day, with a Gruvbox Light theme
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
there. Only nvim, tmux, chrome, vim, zsh and what zsh needs are linked, and `~/.bashrc` stays Omarchy's:

```bash
stow --ignore='\.bashrc' shell
stow scripts fzf chrome vim
stow --ignore='\.config' tools   # .inputrc and .ripgreprc; btop stays Omarchy's

# Move Omarchy's ~/.config/nvim and ~/.local/share/nvim away first
stow nvim

# Move Omarchy's ~/.config/tmux away first; prefix + I installs the other plugins
git submodule update --init tmux/.config/tmux/plugins/tpm
ln -s gruvbox-dark.conf tmux/.config/tmux/themes/current-theme.conf
stow tmux

# Gruvbox Light by day, Gruvbox by night. Needs darkman (pacman)
mkdir -p ~/.config/systemd/user/darkman.service.d ~/.config/omarchy/themes
stow omarchy
systemctl --user daemon-reload
systemctl --user add-wants graphical-session.target darkman.service
systemctl --user start darkman
```

`darkman` keeps the time (sunrise and sunset at the coordinates in its `config.yaml`) and runs
`omarchy theme set`. `darkman toggle` switches by hand until the next sunrise or sunset.

## Requirements

- GNU Stow for managing symlinks
- Individual tools as needed for each configuration
