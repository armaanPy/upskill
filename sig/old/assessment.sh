#!/bin/bash

# Checks if strategy_engine is running
# If it's NOT running, log that it's down and attempt to restart it with /opt/trading/start_strategy.sh
# If it IS running, check when /var/log/trading/strategy.log was last modified
# If the log file was last modified more than 10 minutes ago, the process is hung — kill it and restart it
# If the log file was modified within the last 10 minutes, everything is fine — log that
# All actions should be logged with timestamps to /tmp/strategy_watchdog.log

APP_NAME="wsl-pro-service"
APP_LOG="/home/armaan/source/upskill/sig/testlogs/16.log"

TIMESTAMP=$(date +"%Y:%m:%d %H:%M:%S")


if ! pgrep -f "$APP_NAME" > /dev/null; then
    echo "$TIMESTAMP: $APP_NAME is down, attempting to restart..." >> testlogs/assessment.log
    # /opt/trading/start_strategy.sh
else
    echo "$TIMESTAMP: $APP_NAME is running, checking when it last ran..." >> testlogs/assessment.log
    LAST_UPDATED=$(ls -lrt $APP_LOG | awk '{print $6, $7, $8}')
    if ! find $APP_LOG -mmin +10; then
        echo "$TIMESTAMP: $APP_NAME was written to more than 10 minutes ago at $LAST_UPDATED" >> testlogs/assessment.log
        echo "$TIMESTAMP: Restarting..." >> testlogs/assessment.log
        # pkill -f "strategy_engine"
        # /opt/trading/start_strategy.sh
    else
        echo "$TIMESTAMP: $APP_NAME was modified within the last 10 mins - up and running" >> testlogs/assessment.log
    fi
fi