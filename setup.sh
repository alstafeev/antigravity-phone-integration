#!/bin/bash
# ─────────────────────────────────────────────
#  Claude Screen to Phone — One-Time Setup
# ─────────────────────────────────────────────

set -e
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "📱 Claude Screen to Phone — Setup"
echo "──────────────────────────────────"

# 1. Create config.sh from example
if [ ! -f "$REPO_DIR/config.sh" ]; then
    cp "$REPO_DIR/config.example.sh" "$REPO_DIR/config.sh"
    echo "✅ Created config.sh from template"
    echo ""
    echo "⚠️  Open config.sh and fill in:"
    echo "   • Your iPhone number (BUDDY)"
    echo "   • Your Apple ID email (APPLE_ID_EMAIL)"
    echo "   • ffmpeg path (run: which ffmpeg)"
    echo ""
    echo "Then re-run this script to finish setup."
    exit 0
else
    echo "✅ config.sh already exists"
fi

# 2. Make all scripts executable
chmod +x "$REPO_DIR/scripts/"*.sh
echo "✅ Scripts marked executable"

# 2b. Compile Swift helper tools (with fallback to raw swift files if swiftc fails)
echo "🔨 Compiling Swift helper tools..."
if command -v swiftc >/dev/null 2>&1; then
    swiftc -O "$REPO_DIR/scripts/get_window_id.swift" -o "$REPO_DIR/scripts/get_window_id" 2>/dev/null || echo "⚠️  Could not compile get_window_id binary. Will run raw Swift script instead."
    swiftc -O "$REPO_DIR/scripts/copy_file_to_clipboard.swift" -o "$REPO_DIR/scripts/copy_file_to_clipboard" 2>/dev/null || echo "⚠️  Could not compile copy_file_to_clipboard binary. Will run raw Swift script instead."
else
    echo "⚠️  swiftc not found. Will run raw Swift scripts instead."
fi

# 3. Install scripts to ~/.antigravity-phone-integration/
INTEGRATION_DIR="$HOME/.antigravity-phone-integration"
mkdir -p "$INTEGRATION_DIR"

for file in imessage-send.sh imessage-send-image.sh imessage-send-video.sh \
            imessage-toggle.sh imessage-receive.sh imessage-ask.sh \
            imessage-agent.sh statusline.sh \
            get_window_id.swift copy_file_to_clipboard.swift; do
    cp "$REPO_DIR/scripts/$file" "$INTEGRATION_DIR/$file"
    chmod +x "$INTEGRATION_DIR/$file"
done

# Copy compiled binaries if they exist
for bin in get_window_id copy_file_to_clipboard; do
    if [ -f "$REPO_DIR/scripts/$bin" ]; then
        cp "$REPO_DIR/scripts/$bin" "$INTEGRATION_DIR/$bin"
        chmod +x "$INTEGRATION_DIR/$bin"
    fi
done

echo "✅ Scripts and helpers installed to ~/.antigravity-phone-integration/"

# 3b. Wire statusline into Claude Code's settings.json (additive, preserves existing keys)
SETTINGS="$HOME/.claude/settings.json"
if command -v jq >/dev/null 2>&1; then
    mkdir -p "$HOME/.claude"
    if [ -f "$SETTINGS" ]; then
        TMP=$(mktemp)
        jq '.statusLine = {"type":"command","command":"bash ~/.antigravity-phone-integration/statusline.sh"}' \
            "$SETTINGS" > "$TMP" && mv "$TMP" "$SETTINGS"
    else
        echo '{"statusLine":{"type":"command","command":"bash ~/.antigravity-phone-integration/statusline.sh"}}' \
            | jq . > "$SETTINGS"
    fi
    echo "✅ Statusline wired into ~/.claude/settings.json"
else
    echo "⚠️  jq not found — skipped settings.json update. Install with: brew install jq"
fi

# 4. Copy config to ~/.antigravity-phone-integration/ so scripts can find it
cp "$REPO_DIR/config.sh" "$INTEGRATION_DIR/screen-to-phone-config.sh"
echo "✅ Config installed to ~/.antigravity-phone-integration/"

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Try it:"
echo "  ~/.antigravity-phone-integration/imessage-send.sh 'Hello from Claude!'"
echo "  ~/.antigravity-phone-integration/imessage-send-image.sh /path/to/image.png"
echo "  ~/.antigravity-phone-integration/imessage-send-video.sh /path/to/video.mp4"
echo ""
echo "Add this to your AGENTS.md to enable phone control:"
echo ""
echo '  ## iMessage Agent'
echo '  bash ~/.antigravity-phone-integration/imessage-toggle.sh   # toggle on/off'
echo '  bash ~/.antigravity-phone-integration/imessage-send.sh "msg"'
echo '  bash ~/.antigravity-phone-integration/imessage-receive.sh  # wait for reply'
