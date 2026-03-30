#!/bin/bash

set -euo pipefail

SEARCH_STRING=$1
LOG_FILE_PATH=$2

if tail -100 "$LOG_FILE_PATH" | grep -E "$SEARCH_STRING"; then
    exit 0
else
    exit 1
fi