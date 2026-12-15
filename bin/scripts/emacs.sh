#!/bin/bash
# Script to handle all my emacs actions

# Launch a blank frame
# Start the client if it's not already there
launch () { 
    emacsclient -c "$@" 
    if [ "$?" -eq 1 ]
    then
        emacs --daemon
        emacsclient -c "$@"
    fi
}

# Launch a capture frame
capture () {
    emacsclient -c -F '(quote (name . "capture popup"))' -e '(activate-capture-frame)'
}

agenda () {
    emacsclient -c -F '(quote (name . "agenda popup"))' -e '(activate-agenda-frame)'
}

# Use rofi to select the action to do
agenda=" agenda"
capture=" capture"
launch=" empty"

choice=$(echo -e "${launch}\n${capture}\n${agenda}" | rofi -dmenu -p "emacs actions")

case "$choice" in
    *empty*) launch ;;
    *capture*) capture ;;
    *agenda*) agenda ;;
esac
