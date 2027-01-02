#!/usr/bin/env bash

logout="Logout"
shutdown="Shutdown"
reboot="Reboot"
suspend="Suspend"

chosen=$(printf "%s\n%s\n%s\n%s" "$logout" "$shutdown" "$reboot" "$suspend" |
  rofi -dmenu -i -p "Power" \
    -theme-str '
        window {
            width: 260px;
        }
        listview {
            lines: 4;
            fixed-height: true;
            scrollbar: false;
        }
    ')

case "$chosen" in
"$logout")
  i3-msg exit
  ;;
"$shutdown")
  systemctl poweroff
  ;;
"$reboot")
  systemctl reboot
  ;;
"$suspend")
  systemctl suspend
  ;;
esac
