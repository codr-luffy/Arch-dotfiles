#!/usr/bin/env bash
#
# rofi-wifi-manager.sh
# A rofi-based WiFi manager using nmcli (NetworkManager).
# Scan, connect, disconnect, toggle radio, forget saved networks — all from rofi.
#
# Deps: networkmanager (nmcli), rofi, a Nerd Font for icons (optional but matches your setup)
#
# Usage:
#   ./rofi-wifi-manager.sh
#   Bind it to a key in Hyprland, e.g.:
#     bind = $mainMod, W, exec, ~/.config/hypr/scripts/rofi-wifi-manager.sh

set -euo pipefail

ROFI_THEME="~/.config/rofi/launchers/type-4/style-6.rasi" # optional: path to a .rasi theme
IFACE_ICON_WIFI=""                                        # nf-fa-wifi
ICON_ON="󰤨"
ICON_OFF="󰤭"
ICON_LOCK=""
ICON_CONNECTED="󰤥"
ICON_BACK="󰁍"
ICON_REFRESH="󰑐"
ICON_FORGET="󰆴"
ICON_DISCONNECT="󰤮"

notify() {
  command -v notify-send >/dev/null 2>&1 && notify-send -a "WiFi" "$1" "${2:-}" || true
}

rofi_menu() {
  local prompt="$1"
  if [[ -n "$ROFI_THEME" ]]; then
    rofi -dmenu -i -p "$prompt" -theme "$ROFI_THEME"
  else
    rofi -dmenu -i -p "$prompt" \
      -theme-str 'window {width: 420px;}' \
      -theme-str 'listview {lines: 10;}'
  fi
}

# Ask for a password via rofi (masked input)
rofi_password() {
  local prompt="$1"
  rofi -dmenu -password -i -p "$prompt" -theme-str 'window {width: 380px;}'
}

wifi_enabled() {
  [[ "$(nmcli -fields WIFI radio)" == *enabled* ]]
}

toggle_wifi() {
  if wifi_enabled; then
    nmcli radio wifi off
    notify "WiFi turned off"
  else
    nmcli radio wifi on
    sleep 1
    notify "WiFi turned on"
  fi
  main_menu
}

get_active_ssid() {
  nmcli -t -fields active,ssid dev wifi | awk -F: '$1=="yes"{print $2; exit}'
}

scan_networks() {
  nmcli device wifi rescan >/dev/null 2>&1 || true
  sleep 1
}

list_networks() {
  local active
  active="$(get_active_ssid)"

  # SSID:SIGNAL:SECURITY  — dedupe by ssid, keep strongest signal
  nmcli -t -fields SSID,SIGNAL,SECURITY dev wifi list |
    awk -F: '$1!="" {print}' |
    sort -t: -k2 -nr |
    awk -F: '!seen[$1]++' |
    while IFS=: read -r ssid signal security; do
      local icon="$ICON_LOCK"
      [[ -z "$security" || "$security" == "--" ]] && icon="$ICON_OFF"

      local bar="$ICON_OFF"
      if ((signal >= 80)); then
        bar="$ICON_ON"
      elif ((signal >= 55)); then
        bar="󰤥"
      elif ((signal >= 30)); then
        bar="󰤢"
      else
        bar="󰤟"
      fi

      local mark=" "
      [[ "$ssid" == "$active" ]] && mark="$ICON_CONNECTED "

      printf "%s%s  %-28s (%s%%) %s\n" "$mark" "$bar" "$ssid" "$signal" "$icon"
    done
}

connect_to() {
  local ssid="$1"
  local security
  security="$(nmcli -t -fields SSID,SECURITY dev wifi list | awk -F: -v s="$ssid" '$1==s{print $2; exit}')"

  # Already saved? just bring it up
  if nmcli -t -fields NAME connection show | grep -Fxq "$ssid"; then
    if nmcli connection up "$ssid" >/tmp/rofi-wifi-err 2>&1; then
      notify "Connected" "$ssid"
    else
      notify "Failed to connect" "$(cat /tmp/rofi-wifi-err)"
    fi
    return
  fi

  if [[ -z "$security" || "$security" == "--" ]]; then
    if nmcli device wifi connect "$ssid" >/tmp/rofi-wifi-err 2>&1; then
      notify "Connected" "$ssid"
    else
      notify "Failed to connect" "$(cat /tmp/rofi-wifi-err)"
    fi
  else
    local pass
    pass="$(rofi_password "Password for $ssid")"
    [[ -z "$pass" ]] && return
    if nmcli device wifi connect "$ssid" password "$pass" >/tmp/rofi-wifi-err 2>&1; then
      notify "Connected" "$ssid"
    else
      notify "Failed to connect" "Wrong password or network error"
    fi
  fi
}

disconnect_current() {
  local dev
  dev="$(nmcli -t -fields DEVICE,TYPE dev status | awk -F: '$2=="wifi"{print $1; exit}')"
  if [[ -n "$dev" ]]; then
    nmcli device disconnect "$dev" >/dev/null 2>&1
    notify "Disconnected"
  fi
  main_menu
}

forget_network() {
  local saved chosen ssid
  saved="$(nmcli -t -fields NAME,TYPE connection show | awk -F: '$2=="802-11-wireless"{print $1}')"
  [[ -z "$saved" ]] && {
    notify "No saved networks"
    main_menu
    return
  }

  chosen="$(printf "%s\n%s\n" "$ICON_BACK Back" "$saved" | rofi_menu "Forget which network?")"
  [[ -z "$chosen" || "$chosen" == "$ICON_BACK Back" ]] && {
    main_menu
    return
  }

  nmcli connection delete "$chosen" >/dev/null 2>&1
  notify "Forgotten" "$chosen"
  main_menu
}

main_menu() {
  local status_line toggle_label
  if wifi_enabled; then
    status_line="$ICON_ON WiFi: On"
    toggle_label="$ICON_OFF Turn WiFi off"
  else
    status_line="$ICON_OFF WiFi: Off"
    toggle_label="$ICON_ON Turn WiFi on"
  fi

  local active
  active="$(get_active_ssid)"
  [[ -n "$active" ]] && status_line="$ICON_CONNECTED Connected: $active"

  if ! wifi_enabled; then
    local choice
    choice=$(printf "%s\n%s\n" "$status_line" "$toggle_label" | rofi_menu "WiFi")
    [[ "$choice" == "$toggle_label" ]] && toggle_wifi
    exit 0
  fi

  scan_networks
  local networks
  networks="$(list_networks)"

  local menu
  menu="$(printf "%s\n%s\n%s\n%s\n%s\n%s\n" \
    "$status_line" \
    "$ICON_REFRESH Rescan" \
    "$toggle_label" \
    "$ICON_DISCONNECT Disconnect" \
    "$ICON_FORGET Forget a network" \
    "$networks")"

  local choice
  choice="$(printf "%s" "$menu" | rofi_menu "$IFACE_ICON_WIFI WiFi")"
  [[ -z "$choice" ]] && exit 0

  case "$choice" in
  "$status_line") exit 0 ;;
  "$ICON_REFRESH Rescan") main_menu ;;
  "$toggle_label") toggle_wifi ;;
  "$ICON_DISCONNECT Disconnect") disconnect_current ;;
  "$ICON_FORGET Forget a network") forget_network ;;
  *)
    # strip the leading icons/mark and trailing "(xx%) icon" to recover raw SSID
    ssid="$(sed -E 's/^[^ ]+ +[^ ]+  //; s/ +\([0-9]+%\).*$//' <<<"$choice")"
    connect_to "$ssid"
    ;;
  esac
}

main_menu
