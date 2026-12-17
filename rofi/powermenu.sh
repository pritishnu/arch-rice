#!/usr/bin/bash

chosen=$(printf "Power Off\0icon\x1fsystem-shutdown\nRestart\0icon\x1fsystem-reboot\nSuspend\0icon\x1fsystem-suspend\nLog out\0icon\x1fsystem-log-out\n" \
    | rofi -dmenu -i -l 4 -p "" -show-icons -theme-str 'window {width: 190px;} inputbar {enabled: false;}')

case "$chosen" in
    "Power Off") systemctl poweroff ;;
    "Restart")   systemctl reboot ;;
    "Suspend")   systemctl suspend ;;
    "Log out")   hyprctl dispatch exit ;;
    *) exit 1 ;;
esac
