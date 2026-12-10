#!/bin/bash
sleep 3
killall -q polybar
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.2; done
polybar main >> /tmp/polybar.log 2>&1 &
pkill -f fullscreen-hide.sh
~/.config/polybar/fullscreen-hide.sh &
