#!/usr/bin/env bash
set -e

TARGET="$HOME/.terminal-fail-sound"
BASHRC="$HOME/.bashrc"

mkdir -p "$TARGET"
cp fail-sound.sh "$TARGET/"
cp sounds/fail.mp3 "$TARGET/"

if ! grep -q "terminal-fail-sound" "$BASHRC" 2>/dev/null; then
    echo "" >> "$BASHRC"
    echo "# terminal-fail-sound" >> "$BASHRC"
    echo "source \$HOME/.terminal-fail-sound/fail-sound.sh" >> "$BASHRC"
fi

echo "terminal-fail-sound installed."
echo "Restart your terminal or run: source ~/.bashrc"
