#!/usr/bin/env bash
HIDDEN=0
sleep 2

while pgrep -u $UID -x polybar >/dev/null; do
    Y=$(xdotool getmouselocation --shell 2>/dev/null | awk -F= '/^Y=/{print $2}')
    
    if [ -n "$Y" ]; then
        if [ "$HIDDEN" -eq 1 ]; then
            if [ "$Y" -le 4 ]; then
                polybar-msg cmd show >/dev/null 2>&1
                HIDDEN=0
            else
                sleep 0.4
                continue
            fi
        else
            if [ "$Y" -gt 52 ]; then
                polybar-msg cmd hide >/dev/null 2>&1
                HIDDEN=1
            fi
        fi
    fi
    sleep 0.1
done
