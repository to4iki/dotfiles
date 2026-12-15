#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

if [ -n "$FOCUSED_WORKSPACE" ]; then
  focused="$FOCUSED_WORKSPACE"
else
  focused="$(aerospace list-workspaces --focused 2>/dev/null || true)"
fi

empty="$(aerospace list-workspaces --monitor all --empty 2>/dev/null | paste -sd, -)"
sid="$1"
is_empty=0
case ",${empty}," in
  *,"$sid",*) is_empty=1 ;;
esac

if [ "$focused" = "$sid" ]; then
  sketchybar --set "$NAME" background.drawing=on background.color=0xffe1e3e4 label.color=0xff1e1e2e
elif [ "$is_empty" = 1 ]; then
  sketchybar --set "$NAME" background.drawing=off label.color=0xff6c7086
else
  sketchybar --set "$NAME" background.drawing=off label.color=0xffcdd6f4
fi
