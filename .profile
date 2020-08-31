#!/bin/sh

# Add ~/.local/bin to $PATH
export PATH="$PATH:$(du "$HOME/.local/bin/" | cut -f2 | tr '\n' ':' | sed 's/:*$//')"

# Default programs
export EDITOR="vim"
export TERMINAL="urxvt"
export BROWSER="chromium"

# XDG
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"

# Clean up
export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"
export NVM_DIR="$HOME/.config/nvm"

# Program settings
export FZF_DEFAULT_COMMAND='ag --hidden --ignore -git -g ""'
export FZF_DEFAULT_OPTS='--height=20 --reverse'

# Start graphical server on tty1 if not already running
[ "$(tty)" = "/dev/tty1" ] && ! pidof Xorg >/dev/null 2>&1 && exec startx

# Set up nvm
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
