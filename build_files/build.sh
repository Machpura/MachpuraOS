#!/bin/bash
set -ouex pipefail

### Enable COPRs
dnf5 -y copr enable solopasha/hyprland-dependencies
dnf5 -y copr enable solopasha/hyprland

### Install packages
dnf5 install -y \
    hyprland \
    hyprpaper \
    hyprlock \
    hypridle \
    xdg-desktop-portal-hyprland \
    xdg-desktop-portal-gtk \
    waybar \
    wofi \
    dunst \
    fcitx5 \
    fcitx5-mozc \
    fcitx5-gtk \
    fcitx5-qt \
    fcitx5-configtool \
    kitty \
    tmux

### Disable COPRs so they don't end up enabled on the final image
dnf5 -y copr disable solopasha/hyprland-dependencies
dnf5 -y copr disable solopasha/hyprland

### Enable System Units
systemctl enable podman.socket
