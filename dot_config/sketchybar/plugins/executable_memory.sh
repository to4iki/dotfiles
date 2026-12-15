#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

mem="$(memory_pressure | awk '/System-wide memory free percentage/ { gsub(/%/, "", $5); print 100 - $5 }')"
sketchybar --set "$NAME" label="${mem}%"
