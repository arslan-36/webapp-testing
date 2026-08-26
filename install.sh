#!/bin/bash
# webapp-testing Installer for macOS/Linux (Bash)
set -e

DEST_DIR="$HOME/.gemini/config/skills/webapp-testing"
echo "Installing webapp-testing to: $DEST_DIR"
mkdir -p "$DEST_DIR"

URL="https://raw.githubusercontent.com/arslan-36/webapp-testing/main/SKILL.md"
DEST_FILE="$DEST_DIR/SKILL.md"

if command -v curl >/dev/null 2>&1; then
    curl -sSL "$URL" -o "$DEST_FILE"
elif command -v wget >/dev/null 2>&1; then
    wget -qO "$DEST_FILE" "$URL"
else
    echo "Error: curl or wget is required."
    exit 1
fi

echo "Successfully installed webapp-testing to $DEST_FILE"
