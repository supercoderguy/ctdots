#!/bin/bash
# Launch eww bar — add this to your ctwm startup file.
# e.g. in ~/.ctwmrc: `StartFunction { f.exec "~/.config/eww/start.sh &" }`

# Kill any existing eww instance
eww kill 2>/dev/null
sleep 0.5

# Start daemon and open bar
eww daemon
sleep 0.3
eww open bar
