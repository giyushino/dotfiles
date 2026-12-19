#!/bin/sh
# Power draw in watts from BAT0 power_now, only while discharging.
# On AC there's no whole-system sensor, so print an empty line to hide the module.
bat=/sys/class/power_supply/BAT0
interval=5

while :; do
    if [ "$(cat "$bat/status")" = "Discharging" ]; then
        awk -v uw="$(cat "$bat/power_now")" 'BEGIN { printf "pwr %.1fW\n", uw / 1000000 }'
    else
        echo
    fi
    sleep $interval
done
