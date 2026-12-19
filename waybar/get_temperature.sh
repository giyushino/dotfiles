#!/bin/bash

# Get CPU temperature (works for most Linux distros)
cpu_temp=$(sensors | awk '/Core 0/ {print $3}' | tr -d '+°C')

# Get GPU temperature (NVIDIA), skipped while the dGPU is asleep on battery
if ~/.config/waybar/gpu_awake.sh; then
    gpu_temp="$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader,nounits)°C"
else
    gpu_temp=off
fi

# Print in the format expected by Waybar
echo "cpu ${cpu_temp}°C | gpu ${gpu_temp}"
