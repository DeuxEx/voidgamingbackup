#!/bin/bash

dbus-update-activation-environment --all

#dbus-update-activation-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=sway

pgrep -x pipewire >/dev/null || pipewire &

pgrep -x wireplumber >/dev/null || wireplumber &

sleep 1

/usr/libexec/xdg-desktop-portal-wlr -r &

sleep 1

/usr/libexec/xdg-desktop-portal -r &

sleep 1

exec obs
