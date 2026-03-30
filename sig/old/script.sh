#!/bin/bash

# # Check if wsl-pro-service is running, restart if not

# if ! pgrep -f "wsl-pro-service"; then
# 	echo "wsl-pro-service is not running - restarting..."
# 	# /opt/wsl-pro-service/start.sh
# else
# 	echo "wsl-pro-service is running"
# fi

# Checks if a process called market_data_feed is running
# If it IS running, log "Process is running — PID: [pid]" to a file called /tmp/health_check.log with a timestamp
# If it is NOT running, log "Process DOWN — attempting restart" with a timestamp, then execute /opt/trading/restart_feed.sh

# TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
# APP_NAME="wsl-pro-service"
# APP_PID=$(pgrep -f "$APP_NAME")

# if ! $APP_PID > /dev/null; then
# 	echo "$TIMESTAMP: Process DOWN - attempting restart [$APP_PID]"
# 	# /opt/mdf/start.sh
# else
# 	echo "$TIMESTAMP: Process is running - PID: [$APP_PID]"
# fi

# Count total ERROR lines
# Get all unique components that produced an ERROR
# Count errors per component, sorted highest first

# awk '/ERROR/ {print $4}' app.log | sort | uniq -c | sort -rn

# Checks if market_data_feed is running — if not, log it and exit
# If it IS running, check the last 20 lines of /var/log/trading/app.log for any ERROR or WARN from market_data_feed
# Print those lines to the terminal so you can quickly see what's going on

# if ! pgrep -f "market_data_feed" > /dev/null; then
# 	echo "market_data_feed is not running."
# 	exit 1
# else
# 	echo "market_data_feed is running."
# 	echo "Checking last 20 lines of logs for any errors or warnings."
# 	tail -20 "app.log" | grep -E "ERROR|WARN" | grep "market_data_feed"
# fi




# Prints current disk usage of /data
# Finds the top 10 largest files under /data (human-readable sizes)
# Finds all .log files under /data older than 7 days and prints their paths and sizes
# Prints a total count of how many old log files were found

# df -h ~/source/upskill/sig/testlogs/
# du -sh ~/source/upskill/sig/testlogs/* | sort -rn | head -10
# find ~/source/upskill/sig/testlogs/ -type f -mtime +7
# echo "$(find ~/source/upskill/sig/testlogs/ -type f -mtime +7 | wc -l) logs found older than 7 days"

# Conditionals
# [ -z "$VAR" ]  			- true if VAR is empty (zero length)
# [ -n "$VAR "]  			- true if VAR is NOT empty
# [ "$VAR" = "hello" ]		- true if VAR equals "hello"
# [ "$VAR" != "hello" ]		- true if VAR does NOT equal "hello"

# -eq	- equal to
# -ne	- not equal to
# -gt	- greater than
# -lt	- less than
# -ge 	- greater than or equal to
# -le	- less than or equal to

# [ -f "/path/to/file" ]     # true if file exists
# [ -d "/path/to/dir" ]      # true if directory exists
# [ -s "/path/to/file" ]     # true if file exists AND is not empty
# [ -r "/path/to/file" ]     # true if file is readable
# [ -w "/path/to/file" ]     # true if file is writable

# [ "$X" -gt 5 ] && [ "$X" -lt 20 ]    # AND
# [ "$X" -eq 0 ] || [ "$X" -eq 1 ]     # OR




# # Check if a log file exists, before grepping it

# if [ -f "testlogs/1.log" ]; then
# 	echo "1.log exists"
# else
# 	echo "does not exist"
# fi

# # Check if dir exists
# if [ -d "testlogsXXX" ]; then
# 	echo "dir exists"
# else
# 	echo "does not exist"
# fi


# Get disk usage without percentage (to set up threshold)
# df /mnt/wsl | awk 'NR==2 {print $5}' | tr -d "%"

# Check if disk usage exceeds a threshold (80%)

# USAGE=$(df /mnt/wsl | awk 'NR==2 {print $5}' | tr -d "%")

# if [ $USAGE -gt 80 ]; then
# 	echo "WARNING: Disk space exceeds $USAGE"
# else
# 	echo "usage low $USAGE"
# fi


# Scenario: Write a script called health_check.sh that performs a full system health check and writes a report to /tmp/health_report.log. It should:

# Log a timestamped header: "=== Health Check: [timestamp] ==="
# Check if the following 3 processes are running: market_data_feed, order_router, risk_manager. For each, log whether it's UP or DOWN with its PID
# Check disk usage of /data — if above 90%, log a warning
# Count ERROR lines in /var/log/trading/app.log from the last hour
# Print "Health check complete" to the terminal

TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
USAGE=$(df -h /usr/lib/wsl/drivers | awk 'NR==2 {print $5}' | tr -d "%")

# Log header
HEADER="=== Health Check: $TIMESTAMP ==="
echo $HEADER

echo "=============================="

# Check if process is UP or DOWN
for APP in "market_data_feed" "order_router" "risk_manager" "wsl-pro-service"; do
	PID=$(pgrep -f "$APP")
	if ! [ -z $PID ]; then
		echo "$APP [$PID] is UP"
	else
		echo "$APP is DOWN"
	fi
done

echo "=============================="

# Check disk usage of drivers
if [ $USAGE -gt 90 ]; then
	echo "WARNING: /usr/lib/wsl/drivers has greater than $USAGE disk space utilisation"
fi

echo "=============================="

# Count ERROR lines in /app.log from the last hour
CURRENT_HOUR=$(date +"%Y-%m-%d %H")
grep "ERROR" app.log | grep -c "$CURRENT_HOUR"

echo "=============================="
echo "Health check complete"