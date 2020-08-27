#!/bin/sh

userresources=$HOME/.config/Xresources

# merge in defaults and keymaps

[ -f "$userresources" ] && xrdb -merge "$userresources"

# start some nice programs

if [ -d /etc/X11/xinit/xinitrc.d ] ; then
 for f in /etc/X11/xinit/xinitrc.d/?*.sh ; do
  [ -x "$f" ] && . "$f"
 done
 unset f
fi

exec bspwm
