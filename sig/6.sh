#!/bin/bash

# Take a list of process names as arguments
# For each, check if it is running
# Print status line per process: [UP] nginx or [DOWN] redis
# Exits 1 if any down, 0 if all up

set -uo pipefail

for PROCESS_NAME in "$@"; do
    if pgrep -x "$PROCESS_NAME" &> /dev/null; then
        echo "[UP] $PROCESS_NAME"
    else
        echo "[DOWN] $PROCESS_NAME"
        STATUS="1"
    fi
    if $(STATUS) == "1"; then
        exit 1
    fi
done