import subprocess

# Top 5 CPU offending processes

result = subprocess.run(["ps aux | awk '{print $3, $2}' | sort -rn | head -5"], shell=True, capture_output=True, text=True)
res_grouped = result.stdout.strip().split("\n") 
# ['50.0 46840', '9.1 44076', '1.9 11941', '0.7 11848', '0.2 44468']

process_map = {}

for process in res_grouped:
    pid = process.split()[1]
    cpu = process.split()[0]
    if pid in process_map:
        

    print(process.split())