#!/bin/bash

# echo $(/home/daniel/.config/polybar/scripts/playerctl/playerct --follow metadata --format " {{ artist }} - {{ title }}")

paused_icon="▶"
playing_icon="⏸"
max_length=40
 
playerctl --follow metadata --format '{{status}} {{artist}} - {{title}}' 2>/dev/null |
while read -r status text; do
    case "$status" in
        Playing) icon=$playing_icon ;;
        Paused)  icon=$paused_icon ;;
        *)       echo ""; continue ;;   # stopped, or no player open
    esac
 
    text=${text#- }                     # no artist: drop the leading dash
    if (( ${#text} > max_length )); then
        text="${text:0:max_length}…"
    fi
    text=${text//%\{/% \{}              # stop titles being read as polybar tags
 
    printf '%s %s\n' "$icon" "$text"
done
