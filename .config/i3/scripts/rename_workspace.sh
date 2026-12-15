#!/bin/bash

# Open a prompt to rename the current workspace, preserving the number.
WSNUMBER=$(i3-msg -t get_workspaces | jq '.[] | select(.focused==true).name' | cut -d"\"" -f2 | cut -d ":" -f1)
NEWNAME=$(rofi -theme-str 'window {width: 20%;}' -dmenu -l 0 -p "rename workspace")
if [[ ! "${NEWNAME}" =~ ^[0-9]+: && -n $NEWNAME ]] ; then
        NEWNAME="${WSNUMBER}:${NEWNAME}"
fi
echo $NEWNAME
i3-msg "rename workspace to \"${NEWNAME}\""
