#!/bin/bash
# Toggle an eww popup window open/closed.
# Usage: toggle.sh <music|volume|calendar|battery>

WIDGET="$1-popup"
ALL_POPUPS="music-popup volume-popup calendar-popup battery-popup"

if eww active-windows 2>/dev/null | grep -q "^${WIDGET}$"; then
  eww close "$WIDGET"
else
  # Close all other popups first so only one is open at a time
  for popup in $ALL_POPUPS; do
    if [ "$popup" != "$WIDGET" ]; then
      eww close "$popup" 2>/dev/null
    fi
  done
  eww open "$WIDGET"
fi
