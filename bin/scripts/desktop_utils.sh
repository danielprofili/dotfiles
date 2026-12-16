#!/bin/bash
# Script to handle all my non-i3-specific utility scripts

# show a list of config files and edit one that's opened
configs () { 
    # Find configuration files in $XDG_HOME
    configs=$(find ~/.config/ -type f -iname "config" -exec grep -Iq . {} \; -print)
    polybar=$(find ~/.config/ -type f -iname "config.ini")
    i3_scripts=$(find ~/.config/i3 -type f -iname "*.sh")
    i3_py_scripts=$(find ~/.config/i3 -type f -iname "*.py")
    rasi=$(find ~/.config/ -type f -iname "*.rasi")
    ncmpcpp=$(find ~/.config/ncmpcpp)
    alacritty=$(find ~/.config/alacritty/ -type f -iname "*.toml")
    picom=$(find ~/.config/ -type f -iname "picom.conf")

    # Pick choice using rofi dmenu mode
    choice=$(echo -e "${configs}\n${polybar}\n${rasi}\n${alacritty}\n${picom}\n${i3_scripts}\n${i3_py_scripts}" | rofi -dmenu)

    # Only open emacs if choice is nonempty
    if [ -n "$choice" ]; then
        emacsclient -c "$choice"
    fi
}

# switch the monitor wacom is on
tabletswitch () {
    statefile="/tmp/wacom_display_state"
    [ ! -f "$statefile" ] && echo "0" > "$statefile"
    read disp < "$statefile"

    disp=$(cat tablet_state)
    # echo $disp
    if [ $disp == 0 ]
    then
        disp=1
    else
        disp=0
    fi
    echo $disp > "$statefile"

    xsetwacom --set "HUION Huion Tablet Pen stylus" MapToOutput HEAD-$disp
}

# choose a wallpaper and load it into wal
wallpaper () {
    FOLDER=~/Pictures/wallpapers

    choice=$(nsxiv -frotb $FOLDER/*)
    echo $choice
    # wal-fill "$choice"
    if [[ -n "$choice" ]]; then
        # NOTE: need to use script's full path here or it won't work
        # when run by i3
        ~/bin/scripts/setwallpaper "$choice"
    fi
}

# Use rofi to select the action to do
configs=" configuration files"
tabletswitch=" toggle tablet display"
wallpaper=" wallpaper"

choice=$(echo -e "${configs}\n${tabletswitch}\n${wallpaper}" | rofi -dmenu -p "utilities")

case "$choice" in
    *config*) configs ;;
    *tablet*) tabletswitch ;;
    *wallpaper*) wallpaper ;;
esac
