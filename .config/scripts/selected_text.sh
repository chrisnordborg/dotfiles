#!/usr/bin/env bash

# Capture text from Wayland selection or clipboard.
#
# Usage:
#   get_selected_text primary
#   get_selected_text clipboard
#   get_selected_text auto

get_selected_text() {
    local mode="${1:-primary}"
    local text=""

    case "$mode" in
        primary)
            text=$(wl-paste --primary --no-newline 2>/dev/null)
            ;;

        clipboard)
            text=$(wl-paste --no-newline 2>/dev/null)
            ;;

        auto)
            text=$(wl-paste --primary --no-newline 2>/dev/null)

            if [[ -z "$text" ]]; then
                text=$(wl-paste --no-newline 2>/dev/null)
            fi
            ;;

        *)
            echo "Invalid capture mode: $mode" >&2
            return 2
            ;;
    esac

    if [[ -z "$text" ]]; then
        return 1
    fi

    printf '%s' "$text"
}
