#!/usr/bin/env bash

show() {
	notify-send -t 1500 -h string:x-dunst-stack-tag:osd \
		-h "int:value:$2" "$1"
}

case "$1" in
	volume)
		case "$2" in
			up) pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
			down) pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
			mute) pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
		esac
		vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o '[0-9]*%' | head -n 1 | tr -d '%')
		if pactl get-sink-mute @DEFAULT_SINK@ | grep -q yes; then
			show "Muted" 0
		else
			show "Volume $vol%" "$vol"
		fi
		;;
	brightness)
		case "$2" in
			up) brightnessctl -q set 5%+ ;;
			down) brightnessctl -q set 5%- ;;
		esac
		val=$(brightnessctl -m | cut -d, -f4 | tr -d '%')
		show "Brightness $val%" "$val"
		;;
esac
