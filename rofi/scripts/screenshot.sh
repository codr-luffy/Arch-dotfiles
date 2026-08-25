#!/bin/bash

SAVE="$HOME/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png"
mkdir -p ~/Pictures/Screenshots

CHOICE=$(printf "  Full screen\n  Select region\n  Active window\n  Full + clipboard\n  Region + clipboard" |
  rofi -dmenu -p "Screenshot")

case "$CHOICE" in
"  Full screen")
  grim "$SAVE" && notify-send "Screenshot" "Saved to $SAVE"
  ;;
"  Select region")
  grim -g "$(slurp)" "$SAVE" && notify-send "Screenshot" "Saved"
  ;;
"  Active window")
  grim -g "$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')" "$SAVE"
  ;;
"  Full + clipboard")
  grim - | wl-copy && notify-send "Screenshot" "Copied to clipboard"
  ;;
"  Region + clipboard")
  grim -g "$(slurp)" - | wl-copy && notify-send "Screenshot" "Copied"
  ;;
esac
