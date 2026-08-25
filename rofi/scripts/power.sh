#!/bin/bash

CHOICE=$(printf "⏻  Shutdown\n↺  Reboot\n⏾  Suspend\n  Lock\n  Logout" |
  rofi -dmenu -p " Power")

case "$CHOICE" in
"⏻  Shutdown") systemctl poweroff ;;
"↺  Reboot") systemctl reboot ;;
"⏾  Suspend") systemctl suspend ;;
"Lock") hyprlock ;;
"Logout") hyprctl dispatch exit ;;
esac
