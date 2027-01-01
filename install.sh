#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
  echo "Run as a normal user, not with sudo." >&2
  exit 1
fi

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "===> Installing packages"
sudo apt update
sudo apt install -y i3-wm polybar feh rofi dunst picom alacritty \
  xz-utils curl ca-certificates fontconfig libnotify-bin file brightnessctl playerctl \
  vim-nox nodejs npm ranger htop
sudo usermod -aG video "$USER"
sudo tee /etc/udev/rules.d/90-backlight.rules >/dev/null <<'EOF'
ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness", RUN+="/bin/chmod g+w /sys/class/backlight/%k/brightness"
EOF
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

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

echo "===> Copying dotfiles"
BACKUP="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
shopt -s dotglob
for item in "$REPO_DIR"/*; do
  case "$(basename "$item")" in
  .git | .gitignore | install.sh | README.md | LICENSE) continue ;;
  esac

  while IFS= read -r -d '' file; do
    rel="${file#"$REPO_DIR"/}"
    if [[ -f "$HOME/$rel" ]]; then
      mkdir -p "$BACKUP/$(dirname "$rel")"
      cp -a "$HOME/$rel" "$BACKUP/$rel"
    fi
  done < <(find "$item" -type f -print0)

  cp -r "$item" "$HOME/"
done
shopt -u dotglob

echo "===> Setting npm global config"
mkdir -p ~/.npm-global
npm config set prefix ~/.npm-global
export PATH="$HOME/.npm-global/bin:$PATH"

echo "===> Installing Vim plugins"
vim -es -u "$HOME/.vimrc" +PlugInstall +qall || true

echo "===> Configuring touchpad"
sudo mkdir -p /etc/X11/xorg.conf.d
sudo tee /etc/X11/xorg.conf.d/40-touchpad.conf >/dev/null <<'EOF'
Section "InputClass"
	Identifier "touchpad"
	MatchIsTouchpad "on"
	Driver "libinput"
	Option "Tapping" "on"
	Option "NaturalScrolling" "true"
	Option "DisableWhileTyping" "true"
EndSection
EOF

if [[ -d "$BACKUP" ]]; then
  echo "Old files saved to $BACKUP"
fi
echo "Done. Reboot to apply all changes."
