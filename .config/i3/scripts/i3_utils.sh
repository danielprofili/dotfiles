#!/bin/bash
# Script to handle i3 specific utility scripts

i3reload () {
    i3-msg reload
}

# show a list of key bindings
keybinds () { 
    # Get bindings from i3 config file
    mod=$(grep '^set $mod ' ~/.config/i3/config | cut -f3- -d" " | sed "s/Mod4/S/" | sed "s/Mod1/Alt/")
    echo $mod
    binds=$(grep '^bindsym' ~/.config/i3/config | sed "s/\$mod/${mod}/" | cut -f2- -d" ")
    # keys=$(echo "${binds}" | cut -f2 -d" ")
    # cmds=$(echo "${binds}" | cut -f3- -d" ")

    # Pick choice using rofi dmenu mode
    choice=$(echo -e "${binds}" | rofi -dmenu -i)
    cmd=$(echo "${choice}" | cut -f2- -d" ")
    echo $cmd

    # Only run it if choice is nonempty
    if [ -n "$choice" ]; then
        i3-msg "$cmd"
    fi
}

# Use rofi to select the action to do
keys=" view keybindings"
reload=" reload config"

choice=$(echo -e "${keys}\n${reload}\n" | rofi -dmenu -i -p "i3 utilities")

case "$choice" in
    *key*) keybinds ;;
    *reload*) i3reload ;;
esac
