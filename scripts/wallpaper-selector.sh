#!/bin/bash

# Directory containing wallpapers
WALLPAPER_DIR="$HOME/.config/wallpapers"

# Check if directory exists
if [ ! -d "$WALLPAPER_DIR" ]; then
    echo "Wallpaper directory not found: $WALLPAPER_DIR"
    exit 1
fi

# Get list of image files
cd "$WALLPAPER_DIR" || exit 1

# Enable nullglob to handle no matches gracefully
shopt -s nullglob

# Build the rofi options with image previews
OPTIONS=""
for img in *.png; do
    OPTIONS="${OPTIONS}${img}\x00icon\x1f${WALLPAPER_DIR}/${img}\n"
done

# Show rofi menu with image previews
CHOICE=$(echo -en "$OPTIONS" | rofi -dmenu -i -p "Select Wallpaper" -show-icons -theme-str 'element-icon { size: 5em; } listview { lines: 3; }')

# If user selected something, apply the wallpaper
if [ -n "$CHOICE" ]; then
    "$HOME/.local/bin/wall" "${WALLPAPER_DIR}/${CHOICE}"

    # notify user
    notify-send "Wallpaper Changed" "New wallpaper: $CHOICE"
else
    notify-send "No wallpaper selected."
fi
