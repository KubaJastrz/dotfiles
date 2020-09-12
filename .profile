#!/bin/sh

# Add ~/.local/bin to $PATH
export PATH="$PATH:$(find "$HOME/.local/bin" -type d | cut -f2 | tr '\n' ':' | sed 's/:*$//')"

# Default programs
export EDITOR="vim"
export TERMINAL="urxvt"
export BROWSER="chromium"

# XDG
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"

# Clean up
export ZDOTDIR="${XDG_CONFIG_HOME}/zsh"
export NVM_DIR="${XDG_CONFIG_HOME}/.config/nvm"

# Program settings
export FZF_DEFAULT_OPTS='--height=20 --reverse'

# Start graphical server on tty1 if not already running
[ "$(tty)" = "/dev/tty1" ] && ! pidof Xorg >/dev/null 2>&1 && exec startx
