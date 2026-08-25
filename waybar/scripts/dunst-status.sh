#!/bin/bash

paused=$(dunstctl is-paused)
count=$(dunstctl count waiting)

if [ "$paused" = "true" ]; then
  if [ "$count" -gt 0 ]; then
    echo '{"text": "󱅬", "tooltip": "DND: '"$count"' notifications waiting", "class": "dnd-notification"}'
  else
    echo '{"text": "󰂛 ", "tooltip": "Do Not Disturb", "class": "dnd-none"}'
  fi
else
  if [ "$count" -gt 0 ]; then
    echo '{"text": "󱅫 ", "tooltip": "'"$count"' notifications", "class": "notification"}'
  else
    echo '{"text": "󰂚 ", "tooltip": "No notifications", "class": "none"}'
  fi
fi
