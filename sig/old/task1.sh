# Task 1

# echo "Number of lines containing ERROR and WARN"
# awk '/ERROR|WARN/ {print $3}' app.log | sort | uniq -c 
# echo ""

# echo "The latest timestamp found in the file"
# tail -1 app.log | awk '{print $1, $2}'
# echo ""

# echo "The top 3 most common error messages after the log level"
# # NOT SURE HOW TO DO THIS


# Task 2

# Take two arguments: a dir path, a threshold in mins
# Find all .log files under that directory
# Prints any log file last modified more than the threshold mins ago
# Exits with 0 if no stale files are found, 1 if one or more stale files found, 2 for usage errors

PATH_DIR=$1
THRESHOLD_MINS=$2
FILES=$(find $PATH_DIR -type f -mtime $THRESHOLD_MINS)
FILE_COUNT=$(find $PATH_DIR -type f -mtime $THRESHOLD_MINS | wc -l)

echo "Finding all .log files in $PATH_DIR..."
echo ""

echo "Log files last modified less than $THRESHOLD_MINS ago:"

if [ -z "$FILES" ]; then
    echo "No stale files found."
    exit 0
elif [ $FILES -ge 1 ]; then
    echo "Stale files found."
    exit 1
fi