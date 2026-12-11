#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

if [ -n "$FOCUSED_WORKSPACE" ]; then
  focused="$FOCUSED_WORKSPACE"
else
  focused="$(aerospace list-workspaces --focused 2>/dev/null || true)"
fi

if [ -z "${EMPTY_WORKSPACES+x}" ]; then
  EMPTY_WORKSPACES="$(aerospace list-workspaces --monitor all --empty 2>/dev/null | paste -sd, -)"
fi

sid="${1:-${NAME#space.}}"
case ",${EMPTY_WORKSPACES}," in
  *,"$sid",*) empty=1 ;;
  *) empty=0 ;;
esac

if [ "$focused" = "$sid" ]; then
  sketchybar --set "$NAME" background.drawing=on background.color=0xffe1e3e4 label.color=0xff1e1e2e
elif [ "$empty" = 1 ]; then
  sketchybar --set "$NAME" background.drawing=off label.color=0xff6c7086
else
  sketchybar --set "$NAME" background.drawing=off label.color=0xffcdd6f4
fi
