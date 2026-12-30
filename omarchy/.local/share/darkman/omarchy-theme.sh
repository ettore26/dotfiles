#!/bin/bash
# Run by darkman at sunrise and sunset, and when it starts, with "light" or "dark" as $1.

case "$1" in
light) theme="gruvbox-light" ;;
dark) theme="gruvbox" ;;
*) exit 1 ;;
esac

# Keep a theme picked by hand while its mode already fits. Setting the current theme again
# would also move on to its next wallpaper.
current_mode=$(omarchy-theme-color --file ~/.local/state/omarchy/current/theme/colors.toml mode)
[[ $current_mode == "$1" ]] && exit 0

OMARCHY_THEME_WAIT=1 exec omarchy-theme-set "$theme"
