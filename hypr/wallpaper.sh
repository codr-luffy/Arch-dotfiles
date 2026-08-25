#!/bin/bash
WALLPAPER_DIR="$HOME/Wallpaper/"
CURRENT=$(cat /tmp/current_wallpaper 2>/dev/null)

# Get all wallpapers
WALLPAPERS=$(find "$WALLPAPER_DIR" -type f)

# Pick random, avoid current if possible
if [ -n "$CURRENT" ]; then
  NEXT=$(echo "$WALLPAPERS" | grep -v "$CURRENT" | shuf -n 1)
fi

# Fallback if NEXT is empty
if [ -z "$NEXT" ]; then
  NEXT=$(echo "$WALLPAPERS" | shuf -n 1)
fi

echo "$NEXT" >/tmp/current_wallpaper
cp "$NEXT" /tmp/waybar_wallpaper.jpg

awww img "$NEXT" --transition-type random --transition-fps 60 --transition-step 10
pkill -RTMIN+8 waybar
