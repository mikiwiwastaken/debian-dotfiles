#!/usr/bin/env bash

shutdown="Shutdown"
reboot="Reboot"
suspend="Suspend"

chosen=$(printf "%s\n%s\n%s" "$shutdown" "$reboot" "$suspend" | rofi -dmenu -i -p "Power" -theme-str 'window {width: 260px; height: 200px;} listview {line: 3;}')

case "$chosen" in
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
