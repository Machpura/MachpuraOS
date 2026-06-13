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
    uwsm \
    chafa \
    quickshell

cat > /usr/share/wayland-sessions/hyprland-uwsm.desktop << 'EOF'
[Desktop Entry]
Name=Hyprland (uwsm)
Comment=Hyprland via UWSM
Exec=uwsm start hyprland
Type=Application
DesktopNames=Hyprland
Keywords=tiling;wayland;compositor;
EOF

### Disable COPRs
dnf5 -y copr disable lionheartp/Hyprland

### Virtualization
dnf5 install -y \
    libvirt-daemon-driver-qemu \
    libvirt-daemon-config-network \
    qemu-kvm-core

### Tailscale
dnf5 install -y tailscale

### Enable System Units
systemctl enable podman.socket
systemctl enable virtqemud.socket
systemctl enable virtqemud.service
systemctl enable tailscaled
