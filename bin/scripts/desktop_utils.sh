#!/bin/bash
# Script to handle all my non-i3-specific utility scripts

# show a list of config files and edit one that's opened
configs () { 
    # Find configuration files in ~/.config
    configs=$(find ~/.config/ -type f -iname "config" -exec grep -Iq . {} \; -print)
    polybar=$(find ~/.config/ -type f -iname "config.ini")
    i3_scripts=$(find ~/.config/i3 -type f -iname "*.sh")
    i3_py_scripts=$(find ~/.config/i3 -type f -iname "*.py")
    rasi=$(find ~/.config/ -type f -iname "*.rasi")
    ncmpcpp=$(find ~/.config/ncmpcpp)
    alacritty=$(find ~/.config/alacritty/ -type f -iname "*.toml")
    picom=$(find ~/.config/ -type f -iname "picom.conf")

    # Pick choice using rofi dmenu mode
    choice=$(echo -e "${configs}\n${polybar}\n${rasi}\n${alacritty}\n${picom}\n${i3_scripts}\n${i3_py_scripts}" | rofi -dmenu -no-custom -p "config" -l 4)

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
    if [[ -n "$choice" ]]; then
        # NOTE: need to use script's full path here or it won't work
        # when run by i3
        ~/bin/scripts/setwallpaper "$choice"
    fi
}

startpolybar () {
    killall -q polybar
    # Start primary monitor bars first so that it gets the tray
    primary=$(polybar --list-monitors | grep "primary" | cut -d ":" -f1)
    MONITOR=$primary polybar --reload topbar-primary &
    # MONITOR=$primary polybar --reload wsbar-primary &
    # Start bars on non primary monitors
    for m in $(polybar --list-monitors | grep -v "primary" | cut -d ":" -f1); do
        MONITOR=$m polybar --reload topbar &
        # MONITOR=$m polybar --reload wsbar &
    done
}

# list of actions
configs=" configuration files"
tabletswitch=" toggle tablet display"
wallpaper=" wallpaper"
startpolybar=" restart polybar"
photos=" import photos"


# use rofi to choose
# no need to use -no-custom since it will just fall out of the case
# and exit
choice=$(echo -e "${configs}\n${startpolybar}\n${photos}\n${wallpaper}\n${tabletswitch}" | rofi -dmenu -p "utilities")

case "$choice" in
    *config*) configs ;;
    *tablet*) tabletswitch ;;
    *wallpaper*) wallpaper ;;
    *polybar*) startpolybar ;;
    *photos*) ~/bin/scripts/sortphotos ;;
esac
