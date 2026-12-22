#!/usr/bin/env sh
#
# Riccardo Palombo - https://riccardo.im
#

tolower() {
    tr '[:upper:]' '[:lower:]'
}

delete() {
    cliphist delete
}

copy() {
    cliphist decode | wl-copy
}

# ==============================================================================
# Browse, Copy, or Delete Clipboard Entries
# ==============================================================================
history() {
    while true; do
        item=$(cliphist list | fuzzel -d --no-icons --prompt='History > ')
        [ -z "$item" ] && return 130

        choice=$(printf 'Copy\nDelete\n' | fuzzel -d --no-icons --prompt='Action > ' | tolower)
        [ -z "$choice" ] && return 130

        # Use %s instead of %b so backslashes in copied text aren't mangled
        printf '%s\n' "$item" | "$choice"

        [ "$choice" = 'copy' ] && return 0
    done
}

# ==============================================================================
# Wipe Entire Clipboard History
# ==============================================================================
wipe() {
    choice=$(printf 'Yes\nNo\n' | fuzzel -d --no-icons --prompt='Wipe clipboard? ' | tolower)
    [ -z "$choice" ] || [ "$choice" = 'no' ] && return 130

    cliphist wipe
    exit 0
}

# ==============================================================================
# Main Menu Loop
# ==============================================================================
while true; do
    hist_count=$(cliphist list | wc -l)

    if [ "$hist_count" -eq 0 ]; then
        choice=$(printf 'Exit\n' | fuzzel -d --no-icons --prompt='Clipboard empty > ' | tolower)
    else
        choice=$(printf 'History\nWipe\nExit\n' | fuzzel -d --no-icons --prompt='Clip Manager > ' | tolower)
    fi

    [ -z "$choice" ] && exit 130
    [ "$choice" = 'exit' ] && exit 0

    if "$choice"; then
        exit 0
    fi
done
