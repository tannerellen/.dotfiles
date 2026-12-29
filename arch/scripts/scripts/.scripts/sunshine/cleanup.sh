#!/bin/bash
# Undo what start.sh set up. Called by both start.sh and stop.sh, so it's safe to run twice.

# First real monitor that is currently enabled
real_monitor() {
	hyprctl monitors -j | jq -r '[.[].name | select(test("^(HEADLESS|FALLBACK)") | not)][0] // empty'
}

# Allow sleep again
systemctl --user stop sunshine-awake.service 2>/dev/null

# Bring the real monitor back first if it was turned off for streaming
if [[ -z "$(real_monitor)" ]]; then
	hyprctl reload
	for _ in {1..20}; do
		[[ -n "$(real_monitor)" ]] && break
		sleep 0.25
	done
fi

# Remove the virtual display, then focus the real one
hyprctl output remove HEADLESS-1
monitor=$(real_monitor)
if [[ -z "$monitor" ]]; then
	echo "No real monitor came back" >&2
	exit 1
fi
hyprctl dispatch "hl.dsp.focus({ monitor = \"$monitor\" })"
