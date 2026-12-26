#!/bin/bash

set -ouex pipefail

# Add tailscale repo
dnf config-manager addrepo --from-repofile=https://pkgs.tailscale.com/stable/fedora/tailscale.repo

# Install packages for the system
# Enable copr repos
dnf copr enable -y lionheartp/Hyprland
dnf copr enable -y avengemedia/dms
dnf copr enable -y che/nerd-fonts

#  Upgrade all packages
# dnf -y upgrade

# Install packages
dnf5 install -y \
  hyprland \
  hyprland-guiutils \
  ly \
  tuned \
  tuned-ppd \
  bluez \
  kitty \
  hyprpolkitagent \
  dolphin \
  alsa-sof-firmware \
  alsa-utils \
  NetworkManager-wifi \
  iwl* \
  gvfs \
  gvfs-mtp \
  hyprshot \
  hyprpaper \
  timg \
  nerd-fonts \
  adobe-source-code-pro-fonts \
  fontconfig \
  google-noto-sans-fonts \
  google-noto-color-emoji-fonts \
  dejavu-sans-fonts \
  liberation-fonts \
  breeze-cursor-theme \
  breeze-icon-theme \
  zsh \
  zsh-autosuggestions \
  zsh-syntax-highlighting \
  wl-clipboard \
  flatpak \
  lsusb \
  kernel-modules-extra \
  dms \
  upower \
  tailscale \
  qt6ct \
  nix \
  nix-daemon \
  make \
  ruby # needed for brew

dnf5 group install -y fonts

# Turn on services for power management
#systemctl enable tuned
systemctl disable tuned-pdd.service 2>/dev/null || true
systemctl enable upower
