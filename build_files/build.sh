#!/bin/bash
set -ouex pipefail

### Enable COPRs
dnf5 -y copr enable solopasha/hyprland

### Install dependencies first
dnf5 install -y libdisplay-info aquamarine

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
    kitty

### Disable COPRs
dnf5 -y copr disable solopasha/hyprland

### Enable System Units
systemctl enable podman.socket
