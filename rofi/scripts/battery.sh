#!/bin/bash
# Battery info
PERCENT=$(cat /sys/class/power_supply/BAT0/capacity 2>/dev/null || echo "N/A")
STATUS=$(cat /sys/class/power_supply/BAT0/status 2>/dev/null || echo "Unknown")

# Icon
if [ "$STATUS" = "Charging" ]; then
  ICON="⚡ Charging"
elif [ "$PERCENT" -ge 80 ]; then
  ICON="🔋 Good"
elif [ "$PERCENT" -ge 40 ]; then
  ICON="🔋 Medium"
else
  ICON="🪫 Low"
fi

CHOICE=$(printf "  Battery: $PERCENT%% — $ICON\n─────────────────\n⚡  Power Saver\n  Balanced\n  Performance\n  Current Profile" |
  rofi -dmenu -p "Battery")

case "$CHOICE" in
"⚡  Power Saver")
  powerprofilesctl set power-saver
  notify-send "Battery" "Power Saver mode ON"
  ;;
"  Balanced")
  powerprofilesctl set balanced
  notify-send "Battery" "Balanced mode ON"
  ;;
"  Performance")
  powerprofilesctl set performance
  notify-send "Battery" "Performance mode ON"
  ;;
"󰌽  Current Profile")
  CURRENT=$(powerprofilesctl get)
  notify-send "Battery" "Current profile: $CURRENT"
  ;;
esac
