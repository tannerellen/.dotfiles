#!/bin/bash

WORKSTATION="MotherBrain"
SERVER="zebes"
SERVER_SCRIPT="scripts/start-game-server.sh" # relative to home on the server

# On any other computer, ask the server to start sunshine on the workstation
if [[ "$HOSTNAME" != "$WORKSTATION" ]]; then
	# -t lets the server prompt for passwords too
	if [[ -t 0 ]]; then
		exec ssh -t "$SERVER" "$SERVER_SCRIPT"
	fi

	# Launched from a menu, so open a terminal and keep it open if something fails
	exec kitty -e bash -c \
		'ssh -t "$1" "$2" || { echo; read -n1 -srp "Failed. Press any key to close..."; }' \
		_ "$SERVER" "$SERVER_SCRIPT"
fi

# Wait for sunshine to quit and then clean up
cleanup() {
	systemctl --user stop sunshine-awake.service
	hyprctl output remove HEADLESS-1
}
trap cleanup EXIT

hyprctl output create headless HEADLESS-1
hyprctl eval 'hl.monitor({ output = "HEADLESS-1", mode = "1920x1080@120", position = "auto", scale = 1 })'

# Keep the system awake while streaming
systemd-run --user --unit=sunshine-awake --collect \
	systemd-inhibit --what=idle --who=Sunshine --why="Remote streaming" sleep infinity

# Launch sunshine
flatpak run dev.lizardbyte.app.Sunshine
