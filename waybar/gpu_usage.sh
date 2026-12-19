#!/bin/sh
if ~/.config/waybar/gpu_awake.sh; then
    nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits | awk '{print "gpu " $1 "%"}'
else
    echo "gpu off"
fi
