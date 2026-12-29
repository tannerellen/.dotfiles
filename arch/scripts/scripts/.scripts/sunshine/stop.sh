#!/bin/bash

WORKSTATION="MotherBrain"
SERVER="zebes"
SERVER_SCRIPT="scripts/stop-game-server.sh" # relative to home on the server

# On any other computer, ask the server to stop sunshine on the workstation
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


# Quit sunshine
flatpak kill dev.lizardbyte.app.Sunshine

# Allow sleep again
systemctl --user stop sunshine-awake.service

# Remove the virtual display
hyprctl output remove HEADLESS-1
