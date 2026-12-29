#!/usr/bin/env bash
read -r W H R < <(hyprctl monitors -j |
  jq -r '.[] | select(.focused) | "\(.width) \(.height) \(.refreshRate|round)"')
exec gamescope -w "$W" -h "$H" -W "$W" -H "$H" -r "$R" -f -- "$@"
