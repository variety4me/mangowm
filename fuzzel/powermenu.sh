#!/bin/bash

SELECTION="$(printf " Lock\n󰍃 Log out\n󰜉 Reboot\n Shutdown" | fuzzel --dmenu --minimal-lines --no-icons -p "󰿅 :")"

case $SELECTION in
	*"Lock")
		swaylock ;;
	*"Log out")
		if [[ "$XDG_CURRENT_DESKTOP" == *"niri"* ]]; then
			niri msg action quit
		else
			mmsg dispatch quit
		fi
		;;
	*"Reboot")
		systemctl reboot ;;
	*"Shutdown")
		systemctl poweroff ;;
esac