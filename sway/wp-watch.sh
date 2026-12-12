#!/bin/sh
# Freeze linux-wallpaperengine while a Steam game is running; resume afterwards.
while sleep 3; do
    if pgrep -f 'SteamLaunch AppId' >/dev/null; then
        pkill -STOP -x linux-wallpaper
    else
        pkill -CONT -x linux-wallpaper
    fi
done
