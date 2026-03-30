"""
Scenario: Write a Python script that analyses /var/log/trading/app.log and detects anomalies:

Parse every line and group events by component (field 4, e.g. market_data_feed, order_router)
For each component, calculate the count of ERROR, WARN, and INFO messages
Flag any component where ERROR count exceeds 20% of its total messages as "HIGH RISK"
Flag any component where WARN count exceeds 30% of its total messages as "ELEVATED"
Print a summary table showing each component, its message counts, error/warn percentages, and its risk status
At the bottom, print the single worst component (highest error percentage) and its most recent error message
"""
from collections import Counter

components = {}
error_risk = False
warning_risk = False

with open("testlogs/app.log", "r") as file:
    for line in file:
        parts = line.split()
        level = parts[2]                # ERROR
        component = parts[3]            # system_monitor
        log = " ".join(parts[4:])       # "Disk usage - 71%"

        if level not in ("ERROR", "WARN", "INFO"):
            continue

        # Intialise component if first time seeing it
        if not component in components:
            components[component] = {"ERROR": 0, "WARN": 0, "INFO": 0, "TOTAL": 0, "ERROR_RISK": False, "WARN_RISK": False, "LastLog": "N/A"}

        # Increment count
        components[component][level] += 1
        components[component]["TOTAL"] += 1

        # Add last seen log to dict
        components[component]["LastLog"] = log

for component in components:
    # Flag components where ERROR count exceeds 20% of total messages
    if (components[component]["ERROR"] / components[component]["TOTAL"]) * 100 > 20:
        components[component]["ERROR_RISK"] = True

    # Flag components where WARN count exceeds 30% of total messages
    if (components[component]["WARN"] / components[component]["TOTAL"]) * 100 > 30:
        components[component]["WARN_RISK"] = True

print("=== SUMMARY ===")
for component in components:
    err_percentage = (components[component]["ERROR"] / components[component]["TOTAL"]) * 100
    war_percentage = (components[component]["WARN"] / components[component]["TOTAL"]) * 100

    if components[component]["ERROR_RISK"] == True:
        error_risk = "HIGH RISK"
    elif components[component]["WARN_RISK"] == True:
        warn_risk = "ELEVATED"
    else:
        error_risk, warn_risk = "", ""

    print(f"""{component} - ERROR percentage: {err_percentage:.2f}%
{component} - WARN percentage: {war_percentage:.2f}%\n
{error_risk = } 
{warn_risk = }""")
    
print("=== WORST COMPONENTS ===")