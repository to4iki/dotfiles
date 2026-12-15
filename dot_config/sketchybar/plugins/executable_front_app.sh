#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

font=".AppleSystemUIFont:Bold:13.0"

if [ "$SENDER" = "front_app_switched" ]; then
  sketchybar --set "$NAME" label="$INFO" label.font="$font"
  exit 0
fi

app="$(aerospace list-windows --focused --format '%{app-name}' 2>/dev/null | head -n 1 || true)"
sketchybar --set "$NAME" label="$app" label.font="$font"
