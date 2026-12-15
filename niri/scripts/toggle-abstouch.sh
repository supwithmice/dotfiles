#!/bin/bash

# Change this to the exact executable name of your absolute touch tool
TOOL_NAME="abstouch"

# Change this to the full command used to start your tool
START_COMMAND="abstouch -d /dev/input/eventX"

if pgrep -x "$TOOL_NAME" >/dev/null; then
    # Tool is running, kill it to revert to relative touch
    killall "$TOOL_NAME"
    notify-send "Touch Mode" "Switched to Relative (Mouse)" -i input-mouse
else
    # Tool is not running, start it for absolute touch
    $START_COMMAND &
    notify-send "Touch Mode" "Switched to Absolute (Tablet)" -i input-tablet
fi
