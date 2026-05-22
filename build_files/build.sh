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
    chafa

### Disable COPRs
dnf5 -y copr disable lionheartp/Hyprland

### Enable System Units
systemctl enable podman.socket
