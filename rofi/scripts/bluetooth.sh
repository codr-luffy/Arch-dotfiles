#!/usr/bin/env bash
#
# rofi-bluetooth-manager.sh
# A rofi-based Bluetooth manager using bluetoothctl.
# Scan, pair, connect, disconnect, trust, remove devices — all from rofi.
#
# Deps: bluez, bluez-utils (bluetoothctl), rofi, a Nerd Font for icons
#
# Usage:
#   ./rofi-bluetooth-manager.sh
#   Bind it in Hyprland (Lua):
#     hl.bind({ mods = "SUPER", key = "B", dispatcher = "exec", params = "~/.config/hypr/scripts/rofi-bluetooth-manager.sh" })

set -euo pipefail

ROFI_THEME="~/.config/rofi/launchers/type-4/style-6.rasi"

ICON_BT="" # nf-fa-bluetooth_b
ICON_ON="󰂯"
ICON_OFF="󰂲"
ICON_CONNECTED="󰂱"
ICON_PAIRED="󰤥"
ICON_SCAN="󰑐"
ICON_BACK="󰁍"
ICON_TRUST="󰕥"
ICON_UNTRUST="󰕧"
ICON_REMOVE="󰆴"
ICON_DISCONNECT="󰤮"

notify() {
  command -v notify-send >/dev/null 2>&1 && notify-send -a "Bluetooth" "$1" "${2:-}" || true
}

rofi_menu() {
  local prompt="$1"
  if [[ -n "$ROFI_THEME" ]]; then
    rofi -dmenu -i -p "$prompt" -theme "$ROFI_THEME"
  else
    rofi -dmenu -i -p "$prompt" \
      -theme-str 'window {width: 440px;}' \
      -theme-str 'listview {lines: 10;}'
  fi
}

bt_ctl() {
  bluetoothctl "$@"
}

power_on() {
  bt_ctl power on >/dev/null 2>&1
}

powered() {
  bt_ctl show | grep -q "Powered: yes"
}

toggle_power() {
  if powered; then
    bt_ctl power off >/dev/null 2>&1
    notify "Bluetooth turned off"
  else
    bt_ctl power on >/dev/null 2>&1
    notify "Bluetooth turned on"
  fi
  main_menu
}

# scan for a few seconds in the background so new devices show up
scan_devices() {
  bt_ctl --timeout 4 scan on >/dev/null 2>&1 || true
}

# Returns: MAC|NAME|paired(y/n)|connected(y/n)
list_devices() {
  bt_ctl devices | while read -r _ mac name; do
    [[ -z "$mac" ]] && continue
    local info paired connected
    info="$(bt_ctl info "$mac" 2>/dev/null)"
    paired="n"
    connected="n"
    grep -q "Paired: yes" <<<"$info" && paired="y"
    grep -q "Connected: yes" <<<"$info" && connected="y"
    printf "%s|%s|%s|%s\n" "$mac" "$name" "$paired" "$connected"
  done
}

format_menu_line() {
  local mac="$1" name="$2" paired="$3" connected="$4"
  local icon="$ICON_OFF"
  local mark=" "
  if [[ "$connected" == "y" ]]; then
    icon="$ICON_CONNECTED"
    mark="$ICON_CONNECTED "
  elif [[ "$paired" == "y" ]]; then
    icon="$ICON_PAIRED"
  fi
  printf "%s%s  %-28s [%s]\n" "$mark" "$icon" "$name" "$mac"
}

extract_mac() {
  # pulls the MAC out of a formatted "[XX:XX:XX:XX:XX:XX]" tail
  grep -oE '\[[0-9A-Fa-f:]{17}\]' <<<"$1" | tr -d '[]'
}

