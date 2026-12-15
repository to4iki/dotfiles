#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

if [ "$SENDER" = "volume_change" ]; then
  volume="$INFO"
else
  settings="$(osascript -e 'get volume settings' 2>/dev/null || true)"
  case "$settings" in
    *"output muted:true"*) volume=0 ;;
    *) volume="$(printf '%s\n' "$settings" | sed -n 's/.*output volume:\([0-9]*\).*/\1/p')" ;;
  esac
fi

case "$volume" in
  ''|*[!0-9]*)
    sketchybar --set "$NAME" icon="$(printf '\xf3\xb0\x96\x81')" label="--"
    exit 0
    ;;
esac

if [ "$volume" -eq 0 ]; then
  icon="$(printf '\xf3\xb0\x96\x81')"
elif [ "$volume" -lt 30 ]; then
  icon="$(printf '\xf3\xb0\x95\xbf')"
elif [ "$volume" -lt 70 ]; then
  icon="$(printf '\xf3\xb0\x96\x80')"
else
  icon="$(printf '\xf3\xb0\x95\xbe')"
fi

sketchybar --set "$NAME" icon="$icon" label="${volume}%"
