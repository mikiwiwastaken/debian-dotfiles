# Dotfiles

A Gruvbox dark rice for Debian.

## Components

| Role | Tool |
|---|---|
| Window manager | i3 |
| Terminal | Alacritty |
| Bar | Polybar |
| Wallpaper | feh |
| Launcher | Rofi |
| Notifications | Dunst |
| Compositor | Picom |
| Font | JetbrainsMono Nerd Font |

## Install

### Clone

    sudo apt update
    sudo apt install git ca-certificates
    git clone https://github.com/mikiwiwastaken/debian-dotfiles.git
    cd debian-dotfiles

### Run the installer

    ./install.sh

### Manual installation

#### Packages

    sudo apt update
    sudo apt install i3-wm alacritty polybar feh rofi dunst picom \
        xz-utils curl fontconfig libnotify-bin brightnessctl playerctl
    sudo usermod -aG video $USER
    sudo tee /etc/udev/rules.d/90-backlight.rules > /dev/null << 'EOF'
    ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness", RUN+="/bin/chmod g+w /sys/class/backlight/%k/brightness"
    EOF

#### Font

    mkdir -p ~/.local/share/fonts/JetBrainsMono
    curl -L -o /tmp/JetBrainsMono.tar.xz \
        https://github.com/ryanoasis/nerd-fonts/release/latest/download/JetBrainsMono.tar.xz
    tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts/JetBrainsMono
    fc-cache -f

#### Config files

Back up your existing configs first. Then, from the cloned folder:

    mkdir -p ~/.config
    cp -r i3 polybar dunst picom alacritty rofi ~/.config/
    cp Pictures/Wallpapers/wallpaper.png ~/Pictures/Wallpapers/

Touchpad:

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

Log out of i3 and run `startx` again.
