#!/usr/bin/env bash
exec > /tmp/sunshine-launch.log 2>&1

mon="HEADLESS-1"
(( $# )) || { echo "usage: $0 command [args...]"; exit 1; }
cmd=$(printf '%q ' "$@")

if hyprctl monitors | grep -q "^Monitor $mon "; then
  hyprctl dispatch "hl.dsp.focus({ monitor = \"$mon\" })"
  hyprctl dispatch "hl.dsp.exec_cmd([==[$cmd]==], { monitor = \"$mon\" })"
else
  echo "$mon not found, launching normally"
  hyprctl dispatch "hl.dsp.exec_cmd([==[$cmd]==])"
fi
