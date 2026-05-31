#!/bin/bash
# Toggle the iMessage Agent on/off
# When turning ON:
#   - Captures the current Terminal window/tab as the target
#   - Spawns imessage-listener.sh as a background daemon
# When turning OFF:
#   - Kills the listener daemon
#   - Cleans up state files
DIR="$(cd "$(dirname "$0")" && pwd)"
FLAG_FILE="$DIR/imessage-agent-on"
TARGET_FILE="$DIR/imessage-mobile-target"
PID_FILE="$DIR/imessage-listener.pid"
LOG_FILE="/tmp/imessage-listener.log"

if [ -f "$FLAG_FILE" ]; then
    # Turn OFF
    rm -f "$FLAG_FILE"
    if [ -f "$PID_FILE" ]; then
        LISTENER_PID=$(cat "$PID_FILE" 2>/dev/null)
        if [ -n "$LISTENER_PID" ]; then
            kill "$LISTENER_PID" 2>/dev/null
        fi
        rm -f "$PID_FILE"
    fi
    rm -f "$TARGET_FILE"
    bash "$DIR/imessage-send.sh" "iMessage Agent is OFF. Back to keyboard mode."
    echo "OFF"
else
    # Turn ON — Mobile mode targeting Antigravity GUI
    CONFIG="$DIR/../config.sh"
    [ ! -f "$CONFIG" ] && CONFIG="$HOME/.antigravity-phone-integration/screen-to-phone-config.sh"
    if [ -f "$CONFIG" ]; then
        source "$CONFIG"
    fi
    ANTIGRAVITY_APP=${ANTIGRAVITY_APP:-"Antigravity"}

    # Resolve get_window_id execution command
    if [ -f "$DIR/get_window_id" ]; then
        WINDOW_ID=$("$DIR/get_window_id" "$ANTIGRAVITY_APP" 2>/dev/null)
    else
        WINDOW_ID=$(swift "$DIR/get_window_id.swift" "$ANTIGRAVITY_APP" 2>/dev/null)
    fi

    if [ -z "$WINDOW_ID" ]; then
        echo "ERROR: $ANTIGRAVITY_APP window not found. Please launch the app first." >&2
        exit 1
    fi

    cat > "$TARGET_FILE" <<EOF
ANTIGRAVITY_APP="$ANTIGRAVITY_APP"
EOF

    touch "$FLAG_FILE"

    # Start the background listener
    nohup bash "$DIR/imessage-listener.sh" > "$LOG_FILE" 2>&1 &
    LISTENER_PID=$!
    echo "$LISTENER_PID" > "$PID_FILE"
    disown "$LISTENER_PID" 2>/dev/null || true

    bash "$DIR/imessage-send.sh" "iMessage Agent is ON. I'm listening — text me anything from your phone and it'll go straight to $ANTIGRAVITY_APP. Say 'stop' to turn off."
    echo "ON (listener PID $LISTENER_PID, targeting $ANTIGRAVITY_APP window ID $WINDOW_ID)"
fi

