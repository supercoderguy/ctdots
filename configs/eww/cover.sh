#!/bin/bash
# Extracts album art from playerctl metadata if available.
# Falls back to a default path if not.

COVER_PATH="/tmp/eww-cover.png"
DEFAULT="~/.config/eww/default-cover.png"

ART_URL=$(playerctl metadata mpris:artUrl 2>/dev/null)

if [ -z "$ART_URL" ]; then
  echo "$DEFAULT"
  exit 0
fi

# Strip file:// prefix for local files
if [[ "$ART_URL" == file://* ]]; then
  echo "${ART_URL#file://}"
  exit 0
fi

# For http URLs, download and cache
if [[ "$ART_URL" == http* ]]; then
  curl -sL "$ART_URL" -o "$COVER_PATH" 2>/dev/null
  echo "$COVER_PATH"
  exit 0
fi

echo "$DEFAULT"
