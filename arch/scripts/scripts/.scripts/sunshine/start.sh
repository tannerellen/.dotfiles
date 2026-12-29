#!/bin/bash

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
