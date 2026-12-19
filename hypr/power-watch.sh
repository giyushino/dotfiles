#!/bin/bash
# Applies user-level power savings: keyboard backlight, bluetooth (only if
# nothing is connected), Hyprland blur/shadows and the eDP-1 refresh rate.
# Saver mode is active on battery, or on AC when forced with `power-saver on`.
# Started from hyprland.lua; `power-watch.sh --apply` re-evaluates once.

KBD_ON_BATTERY=1
kbd=asus::kbd_backlight
forced_file=$HOME/.local/state/power-saver/forced
state_dir=${XDG_RUNTIME_DIR:-/tmp}/power-watch
mkdir -p "$state_dir"

forced() { [ "$(cat "$forced_file" 2>/dev/null)" = 1 ]; }
discharging() { [ "$(cat /sys/class/power_supply/BAT0/status)" = Discharging ]; }
mode() { if discharging || forced; then echo saver; else echo normal; fi; }
profile() { asusctl profile get 2>/dev/null | awk '/Active profile/ {print $NF}'; }

apply() {
    if [ "$1" = saver ]; then
        cur=$(brightnessctl -d $kbd get)
        if [ "$cur" -gt $KBD_ON_BATTERY ]; then
            echo "$cur" > "$state_dir/kbd"
            brightnessctl -q -d $kbd set $KBD_ON_BATTERY
        fi
        if ! rfkill -n -o SOFT list bluetooth | grep -q '^blocked' && [ -z "$(bluetoothctl devices Connected)" ]; then
            rfkill block bluetooth && touch "$state_dir/bt"
        fi
        hyprctl -q eval 'hl.config({ decoration = { blur = { enabled = false }, shadow = { enabled = false } } })
            hl.monitor({ output = "eDP-1", mode = "2560x1600@60.0", position = "0x0", scale = 1.0 })'
    else
        [ -f "$state_dir/kbd" ] && brightnessctl -q -d $kbd set "$(cat "$state_dir/kbd")" && rm "$state_dir/kbd"
        [ -f "$state_dir/bt" ] && rfkill unblock bluetooth && rm "$state_dir/bt"
        hyprctl -q eval 'hl.config({ decoration = { blur = { enabled = true }, shadow = { enabled = true } } })
            hl.monitor({ output = "eDP-1", mode = "2560x1600@240.0", position = "0x0", scale = 1.0 })'
    fi
}

# asusd picks the profile itself on plug/unplug; only override it while
# forced on AC, and put back what was there when the override ends.
sync_profile() {
    if forced && ! discharging; then
        cur=$(profile)
        if [ "$cur" != Quiet ]; then
            [ -f "$state_dir/profile" ] || echo "$cur" > "$state_dir/profile"
            asusctl profile set Quiet >/dev/null
        fi
    elif [ -f "$state_dir/profile" ]; then
        discharging || asusctl profile set "$(cat "$state_dir/profile")" >/dev/null
        rm "$state_dir/profile"
    fi
}

sync() {
    now=$(mode)
    if [ "$now" != "$(cat "$state_dir/mode" 2>/dev/null)" ]; then
        apply "$now"
        echo "$now" > "$state_dir/mode"
    fi
    sync_profile
    pkill -RTMIN+8 --older 5 -x waybar
}

if [ "$1" = --apply ]; then
    sync
    exit
fi

rm -f "$state_dir/mode"
sync
udevadm monitor --udev --subsystem-match=power_supply | while read -r _; do
    sleep 2
    sync
done
