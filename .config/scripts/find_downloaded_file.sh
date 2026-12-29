#!/usr/bin/env bash

source "$HOME/dotfiles/.config/scripts/selected_text.sh"

# Capture selected text
query=$(get_selected_text "${1:-primary}") || {
    notify-send "File Search" "No text selected."
    exit 1
}

# Search directories
SEARCH_ROOTS=(
    "/mnt/HDD_BACKUP/KIDS"
    #"/mnt"
)

# Verify search directories
for dir in "${SEARCH_ROOTS[@]}"; do
    if [[ ! -d "$dir" ]]; then
        notify-send -u critical "File Search" "Directory not found: $dir"
        exit 1
    fi
done

# Search filenames
matches=()

while IFS= read -r -d '' file; do
    filename="${file##*/}"

    if grep -Fqi -- "$query" <<< "$filename"; then
        matches+=("$file")
    fi

done < <(find "${SEARCH_ROOTS[@]}" -type f -print0 2>/dev/null)

# Display results
if (( ${#matches[@]} == 0 )); then
    notify-send "File Search" "No files found matching: $query"
else
    result=$(printf '%s\n' "${matches[@]}")

    notify-send \
        -u low \
        -t 10000 \
        "File Search: ${#matches[@]} match(es)" \
        "$result"
fi
