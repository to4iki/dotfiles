#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

output="$(pmset -g batt)"
percentage="$(printf '%s\n' "$output" | grep -Eo '[0-9]+%' | head -n 1 | tr -d '%')"
[ -z "$percentage" ] && exit 0

case "$percentage" in
  100) icon="$(printf '\xf3\xb0\x81\xb9')" ;;
  9[0-9]) icon="$(printf '\xf3\xb0\x82\x82')" ;;
  8[0-9]) icon="$(printf '\xf3\xb0\x82\x81')" ;;
  7[0-9]) icon="$(printf '\xf3\xb0\x82\x80')" ;;
  6[0-9]) icon="$(printf '\xf3\xb0\x81\xbf')" ;;
  5[0-9]) icon="$(printf '\xf3\xb0\x81\xbe')" ;;
  4[0-9]) icon="$(printf '\xf3\xb0\x81\xbd')" ;;
  3[0-9]) icon="$(printf '\xf3\xb0\x81\xbc')" ;;
  2[0-9]) icon="$(printf '\xf3\xb0\x81\xbb')" ;;
  1[0-9]) icon="$(printf '\xf3\xb0\x81\xba')" ;;
  *) icon="$(printf '\xf3\xb0\x82\x8e')" ;;
esac

if printf '%s\n' "$output" | grep -q 'AC Power'; then
  icon="$(printf '\xf3\xb0\x82\x84')"
fi

sketchybar --set "$NAME" icon="$icon" label="${percentage}%"
