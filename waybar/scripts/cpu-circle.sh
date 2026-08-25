#!/usr/bin/env bash
# CPU circle progress — Waybar custom module
# Uses Nerd Font powerline circle chars as progress ring
# Icon color interpolates green -> red based on usage

usage=$(grep -o "^[^ ]*" /proc/loadavg | awk '{printf "%d", $1 * 10}')
cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1 | cut -d',' -f1 | awk '{printf "%d", $1}')

# Circle fill chars (0–10 steps using Nerd Font)
circles=("󰝦" "󰪞" "󰪟" "󰪠" "󰪡" "󰪢" "󰪣" "󰪤" "󰪥" "󰪥" "󰪥")
step=$((cpu / 10))
[[ $step -gt 10 ]] && step=10
icon="${circles[$step]}"

# --- Green -> Red interpolation ---
# 0%   = green  (0,255,0)
# 50%  = yellow (255,255,0)
# 100% = red    (255,0,0)
pct=$cpu
[[ $pct -gt 100 ]] && pct=100

if [[ $pct -le 50 ]]; then
  r=$((pct * 255 / 50))
  g=255
else
  r=255
  g=$((255 - (pct - 50) * 255 / 50))
fi
b=0
hexcolor=$(printf "#%02x%02x%02x" "$r" "$g" "$b")

# Color class based on usage (still useful for CSS state hooks)
if [[ $cpu -ge 85 ]]; then
  cls="critical"
elif [[ $cpu -ge 60 ]]; then
  cls="warning"
elif [[ $cpu -ge 30 ]]; then
  cls="moderate"
else
  cls="normal"
fi

# Pango markup for the icon color
text="<span color='${hexcolor}'>${icon}</span>"

tooltip="󰻠  CPU  ${cpu}%\n  Load: $(cat /proc/loadavg | cut -d' ' -f1-3)"

printf '{"text":"%s", "tooltip":"%s", "class":"%s", "percentage":%d}\n' \
  "$text" "$tooltip" "$cls" "$cpu"