device_action_menu() {
  local mac="$1" name="$2" paired="$3" connected="$4"
  local opts=()

  if [[ "$connected" == "y" ]]; then
    opts+=("$ICON_DISCONNECT Disconnect")
  else
    opts+=("$ICON_CONNECTED Connect")
  fi

  if [[ "$paired" != "y" ]]; then
    opts+=("$ICON_PAIRED Pair")
  fi

  opts+=("$ICON_TRUST Trust")
  opts+=("$ICON_UNTRUST Untrust")
  opts+=("$ICON_REMOVE Remove / Forget")
  opts+=("$ICON_BACK Back")

  local choice
  choice="$(printf "%s\n" "${opts[@]}" | rofi_menu "$name")"

  case "$choice" in
  "$ICON_CONNECTED Connect")
    if bt_ctl connect "$mac" >/tmp/rofi-bt-err 2>&1; then
      notify "Connected" "$name"
    else
      notify "Failed to connect" "$name"
    fi
    ;;
  "$ICON_DISCONNECT Disconnect")
    bt_ctl disconnect "$mac" >/dev/null 2>&1
    notify "Disconnected" "$name"
    ;;
  "$ICON_PAIRED Pair")
    if bt_ctl pair "$mac" >/tmp/rofi-bt-err 2>&1; then
      notify "Paired" "$name"
      bt_ctl trust "$mac" >/dev/null 2>&1
      bt_ctl connect "$mac" >/dev/null 2>&1
    else
      notify "Pairing failed" "$name"
    fi
    ;;
  "$ICON_TRUST Trust")
    bt_ctl trust "$mac" >/dev/null 2>&1
    notify "Trusted" "$name"
    ;;
  "$ICON_UNTRUST Untrust")
    bt_ctl untrust "$mac" >/dev/null 2>&1
    notify "Untrusted" "$name"
    ;;
  "$ICON_REMOVE Remove / Forget")
    bt_ctl remove "$mac" >/dev/null 2>&1
    notify "Removed" "$name"
    ;;
  *) ;;
  esac
  main_menu
}

main_menu() {
  if ! powered; then
    local choice
    choice="$(printf "%s\n%s\n" "$ICON_OFF Bluetooth: Off" "$ICON_ON Turn Bluetooth on" | rofi_menu "$ICON_BT Bluetooth")"
    [[ "$choice" == "$ICON_ON Turn Bluetooth on" ]] && toggle_power
    exit 0
  fi

  scan_devices

  local status_line="$ICON_ON Bluetooth: On"
  local toggle_label="$ICON_OFF Turn Bluetooth off"

  declare -A line_to_mac
  declare -A line_to_name
  declare -A line_to_paired
  declare -A line_to_connected

  local device_lines=""
  while IFS='|' read -r mac name paired connected; do
    [[ -z "$mac" ]] && continue
    local line
    line="$(format_menu_line "$mac" "$name" "$paired" "$connected")"
    device_lines+="$line"$'\n'
    line_to_mac["$line"]="$mac"
    line_to_name["$line"]="$name"
    line_to_paired["$line"]="$paired"
    line_to_connected["$line"]="$connected"
  done < <(list_devices)

  local menu
  menu="$(printf "%s\n%s\n%s\n%s" \
    "$status_line" \
    "$ICON_SCAN Scan again" \
    "$toggle_label" \
    "$device_lines")"

  local choice
  choice="$(printf "%s" "$menu" | rofi_menu "$ICON_BT Bluetooth")"
  [[ -z "$choice" ]] && exit 0

  case "$choice" in
  "$status_line") exit 0 ;;
  "$ICON_SCAN Scan again") main_menu ;;
  "$toggle_label") toggle_power ;;
  *)
    local mac="${line_to_mac[$choice]:-}"
    if [[ -z "$mac" ]]; then
      mac="$(extract_mac "$choice")"
    fi
    [[ -z "$mac" ]] && {
      main_menu
      exit 0
    }
    local name="${line_to_name[$choice]:-$mac}"
    local paired="${line_to_paired[$choice]:-n}"
    local connected="${line_to_connected[$choice]:-n}"
    device_action_menu "$mac" "$name" "$paired" "$connected"
    ;;
  esac
}

power_on
main_menu
