#!/bin/bash
hidden=0
while true; do
    win=$(xprop -root _NET_ACTIVE_WINDOW 2>/dev/null | sed -n 's/.*# \(0x[0-9a-f]*\).*/\1/p')
    if [ -n "$win" ] && [ "$win" != "0x0" ] && xprop -id "$win" _NET_WM_STATE 2>/dev/null | grep -q "_NET_WM_STATE_FULLSCREEN"; then
        if [ $hidden -eq 0 ]; then
            polybar-msg cmd hide >/dev/null 2>&1
            hidden=1
        fi
    else
        if [ $hidden -eq 1 ]; then
            polybar-msg cmd show >/dev/null 2>&1
            hidden=0
        fi
    fi
    sleep 1
done
