#!/bin/bash

# Maximum volume (1.0 = 100%)
max_volume=1.0

# Get current volume (strip % and any non-numeric chars)
volume_line=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
current_volume=$(echo "$volume_line" | grep -oP '\d+\.\d+')

# If parsing fails, exit
if [[ -z "$current_volume" ]]; then
    echo "Failed to get volume"
    exit 1
fi

# Compare and increase if under cap
if (( $(echo "$current_volume < $max_volume" | bc -l) )); then
    wpctl set-volume -l $max_volume @DEFAULT_AUDIO_SINK@ 5%+
fi
