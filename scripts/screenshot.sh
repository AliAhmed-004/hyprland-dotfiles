#!/usr/bin/env bash

set -o pipefail

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

FILE="$DIR/$(date '+%Y-%m-%d_%H-%M-%S').png"

if grim -g "$(slurp)" "$FILE"; then
  notify-send -t 3000 "Screenshot saved" "$FILE"
else
  exit 1
fi
