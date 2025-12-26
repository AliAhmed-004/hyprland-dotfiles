#!/usr/bin/env bash

OPTIONS="  Lock
⏾  Suspend
󰍃  Logout
󰜉  Reboot
⏻  Shutdown"

CHOICE=$(printf "%s\n" "$OPTIONS" | rofi -dmenu -i -p "Power")

case "$CHOICE" in
"  Lock")
  ~/.config/hypr/scripts/sync-hyprlock-wallpaper.sh
  hyprlock
  ;;
"⏾  Suspend")
  ~/.config/hypr/scripts/sync-hyprlock-wallpaper.sh
  hyprlock &
  sleep 0.5
  systemctl suspend
  ;;
"󰍃  Logout")
  hyprctl dispatch exit
  ;;
"󰜉  Reboot")
  systemctl reboot
  ;;
"⏻  Shutdown")
  systemctl poweroff
  ;;
esac
