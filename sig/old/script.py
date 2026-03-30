import os
import sys

from datetime import datetime, timedelta
import subprocess
from collections import Counter

now = datetime.now()
timedelta_1h = now - timedelta(hours=1)


# Run a command and capture output
# result = subprocess.run(["df", "-h"], capture_output=True, text=True)
# print(result.stdout)                # Commands output
# print(result.returncode)            # 0 = success, anything else = failure

# result = subprocess.run(["ps aux | grep 'wsl-pro-service' | grep -v 'grep'"], capture_output=True, shell=True, text=True)
# print(result.stdout)

# if result.returncode != 0:
#     print("Command failed")
# else:
#     print("Command succeeded")

# # Reading a file
# with open("app.log", "r") as file:
#     for line in file:
#         if "ERROR" in line:
#             print(line.strip())

# # Writing to a file
# with open("app.log", "w") as file:
#     file.write("ERROR: TEST")

# with open("app.log", "r") as file:
#     for line in file:
#         if "ERROR" in line:
#             print(line.strip())

# Appending to a file
# with open("app.log", "a") as file:
#     file.write("\nERROR: TEST ARMAAN\n")
    
# with open("app.log", "r") as file:
#     for line in file:
#         if "ERROR" in line:
#             print(line.strip())

# print(now)
# # print(timedelta_1h)

# print(os.path.exists("app.log"))
# print(os.path.isfile("app.log"))
# print(os.path.isdir("testlogs"))
# print(os.path.getsize("testlogs"))
# print(os.listdir("testlogs"))
# print(os.walk("testlogs"))

# # Script arguments
# # python health_check.py /data 90
# path = sys.argv[1]       # "/data"
# threshold = sys.argv[2]  # "90" (always a string — cast with int())

# sys.exit(1)              # exit with error code

"""
Scenario: Write a Python script that reads /var/log/trading/app.log and produces a summary report:

Total lines in the log
Count of ERROR, WARN, and INFO lines
Errors per component, sorted highest first
The timestamp of the first and last ERROR

Print the report to terminal.
"""

# total, error, warn, info = 0, 0, 0, 0
# component = []

# # Total lines and count of log levels
# with open("testlogs/1.log", "r") as f:
#     for line in f:
#         total += 1
#         if "ERROR" in line:
#             error += 1
#         elif "WARN" in line:
#             warn += 1
#         elif "INFO" in line:
#             info += 1
#     print(f"Total lines: {total}")
#     print(f"ERROR lines: {error}")
#     print(f"WARN lines: {warn}")
#     print(f"INFO lines: {info}")

# print("\n")

# # Errors per component, sorted highest first
# with open("testlogs/1.log", "r") as f:
#     for line in f:
#         component.append(line.strip().split()[2])
#     for service, occurrence in Counter(component).most_common():
#         print(f"{service} - {occurrence} occurrences")


"""
Scenario: Write a Python script that monitors a log file for connection failures. It should:

Read /var/log/trading/app.log
Find all lines containing "Reconnection failed"
Extract the timestamp and the reason (everything after the — dash) for each failure
If there are 3 or more failures, print "ALERT: {count} reconnection failures detected" and list each one with its timestamp and reason
If fewer than 3, print "OK: {count} reconnection failure(s) — within tolerance"
"""

# # 2024-01-15 08:45:12 — Reconnection failed — Network timeout after 30 seconds

# formatted = []

# with open("testlogs/16.log", "r") as f:
#     for line in f:
#         if "Reconnection failed" in line:
#             formatted.append(line.split("—")[0] + "-" + line.split("—")[2])
#     if len(formatted) >= 3:
#         print(f"ALERT: {len(formatted)} reconnection failures detected")
#         for line in formatted:
#             print(line.strip())
#     else:
#         print(f"OK: {len(formatted)} reconnection failure(s) - within tolerance")

# for root, dirs, files in os.walk("../"):
#     # print(f"{root =}")
#     # # print(f"{dirs = }")
#     # print(f"{files = }")
#     for file in files:
#         if file.endswith(".yaml"):
#             full_path = os.path.join(root, file)
#             print(full_path)




"""
Scenario: Write a Python script called system_check.py that:

Uses subprocess to run df -h /data and captures the output
Extracts the usage percentage from the output
Uses os.walk to find all .log files under /data larger than 50MB
Prints the disk usage percentage, then lists any large log files with their size in MB
If disk usage is above 90% AND there are large log files, print "RECOMMENDATION: Archive or delete large log files to free space"
If disk usage is above 90% but no large log files found, print "RECOMMENDATION: Investigate non-log files consuming disk space"
"""

result = subprocess.run(["df", "-h", "/usr/lib/wsl/drivers"], capture_output=True, text=True)
usage = result.stdout.strip().splitlines()[1]
print(usage.split()[4].replace("%",""))

size_limit = 50 * 1024 * 1024

for root, dirs, files in os.walk("../kubernetes"):
    for file in files:
        if file.endswith(".yaml"):
            full_path = os.path.join(root, file)

            if os.path.getsize(full_path) > size_limit:
                print(full_path)
