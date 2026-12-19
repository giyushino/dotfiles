#!/bin/sh
# Exit 0 if nvidia-smi may be called. nvidia-smi wakes the dGPU, so on battery
# (or with power-saver forced) only allow it when some other process is already using the card.
dev=/sys/bus/pci/devices/0000:01:00.0
[ "$(cat /sys/class/power_supply/BAT0/status)" = Discharging ] || [ "$(cat ~/.local/state/power-saver/forced 2>/dev/null)" = 1 ] || exit 0
[ "$(cat $dev/power/runtime_status)" = active ] || exit 1
for fd in $(find /proc/[0-9]*/fd -lname '/dev/nvidia*' 2>/dev/null); do
    pid=${fd#/proc/}; pid=${pid%%/*}
    [ "$(cat /proc/$pid/comm 2>/dev/null)" != nvidia-smi ] && exit 0
done
exit 1
