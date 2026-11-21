#!/bin/bash
# script to toggle strawberry visibility as a floating window in i3

win=$(xdotool getactivewindow getwindowclassname)
# echo $win > ~/bin/log

if [ "$win" == "Strawberry" ]; then
    # echo "killing" > ~/bin/log
    i3-msg kill
else
    # echo "starting" > ~/bin/log
    strawberry
fi
