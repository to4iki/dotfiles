#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

cpu="$(top -l 1 -n 0 | awk '/CPU usage/ { gsub(/%/, "", $3); gsub(/%/, "", $5); printf "%.0f", $3 + $5 }')"
sketchybar --set "$NAME" label="${cpu}%"
