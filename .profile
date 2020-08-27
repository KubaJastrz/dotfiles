#!/bin/sh

# Default programs
export EDITOR="vim"
export TERMINAL="xterm"
export BROWSER="chromium"

# Clean up
export ZDOTDIR="$HOME/.config/zsh"

# Start graphical server on tty1 if not already running
[ "$(tty)" = "/dev/tty1" ] && ! pidof Xorg >/dev/null 2>&1 && exec startx
