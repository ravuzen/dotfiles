#!/usr/bin/env bash
if pgrep -u $UID -x polybar >/dev/null; then
    killall -q polybar hover.sh
else
    nohup polybar main >/tmp/polybar.log 2>&1 &
    nohup ~/.config/polybar/hover.sh >/dev/null 2>&1 &
fi
