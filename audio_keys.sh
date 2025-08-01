#!/bin/bash
# audio_keys.sh written by Gavin Coady 2025.
# For the purposes of enabling the audio function keys and managing the audio mute light.
# Tested on the HP EliteBook 2570p running the Hyprland WM on Arch.

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <up|down|toggleMute>"
    exit 1
fi

# Variables
DIRECTION="$1"

# Constants
UNMUTE=0
MUTE=1
SPEAKER="@DEFAULT_AUDIO_SINK@"
STEP="5%"
VOLUME_ZERO="Volume: 0.00"

# Raise volume and unmute
if [ "$DIRECTION" == "up" ]; then
    wpctl set-mute "$SPEAKER" "$UNMUTE"
    wpctl set-volume -l 1 "$SPEAKER" "$STEP+"

# Lower volume and possibly mute
elif [ "$DIRECTION" == "down" ]; then
    wpctl set-volume "$SPEAKER" "$STEP-"
    
    # Check if volume is 0
    CURRENT_VOL=$(wpctl get-volume "$SPEAKER")
    if echo "$CURRENT_VOL" | grep -q "0.00"; then
        wpctl set-mute "$SPEAKER" "$MUTE"
    fi
elif [ "$DIRECTION" == "toggleMute" ]; then
    wpctl set-mute "$SPEAKER" toggle
else
    echo "Invalid direction: use 'up' or 'down' or 'toggleMute'"
    exit 1
fi

exit 0

