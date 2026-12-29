#!/usr/bin/env bash
# Usage: gamescope.sh [-m MAX_HEIGHT] command...

MAX=0
if [[ "$1" == "-m" ]]; then
	if [[ ! "$2" =~ ^[1-9][0-9]*$ ]]; then
		echo "Usage: ${0##*/} [-m MAX_HEIGHT] command..." >&2
		exit 1
	fi
	MAX=$2
	shift 2
fi

read -r W H R < <(hyprctl monitors -j |
	jq -r '.[] | select(.focused) | "\(.width) \(.height) \(.refreshRate|round)"')

# Game resolution defaults to native, capped at MAX with the aspect ratio kept
GW=$W
GH=$H
if (( MAX > 0 && H > MAX )); then
	GH=$MAX
	GW=$(( W * MAX / H / 2 * 2 )) # round down to an even width
fi

exec gamescope -w "$GW" -h "$GH" -W "$W" -H "$H" -r "$R" -f -- "$@"
