#!/usr/bin/env bash
exec > /tmp/sunshine-close.log 2>&1

steam steam://close/bigpicture
sleep 3
hyprctl dispatch 'hl.dsp.window.close({ window = "class:^(steam)$" })'
