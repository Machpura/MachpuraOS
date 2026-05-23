#!/bin/bash
set -ouex pipefail

### Enable COPRs
dnf5 -y copr enable lionheartp/Hyprland

### Install packages
dnf5 install -y \
    hyprland \
    hyprpaper \
    hyprlock \
    hypridle \
    xdg-desktop-portal-hyprland \
    waybar \
    wofi \
    dunst \
    kitty \
    mpvpaper \
    uwsm \
    chafa \
    quickshell

### Install mpvpaper dependencies and build from source
dnf5 install -y mpv-devel wayland-devel wayland-protocols-devel gcc meson ninja-build git
git clone https://github.com/GhostNaN/mpvpaper /tmp/mpvpaper
cd /tmp/mpvpaper
meson setup build --prefix=/usr
ninja -C build
ninja -C build install
cd /
rm -rf /tmp/mpvpaper

### Disable COPRs
dnf5 -y copr disable lionheartp/Hyprland

### Enable System Units
systemctl enable podman.socket
