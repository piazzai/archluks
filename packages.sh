#!/bin/bash
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
  echo "error: do not run this script as root" >&2
  exit 1
fi

sudo pacman -Syu --noconfirm

# hyprland compositor and wayland core
sudo pacman -S --needed --noconfirm \
  hyprland \
  hypridle \
  hyprlauncher \
  hyprlock \
  hyprpaper \
  hyprpicker \
  hyprpolkitagent \
  hyprshutdown \
  hyprsunset \
  mesa-utils \
  seatd \
  xdg-desktop-portal-hyprland \
  wayland \
  wayland-protocols

# display and backlight
sudo pacman -S --needed --noconfirm \
  brightnessctl \
  shikane \
  wlr-randr

# screenshots and recording
sudo pacman -S --needed --noconfirm \
  grim \
  slurp \
  wf-recorder

# audio
sudo pacman -S --needed --noconfirm \
  alsa-utils \
  pavucontrol

# bluetooth
sudo pacman -S --needed --noconfirm \
  blueman

# networking
sudo pacman -S --needed --noconfirm \
  globalprotect-openconnect \
  mullvad-vpn \
  openssh \
  net-tools \
  nm-connection-editor \
  nss-mdns \
  traceroute \
  reflector

# security and authentication
sudo pacman -S --needed --noconfirm \
  apparmor \
  clamav \
  fprintd \
  keepassxc \
  pass \
  sudo \
  ufw

# printing and scanning
sudo pacman -S --needed --noconfirm \
  cups \
  cups-pdf \
  hplip \
  ipp-usb \
  sane \
  sane-airscan \
  simple-scan \
  system-config-printer

# disk, storage, and archives
sudo pacman -S --needed --noconfirm \
  7zip \
  gnome-disk-utility \
  gvfs \
  udisks2 \
  xarchiver

# system monitoring and firmware
sudo pacman -S --needed --noconfirm \
  acpi \
  bottom \
  fastfetch \
  sysstat \
  fwupd

# theming
sudo pacman -S --needed -noconfirm \
  nwg-look \
  qt5ct \
  qt6ct

# status bar
sudo pacman -S --needed -noconfirm \
  cava \
  waybar

# neovim
sudo pacamn -S --needed -noconfirm \
  gcc \
  make \
  git \
  ripgrep \
  fd \
  tree-sitter-cli \
  unzip \
  neovim

# dev tools
sudo pacman -S --needed --noconfirm \
  base-devel \
  dbeaver \
  docker \
  docker-compose \
  gcc-fortran \
  git-lfs \
  github-cli \
  nodejs \
  pacman-contrib \
  perl-file-homedir \
  perl-yaml-tiny \
  python-dbus-fast \
  python-pywayland \
  python-xkbcommon \
  r \
  ruby \
  ruby-bundler \
  ruby-erb \
  shellcheck \
  uv

# terminal and file management
sudo pacman -S --needed --noconfirm \
  kitty \
  jq \
  less \
  pcmanfm \
  rsync \
  superfile \
  tree

# documents and office
sudo pacman -S --needed --noconfirm \
  libreoffice-fresh \
  mupdf \
  pandoc-cli \
  texlive \
  texlive-langgreek

# graphics and image editing
sudo pacman -S --needed --noconfirm \
  gimp \
  imagemagick \
  inkscape

# web and communication
sudo pacman -S --needed --noconfirm \
  firefox \
  thunderbird \
  torbrowser-launcher \
  signal-desktop

# media playback
sudo pacman -S --needed --noconfirm \
  vlc \
  vlc-plugin-ffmpeg

# fonts
sudo pacman -S --needed --noconfirm \
  noto-fonts \
  noto-fonts-cjk \
  noto-fonts-emoji \
  ttc-iosevka \
  ttc-iosevka-aile \
  ttc-iosevka-etoile \
  ttc-iosevka-slab \
  ttf-nerd-fonts-symbols \
  ttf-nerd-fonts-symbols-mono

# character map
sudo pacman -S --needed --noconfirm \
  gucharmap

# power management
sudo pacman -S --needed --noconfirm \
  tlp

# cpu microcode
sudo pacman -S --needed --noconfirm \
  intel-ucode

if ! command -v yay >/dev/null; then
  rm -rf /tmp/yay
  git clone https://aur.archlinux.org/yay.git /tmp/yay
  (cd /tmp/yay && makepkg -si --noconfirm)
  rm -rf /tmp/yay
fi

command -v yay >/dev/null || { echo "error: yay installation failed" >&2; exit 1; }

yay -S --needed --noconfirm \
  adobe-base-14-fonts \
  cnijfilter2 \
  cryptomator-bin \
  cryptomator-cli \
  spotify \
  ungoogled-chromium-bin \
  vscodium-bin

if ! command -v "$HOME/.local/bin/pyrtal" >/dev/null; then
  rm -rf "$HOME/.local/share/xdg-desktop-portal-pyrtal"
  mkdir -p "$HOME/.local/share"
  git clone https://github.com/hifi/xdg-desktop-portal-pyrtal "$HOME/.local/share/xdg-desktop-portal-pyrtal"
  (cd "$HOME/.local/share/xdg-desktop-portal-pyrtal" && python -m pyrtal install)
fi

command -v "$HOME/.local/bin/pyrtal" >/dev/null || { echo "error: pyrtal installation failed" >&2; exit 1; }
