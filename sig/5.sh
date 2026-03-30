#!/bin/bash

# Check disk space usage on /
# If usage exceeds 80%, print warning with current usage percentage
# If below 80%, print OK
# Suitable for running as a cron job

# Get disk space usage pct as single integer value
# in a conditional check if usage pct exceeds 80
    # ...

set -euo pipefail

DIR_PATH="/"
USAGE=$(df -h $DIR_PATH | awk 'NR==2 {print $5}' | tr -d "%")

if [ $USAGE -gt 80 ]; then
    echo "WARNING: $DIR_PATH usage currently at $USAGE"
else
    echo "OK"
fi
