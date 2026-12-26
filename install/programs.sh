#!/bin/bash

sudo pacman -Sy --needed go base-devel git chromium jq sl cmatrix btop neovim lazygit ripgrep tree-sitter-cli nerd-fonts nodejs npm docker docker-compose ttf-jetbrains-mono-nerd discord telegram-desktop openvpn wl-clipboard btop mpv mpd rmpc mpd-mpris imv zip unzip ark kio-extras ffmpegthumbs bluemap librewolf

mkdir -p ~/Projects
cd ~/Projects
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si

cp -r .config/nvim ~/.config
systemctl --user enable --now mpd
systemctl --user enable --now mpd-mpris
