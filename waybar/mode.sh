#!/bin/bash

#last_word=$(asusctl profile -p | tail -n +2 | awk '{print $nf}' | tr '[:upper:]' '[:lower:]')
#echo "$last_word"

last_word=$(asusctl profile get 2>&1 | grep -F 'Active profile' | awk '{print tolower($NF)}')
[ "$(cat ~/.local/state/power-saver/forced 2>/dev/null)" = 1 ] && last_word="$last_word + saver"
echo "$last_word"
