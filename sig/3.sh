#!/bin/bash

# Set process_name, command, and log_path arguments
# Set timestamp variable
# If process_name is down, run command to restart it, append [TIMESTAMPED] log to log_path
# If process is up, do nothing
# Run check in a loop every 30 seconds, indefinitely

set -uo pipefail

PROCESS_NAME=$1
COMMAND=$2
LOG_FILE_PATH=$3

while true; do
    TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
    if pgrep -x "$PROCESS_NAME" &> /dev/null; then
        continue
    else
        echo "$TIMESTAMP: Restarting $PROCESS_NAME" >> "$LOG_FILE_PATH"
        $COMMAND &    
    fi
    sleep 30
done