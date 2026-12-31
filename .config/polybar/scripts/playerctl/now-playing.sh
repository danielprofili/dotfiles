#!/usr/bin/env bash
# Now-playing line for polybar. Waits for player events instead of polling.

paused_icon="▶"
playing_icon="⏸"
width=18            # title characters shown (icon + space add 2 more)
delay=0.6           # seconds per scroll step
separator="  •  "   # shown between the end of a title and its repeat

playerctl --follow -i vlc,firefox metadata --format '{{status}} {{artist}} - {{title}}' 2>/dev/null |
{
    status="" text="" pos=0

    while true; do
        # Only wake up on a timer when there is something to scroll.
        if [[ $status == Playing || $status == Paused ]] && (( ${#text} > width )); then
            read -r -t "$delay" line
        else
            read -r line
        fi
        result=$?

        if (( result == 0 )); then          # the player sent an update
            read -r status new_text <<< "$line"
            new_text=${new_text#- }         # no artist: drop the leading dash
            new_text=${new_text//%\{/%(}    # stop titles being read as polybar tags
            if [[ $new_text != "$text" ]]; then
                text=$new_text
                pos=0
            fi
        elif (( result > 128 )); then       # timer ran out: scroll one step
            pos=$(( (pos + 1) % (${#text} + ${#separator}) ))
        else                                # playerctl exited
            break
        fi

        case "$status" in
            Playing) icon=$playing_icon ;;
            Paused)  icon=$paused_icon ;;
            *)       echo ""; continue ;;   # stopped, or no player open
        esac

        if (( ${#text} > width )); then
            loop="$text$separator$text"
            shown=${loop:pos:width}
        else
            shown=$text
        fi
        printf '%s %s\n' "$icon" "$shown"
    done
}
