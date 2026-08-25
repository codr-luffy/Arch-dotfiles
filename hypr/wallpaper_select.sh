#!/usr/bin/env bash

# ─── Rofi Wallpaper Selector (awww) ────────────────────────────────
# Shows wallpapers from a directory as a rofi grid with thumbnails,
# applies the chosen one with awww.
#
# Requirements: rofi (with image support), awww, imagemagick (optional,
# only needed if you enable thumbnail caching below)

WALLPAPER_DIR="$HOME/Wallpaper/anime/"                         # <-- change to your folder
CACHE_DIR="$HOME/.cache/rofi-wallpaper-thumbs"                 # thumbnail cache
ROFI_THEME="$HOME/.config/rofi/Wall_changer/wall_changer.rasi" # <-- your custom rofi theme
TRANSITION_TYPE="wipe"                                         # any/wipe/wave/grow/center/outer
TRANSITION_FPS=60
TRANSITION_DURATION=1
WALLUST_BIN="$HOME/.cargo/bin/wallust" # apna actual path daal

mkdir -p "$CACHE_DIR"

# make sure awww daemon is running (pgrep -x truncates/misses long names,
# so ask awww itself instead)
if ! awww query &>/dev/null; then
  awww-daemon &>/dev/null &
  disown
  sleep 0.5
fi

# build rofi entries: "filename\0icon\x1fpath_to_thumb"
generate_menu() {
  for img in "$WALLPAPER_DIR"/*.{jpg,jpeg,png,JPG,JPEG,PNG,webp,WEBP}; do
    [ -e "$img" ] || continue
    name=$(basename "$img")
    thumb="$CACHE_DIR/${name}.thumb.png"

    # generate a small cached thumbnail once, if imagemagick is available
    if [ ! -f "$thumb" ] && command -v magick &>/dev/null; then
      magick "$img" -resize 300x169^ -gravity center -extent 300x169 "$thumb" 2>/dev/null
    fi

    icon="$img"
    [ -f "$thumb" ] && icon="$thumb"

    echo -en "${name%.*}\x00icon\x1f${icon}\n"
  done
}

selected=$(generate_menu | rofi -dmenu \
  -i \
  -show-icons \
  -p "Wallpaper" \
  -theme "$ROFI_THEME")

[ -z "$selected" ] && exit 0

# find the matching full-res file (match by filename without extension)
wallpaper=$(find "$WALLPAPER_DIR" -maxdepth 1 -type f -iname "${selected}.*" | head -n 1)

[ -z "$wallpaper" ] && {
  notify-send "Wallpaper" "File not found for: $selected"
  exit 1
}

awww img "$wallpaper" \
  --transition-type "$TRANSITION_TYPE" \
  --transition-fps "$TRANSITION_FPS" \
  --transition-duration "$TRANSITION_DURATION"

"$WALLUST_BIN" run "$wallpaper" --palette dark16

# optional: save last wallpaper path for waybar / other scripts to read
echo "$wallpaper" >"$HOME/.cache/current_wallpaper"

# notify-send "Wallpaper" "Applied: $(basename "$wallpaper")"
notify-send -i "$wallpaper" "Wallpaper" "Applied: $(basename "$wallpaper")"
