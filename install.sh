#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
	echo "Run as a normal user, not with sudo." >&2
	exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "===> Installing packages"
sudo apt update
sudo apt install -y i3-wm alacritty polybar feh rofi dunst picom \
	xz-utils curl font-config libnotify-bin brightnessctl playerctl
sudo usermod -aG video "$USER"

echo "===> Installing JetBrainsMono Nerd Font"
FONT_DIR="$HOME/.local/share/fonts/JetBrainsMono"
if [[ ! -f "$FONT_DIR/JetBrainsMonoNerdFont-Regular.ttf" ]]; then
	TMP="$(mktemp -d)"
	trap 'rm -rf "$TMP"' EXIT
	curl -fL -o "$TMP/font.tar.xz" \
		https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
	mkdir -p "$FONT_DIR"
	tar -xf "$TMP/font.tar.xz" -C "$FONT_DIR"
	fc-cache -f
fi

echo "===> Copying config files"
BACKUP="$HOME/backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$HOME/.config"
mkdir -p "$HOME/Pictures/Wallpapers"

for name in i3 polybar dunst picom alacritty rofi; do
  SRC="$REPO_DIR/.config/$name"
  if [[ ! -d "$SRC" ]]; then
    echo "Skipped $name: $SRC not found" >&2
    continue
  fi
  if [[ -e "$HOME/.config/$name" ]]; then
    mkdir -p "$BACKUP"
    mv "$HOME/.config/$name" "$BACKUP/.config/"
  fi
  cp -r "$SRC" "$HOME/.config/"
  echo "Copied $name"
done

WALL="Pictures/Wallpapers/wallpaper.png"
if [[ -f "$REPO_DIR/$WALL" ]]; then
  if [[ -f "$HOME/$WALL" ]]; then
    mkdir -p "$BACKUP"
    cp "$HOME/$WALL" "$BACKUP/Pictures/Wallpapers/"
  fi
  cp "$REPO_DIR/$WALL" "$HOME/$WALL"
else
  echo "Skipped wallpaper: $REPO_DIR/$WALL not found" >&2
fi

echo "===> Configuring touchpad"
sudo mkdir -p /etc/X11/xorg.conf.d
sudo tee /etc/X11/xorg.conf.d/40-touchpad.conf > /dev/null << 'EOF'
Section "InputClass"
	Identifier "touchpad"
	MatchIsTouchpad "on"
	Driver "libinput"
	Option "Tapping" "on"
	Option "NaturalScrolling" "true"
	Option "DisableWhileTyping" "true"
EndSection
EOF

[[ -d "$BACKUP" ]] && echo "Old files saved to $BACKUP"
echo "Done. Reboot to apply all changes."
