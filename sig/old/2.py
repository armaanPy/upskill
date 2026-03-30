import subprocess
import sys

"""
Write a Python script that takes a process name as a command line argument, 
checks whether it is currently running, and prints either "<name> is running 
(PID: <pid>)" or "<name> is not running".
"""

"""
Further optimisation:
- Type hinting
- Put into function
"""

"""
Handle multiple PIDs:

"""

process_name = sys.argv[1]
pgrep_out = subprocess.run(["pgrep", "-x", process_name], capture_output=True, text=True)

if pgrep_out.returncode == 0:
    print(f"{process_name} is running (PID: {pgrep_out.stdout.strip()})")
    sys.exit(0)
else:
    print(f"{process_name} is not running")
    sys.exit(1)