#!/usr/bin/env bash
############################################################
# rofi-music-simple.sh — minimal rofi + MPD controller
#
# Buttons:
#   🧹 Clear            -> mpc clear   (empties the queue)
#   ➕ Add               -> asks for a folder/path, then mpc add "<path>"
#                           ("" / whole library option included)
#   ▶ / ⏸  Play/Pause   -> mpc toggle
#
# After Add succeeds, shows the current queue so you can click
# a song and play it directly (mpc play <position>).
#
# Requires: mpd (running), mpc
############################################################

set -uo pipefail

SELECTED="${1:-}"
MODE="${ROFI_DATA:-main}"

print_data() { printf '\0data\x1f%s\n' "$1"; }

# ---------- handle whatever was just clicked/typed ----------

case "$SELECTED" in
"󱜊 Clear")
  mpc clear >/dev/null 2>&1
  MODE="main"
  ;;
" /󱖐  Play/Pause")
  mpc toggle >/dev/null 2>&1
  MODE="main"
  ;;
" Add") MODE="add_prompt" ;;
" Back") MODE="main" ;;
esac

# inside the Add prompt: anything typed/picked (other than the
# nav buttons above) is treated as the path to add
if [ "$MODE" = "add_prompt" ] && [ -n "$SELECTED" ] &&
  [ "$SELECTED" != " Add" ] && [ "$SELECTED" != " Back" ]; then

  if [ "$SELECTED" = "󱍙 (whole library)" ]; then
    dir=""
  else
    dir="${SELECTED#󰎆 }" # strip the hint-listing icon if present
  fi

  if mpc add "$dir" >/tmp/rofi-music-add.log 2>&1; then
    MODE="select"
  else
    MODE="add_error"
  fi
fi

# picking a song from the post-add queue list -> play it
if [ "$MODE" = "select" ] && [ -n "$SELECTED" ] && [ "$SELECTED" != " Back" ]; then
  pos="${SELECTED%%.*}"
  if [[ "$pos" =~ ^[0-9]+$ ]]; then
    mpc play "$pos" >/dev/null 2>&1
    MODE="main"
  fi
fi

# ---------- render menu for current MODE ----------

case "$MODE" in
main)
  print_data "main"
  printf '\0prompt\x1f󰎆 Music\n'
  now=$(mpc current 2>/dev/null)
  [ -n "$now" ] && echo "  Now Playing: $now"
  echo "󱜊 Clear"
  echo " Add"
  echo " /󱖐  Play/Pause"
  ;;

add_prompt)
  print_data "add_prompt"
  printf '\0prompt\x1fType a folder name, or pick one\n'
  echo " Back"
  echo "󱍙 (whole library)"
  # quick-pick hints: top-level contents of the music dir
  mpc ls "" 2>/dev/null | while IFS= read -r entry; do
    [ -z "$entry" ] && continue
    echo "󰎆 $entry"
  done
  ;;

add_error)
  print_data "main"
  printf '\0prompt\x1f⚠ Add failed — check the path/spelling\n'
  echo " Back"
  ;;

select)
  print_data "select"
  printf '\0prompt\x1f  Pick a song to play\n'
  echo " Back"
  mpc playlist -f '%position%. %title%' 2>/dev/null
  ;;
esac
