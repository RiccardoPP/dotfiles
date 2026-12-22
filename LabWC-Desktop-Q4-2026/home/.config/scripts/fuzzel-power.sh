#!/usr/bin/env sh
#
# Riccardo Palombo - https://riccardo.im
#

options="Shutdown\nReboot\nSuspend\nExit"

# Run Fuzzel in dmenu mode and capture selection
selection=$(printf '%b\n' "$options" | fuzzel --dmenu --hide-prompt --config="$HOME/.config/fuzzel/fuzzel-power.ini")

[ -z "$selection" ] && exit 0

# Auto-detect privilege helper for non-systemd systems
if command -v sudo >/dev/null 2>&1; then
    PRIV="sudo"
elif command -v doas >/dev/null 2>&1; then
    PRIV="doas"
else
    PRIV=""
fi

# Execute action based on init system (systemd vs. OpenRC/Alpine)
if command -v systemctl >/dev/null 2>&1; then
    case "$selection" in
        *Shutdown) systemctl poweroff -i ;;
        *Reboot)   systemctl reboot -i ;;
        *Suspend)  systemctl suspend ;;
        *Exit)     labwc --exit ;;
        # *"UEFI Setup") systemctl reboot --firmware-setup ;;
    esac
else
    case "$selection" in
        *Shutdown) $PRIV poweroff -i ;;
        *Reboot)   $PRIV reboot -i ;;
        *Suspend)  $PRIV zzz ;;
        *Exit)     labwc --exit ;;
    esac
fi
