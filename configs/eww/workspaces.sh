#!/bin/bash
# Polls ctwm for workspace info via xprop on the root window.
# ctwm sets _WIN_WORKSPACE and _WIN_WORKSPACE_COUNT on the root.

current=$(xprop -root _WIN_WORKSPACE 2>/dev/null | awk '{print $3}')
names=$(xprop -root _WIN_WORKSPACE_NAMES 2>/dev/null | sed 's/_WIN_WORKSPACE_NAMES(UTF8_STRING) = //' | tr -d '"' | tr ',' '\n' | sed 's/^ //')

# Fallback: if ctwm doesn't expose names, use numbers
if [ -z "$names" ]; then
  count=$(xprop -root _WIN_WORKSPACE_COUNT 2>/dev/null | awk '{print $3}')
  count=${count:-4}
  names=$(seq 1 "$count")
fi

echo -n '(box :class "workspaces" :space-evenly false :spacing 4'

i=0
while IFS= read -r name; do
  [ -z "$name" ] && continue
  if [ "$i" = "$current" ]; then
    echo -n " (button :class \"ws-btn-active\" :onclick \"~/.config/eww/scripts/switch-ws.sh $i\" \"$name\")"
  else
    echo -n " (button :class \"ws-btn\" :onclick \"~/.config/eww/scripts/switch-ws.sh $i\" \"$name\")"
  fi
  i=$((i + 1))
done <<< "$names"

echo -n ')'
