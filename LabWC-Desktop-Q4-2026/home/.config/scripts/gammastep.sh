#!/usr/bin/env sh
#
# Riccardo Palombo - https://riccardo.im
#

TEMP=5600

if [ "$1" = "toggle" ]; then
    if pgrep -x gammastep >/dev/null 2>&1; then
        # Graceful SIGTERM allows gammastep to restore normal screen color
        pkill -x gammastep
        # Brief pause so pgrep below reflects the updated state immediately
        sleep 0.1
    else
        nohup gammastep -O "$TEMP" >/dev/null 2>&1 &
        sleep 0.1
    fi
fi

if pgrep -x gammastep >/dev/null 2>&1; then
    printf '{"text": "NIGHT ON", "tooltip": "Night light ON (%sK)", "class": "activated"}\n' "$TEMP"
else
    printf '{"text": "NIGHT OFF", "tooltip": "Night light OFF", "class": "deactivated"}\n'
fi
