#!/bin/sh

# Add ~/.local/bin to $PATH
export PATH="$PATH:$(du "$HOME/.local/bin/" | cut -f2 | tr '\n' ':' | sed 's/:*$//')"

# Default programs
export EDITOR="vim"
export TERMINAL="urxvt"
export BROWSER="chromium"

# Clean up
export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

# Program settings
export FZF_DEFAULT_COMMAND='ag --hidden --ignore -git -g ""'
export FZF_DEFAULT_OPTS='--height=20 --reverse'

# Start graphical server on tty1 if not already running
[ "$(tty)" = "/dev/tty1" ] && ! pidof Xorg >/dev/null 2>&1 && exec startx
