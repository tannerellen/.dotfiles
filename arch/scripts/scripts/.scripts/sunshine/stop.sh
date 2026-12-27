#!/bin/bash
# Quit sunshine
flatpak kill dev.lizardbyte.app.Sunshine

# Allow sleep again
systemctl --user stop sunshine-awake.service

# Remove the virtual display
hyprctl output remove HEADLESS-1
