#!/usr/bin/sh

# Default editor
export EDITOR="nvim"

# XDG session
export XDG_CURRENT_DESKTOP=dwm
export XDG_SESSION_DESKTOP=dwm
export XDG_SESSION_TYPE=x11

# GTK portal integration
export GTK_USE_PORTAL=1

# Synchronize D-Bus and systemd environments
dbus-update-activation-environment --systemd \
    DISPLAY \
    XAUTHORITY \
    XDG_CURRENT_DESKTOP \
    XDG_SESSION_DESKTOP \
    XDG_SESSION_TYPE \
    GTK_USE_PORTAL

# Start graphical session
systemctl --user start dwm-session.target || exit 1

# Clean up graphical session on exit
trap 'systemctl --user stop dwm-session.target graphical-session.target' EXIT

# Wallpaper
feh --bg-scale "$HOME/Pictures/vibrant-landscape-3840x2160-17436.jpg" &

# Status bar
dwmblocks &

# Polkit authentication agent
/usr/libexec/lxqt-policykit-agent &

# Start window manager
exec dwm
