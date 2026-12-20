#!/usr/bin/env bash
sleep 2
killall -q polybar hover.sh
while pgrep -u $UID -x polybar >/dev/null; do sleep 0.5; done
nohup polybar main >/tmp/polybar.log 2>&1 &
nohup ~/.config/polybar/hover.sh >/dev/null 2>&1 &
