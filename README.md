# Debian dotfiles

A Gruvbox Dark rice for Debian.

## Components

| Role           | Tool                    |
| -------------- | ----------------------- |
| Window manager | i3                      |
| Bar            | Polybar                 |
| Launcher       | Rofi                    |
| Notifications  | Dunst                   |
| Compositor     | Picom                   |
| Wallpaper      | feh                     |
| Terminal       | Alacritty               |
| Editor         | Vim                     |
| File manager   | Ranger                  |
| System monitor | htop                    |
| Theme          | Gruvbox Dark            |
| Font           | JetbrainsMono Nerd Font |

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
    sudo apt install -y i3-wm polybar feh rofi dunst picom alacritty \
      xz-utils curl ca-certificates fontconfig libnotify-bin file brightnessctl playerctl \
      vim-nox nodejs npm ranger htop
    sudo usermod -aG video $USER
    sudo tee /etc/udev/rules.d/90-backlight.rules > /dev/null << 'EOF'
    ACTION=="add", SUBSYSTEM=="backlight", RUN+="/bin/chgrp video /sys/class/backlight/%k/brightness", RUN+="/bin/chmod g+w /sys/class/backlight/%k/brightness"
    EOF
    curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

#### Font

    mkdir -p ~/.local/share/fonts/JetBrainsMono
    curl -L -o /tmp/JetBrainsMono.tar.xz \
        https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.tar.xz
    tar -xf /tmp/JetBrainsMono.tar.xz -C ~/.local/share/fonts/JetBrainsMono
    fc-cache -f

#### Config files

Set npm global config:

    mkdir -p ~/.npm-global
    npm config set prefix ~/.npm-global
    export PATH="$HOME/.npm-global/bin:$PATH"

Back up your existing configs first. Then, from the cloned folder:

    mkdir -p ~/.config ~/Pictures/Wallpapers
    cp -r .config/{i3,polybar,dunst,picom,alacritty,rofi} ~/.config/
    cp .bashrc .vimrc ~/
    cp Pictures/Wallpapers/wallpaper.png ~/Pictures/Wallpapers/

Install Vim plugins:

    vim -es -u ~/.vimrc +PlugInstall +qall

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
