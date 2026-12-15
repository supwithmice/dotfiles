#!/bin/bash

noctalia msg notification-show "{\"summary\":\"this is taking too long so i quit\",\"timeout_ms\":2000}"
exit 0
PID=$(niri msg --json focused-window | jq -r '.pid // empty')
noctalia msg notification-show "{\"summary\":\"$PID\",\"timeout_ms\":1000}"

if [ -z "$PID" ]; then
    exit 1
fi

APP_NAME=$(ps -p "$PID" -o comm= | tr -d ' ')

if [ -z "$APP_NAME" ]; then
    notify-send -t 2000 "Audio Cycler" "Could not read application name."
    exit 1
fi

# 3. Find the Stream Input ID using wpctl's zsh/bash completion layout
# This grep tracks down the numeric ID mapped directly to the app name string
STREAM_ID=$(wpctl status | grep -i "$APP_NAME" | head -n 1 | awk '{print $1}' | tr -d '.')

# Fallback: Check if the application name is hidden under a generic wrapper like "Isolated Web Co" (Firefox/Chromium)
if [ -z "$STREAM_ID" ]; then
    STREAM_ID=$(wpctl status | grep -A 20 "Streams:" | grep -E -v "Midi|Bridge|Video" | grep -v "Streams:" | head -n 1 | awk '{print $1}' | tr -d '.')
fi

if [ -z "$STREAM_ID" ]; then
    notify-send -t 2000 "Audio Cycler" "No active audio stream found for $APP_NAME."
    exit 1
fi

# 4. Dynamically list all hardware Output Sinks (IDs and Names)
# Parses the "Sinks" hierarchy directly from wpctl status
mapfile -t SINKS < <(wpctl status | sed -n '/├─ Sinks:/,/├─/p' | grep -E '^[[:space:]]*[*]*[[:space:]]*[0-9]+\.' | awk '{print $2}' | tr -d '.')
mapfile -t SINK_NAMES < <(wpctl status | sed -n '/├─ Sinks:/,/├─/p' | grep -E '^[[:space:]]*[*]*[[:space:]]*[0-9]+\.' | sed -E 's/^[[:space:]]*[*]*[[:space:]]*[0-9]+\.[[:space:]]*//' | sed 's/\[vol:.*//')

TOTAL_SINKS=${#SINKS[@]}

if [ "$TOTAL_SINKS" -le 1 ]; then
    notify-send -t 2000 "Audio Cycler" "Only 1 audio device available. Nowhere to cycle!"
    exit 0
fi

# 5. Locate which Audio Sink the stream is currently playing out of
# We inspect the target stream object to see what node it is linked to
CURRENT_SINK=$(wpctl inspect "$STREAM_ID" | grep "node.target" | awk -F'=' '{print $2}' | tr -d ' "')

# 6. Find the index inside our sink list to calculate the next target
CURRENT_INDEX=-1
for i in "${!SINKS[@]}"; do
    if [ "${SINKS[$i]}" = "$CURRENT_SINK" ]; then
        CURRENT_INDEX=$i
        break
    fi
done

# Cycle math wrap-around logic
if [ "$CURRENT_INDEX" -eq -1 ]; then
    NEXT_INDEX=0
else
    NEXT_INDEX=$(((CURRENT_INDEX + 1) % TOTAL_SINKS))
fi

TARGET_SINK_ID="${SINKS[$NEXT_INDEX]}"
TARGET_SINK_NAME="${SINK_NAMES[$NEXT_INDEX]}"

# 7. Execute the route switch seamlessly using native wireplumber instructions
wpctl move "$STREAM_ID" "$TARGET_SINK_ID"
notify-send -t 2000 "Audio Cycler" "Moved <b>$APP_NAME</b> stream to:\n$TARGET_SINK_NAME"
