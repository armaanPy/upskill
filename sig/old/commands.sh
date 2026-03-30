#!/bin/bash

# # Get first 5 lines of log
# echo "first 5 lines:"
# head -5 app.log

# # Get last 5 lines of log
# echo "last 5 lines:"
# tail -5 app.log

# # Case-insensitive grep
# grep -i "ERROR" app.log
# # Count matching lines
# grep -c "ERROR" app.log
# # Match with regex
# grep -E "ERROR|WARN" app.log
# # Last 10 errors
# grep "ERROR" app.log | tail -20 


# # Print date, time, level
# # awk '{print $0, $1, $2}' app.log
# # Print full line if it contains 'ERROR'
# awk '/ERROR/ {print $0}' app.log
# # Use comma as delimiter, print 2nd field
# awk -F',' '{print $2}'

# # Find all ERRORs, extract the error type, count each occurence and sort
# awk '/ERROR/ {print $4}' app.log | sort | uniq -c | sort -rn

# # Find the top 3 largest files in a directory
# du ../kubernetes | sort -rn | head -3

# Find files over 100MB
find ../kubernetes -type f -size +100M

# Find files not modified in 3 days
find ../kubernetes -type f -mtime +3

# Delete .log files older than 7 days
## find ../kubernetes -type f -mtime 7 -delete # DO NOT UNCOMMENT

# Check HTTP status code
curl -s -o /dev/null -w "%{http_code}" google.com