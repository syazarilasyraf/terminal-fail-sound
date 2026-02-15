#!/usr/bin/env bash

# Terminal Fail Sound
# Plays a sound whenever the previous command exits with non-zero status

FAIL_SOUND_FILE="${FAIL_SOUND_FILE:-$HOME/.terminal-fail-sound/fail.mp3}"

__terminal_fail_sound() {
    local exit_code=$?
    [ $exit_code -eq 0 ] && return

    # macOS
    if command -v afplay >/dev/null 2>&1; then
        afplay "$FAIL_SOUND_FILE" >/dev/null 2>&1 &
        return
    fi

    # Linux / Termux / WSL
    if command -v mpv >/dev/null 2>&1; then
        mpv "$FAIL_SOUND_FILE" --no-terminal >/dev/null 2>&1 &
        return
    fi

    if command -v paplay >/dev/null 2>&1; then
        paplay "$FAIL_SOUND_FILE" >/dev/null 2>&1 &
        return
    fi
}

PROMPT_COMMAND="__terminal_fail_sound"
