#!/bin/bash

# Get current wallpaper from swww
WALLPAPER=$(swww query | grep -oP 'image: \K.*')

# Check if wallpaper was found
if [ -z "$WALLPAPER" ]; then
    echo "No wallpaper found from swww"
    exit 1
fi

# Update hyprlock config
HYPRLOCK_CONFIG="$HOME/.config/hypr/hyprlock.conf"

if [ -f "$HYPRLOCK_CONFIG" ]; then
    # Update the path line in hyprlock.conf
    sed -i "s|path = .*|path = $WALLPAPER|g" "$HYPRLOCK_CONFIG"
else
    echo "Hyprlock config not found at $HYPRLOCK_CONFIG"
    exit 1
fi
