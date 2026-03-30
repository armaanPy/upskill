#!/bin/bash

# Write a Bash script that takes a process name as an argument, 
# checks whether it is currently running, and prints either <name> is 
# running (PID: <pid>) or <name> is not running.

set -uo pipefail

PROCESS_NAME=$1

if PID=$(pgrep -x $PROCESS_NAME 2> /dev/null); then
    echo "$PROCESS_NAME is running (PID:$PID)"
    exit 0
else
    echo "$PROCESS_NAME is not running"
    exit 1
fi