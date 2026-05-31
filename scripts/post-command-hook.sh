#!/bin/bash
# post-command-hook.sh
# Sends a text message and a screenshot of the active workspace window to your phone.
# Runs after each command/step, but ONLY when Mobile Mode is turned ON.

DIR="$(cd "$(dirname "$0")" && pwd)"
FLAG_FILE="$HOME/.antigravity-phone-integration/imessage-agent-on"

# 1. Safety check: Exit immediately if Mobile Mode is OFF
# This prevents spamming your phone when you are working at your computer.
if [ ! -f "$FLAG_FILE" ]; then
    exit 0
fi

# 2. Send status text
MSG=${1:-"Step completed successfully"}
bash "$DIR/imessage-send.sh" "$MSG"

# 3. Find the target window ID to capture
# First choice: Antigravity GUI application
if [ -f "$DIR/get_window_id" ]; then
    WINDOW_ID=$("$DIR/get_window_id" "Antigravity" 2>/dev/null)
else
    WINDOW_ID=$(swift "$DIR/get_window_id.swift" "Antigravity" 2>/dev/null)
fi

# Second choice (fallback): Try standard terminal/IDE processes if GUI is not running
if [ -z "$WINDOW_ID" ]; then
    for app in "Ghostty" "Terminal" "iTerm2" "Xcode"; do
        if [ -f "$DIR/get_window_id" ]; then
            WINDOW_ID=$("$DIR/get_window_id" "$app" 2>/dev/null)
        else
            WINDOW_ID=$(swift "$DIR/get_window_id.swift" "$app" 2>/dev/null)
        fi
        [ -n "$WINDOW_ID" ] && break
    done
fi

# 4. Capture and send window screenshot
if [ -n "$WINDOW_ID" ] && [[ "$WINDOW_ID" =~ ^[0-9]+$ ]]; then
    SCREENSHOT_PATH="/tmp/antigravity_step.png"
    screencapture -x -l "$WINDOW_ID" "$SCREENSHOT_PATH" 2>/dev/null
    
    if [ -f "$SCREENSHOT_PATH" ]; then
        bash "$DIR/imessage-send-image.sh" "$SCREENSHOT_PATH"
        exit 0
    fi
fi

# Fallback: if no specific window found, send text only (no full desktop spam)
