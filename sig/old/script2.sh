# Find all files in /var/log that were modified in the last 24 hours
find /var/log/* -mtime +1

# Show the 5 most recently modified files in the current directory
ls -lrt . | sort -n | head -5

# Count how many lines are in a file
cat commands.sh | wc -l

# Replace all occurrences of EQTY-03 with EQTY-07 in a file and print the result (don't modify the original)
sed "s/EQTY-03/EQTY-07/g" test.txt

# Print only lines 15–25 of a file
sed -n "15,25p" test.txt

# Find all unique log levels (ERROR, WARN, INFO, DEBUG) that appear in the log
grep -E "ERROR|WARN|INFO|DEBUG" testlogs/app.log

# Print only the timestamps of all ERROR lines
awk '/ERROR/ {print $1, $2}' testlogs/app.log

# Find the first and last line of the log file (one command)
NOT SURE

# Count how many times each component appears in the log, sorted by frequency
awk '{print $3}' testlogs/app.log | sort | uniq -c | sort -rn

# Find all lines where latency is mentioned and extract just the millisecond value
NOT SURE

# Show all processes consuming more than 1% CPU
NOT SURE

# Find which process is using the most memory (one line)
NOT SURE

