#!/usr/bin/env bash
# Memory bar-meter — Waybar custom module (color synced per level)

mem_info=$(cat /proc/meminfo)
total=$(echo "$mem_info" | awk '/MemTotal/ {print $2}')
avail=$(echo "$mem_info" | awk '/MemAvailable/ {print $2}')
used=$((total - avail))
pct=$((used * 100 / total))
total_g=$(awk "BEGIN {printf \"%.1f\", $total/1048576}")
used_g=$(awk "BEGIN {printf \"%.1f\", $used/1048576}")

# 10-step block-bar meter (low usage -> high usage)
bars=("󰾆" "󰾆" "󰾆" "󰾆" "󰾅" "󰾅" "󰾅" "󰓅" "󰓅" "󰓅")

# Matching 10-step color gradient: green -> yellow -> orange -> red
colors=("#8ec07c" "#98971a" "#b8bb26" "#d79921" "#fabd2f" "#fe8019" "#d65d0e" "#fb4934" "#cc241d" "#9d0006")

step=$((pct / 10))
[[ $step -gt 9 ]] && step=9

icon="${bars[$step]}"
color="${colors[$step]}"

# class kept for reference/hover states in CSS, color now handled inline
if [[ $pct -ge 70 ]]; then
  cls="critical"
else
  cls="normal"
fi

tooltip="󰍛  RAM  ${used_g}G / ${total_g}G\n  ${pct}% used"
text="<span color='${color}'>${icon}</span>"

printf '{"text":"%s", "tooltip":"%s", "class":"%s", "percentage":%d}\n' \
  "$text" "$tooltip" "$cls" "$pct"
