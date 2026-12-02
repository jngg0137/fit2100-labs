#/bin/bash

echo "=== Job Execution Log ===" > process_log.txt
echo "Lab 3 - Tracking Started: $(date)" >> process_log.txt
echo "=================================" >> process_log.txt
echo "" >> process_log.txt

simulate_task() {
local label=$1
local delay=$2
local start_time=$(date +%s)

# Log start date
echo "Task $label started at $(date)" >> process_log.txt

# Carry out task
{ for i in {1..10000}; do let x=i*i; done; sleep "$delay"; }

local end_time=$(date +%s)
local runtime=$((end_time - start_time))

# Log runtime and date it finished
echo "Task $label runtime: $runtime seconds" >> process_log.txt
echo "Task $label finished at $(date)" >> process_log.txt
echo "" >> process_log.txt
echo "================================================" >> process_log.txt
echo "" >> process_log.txt
}

RUNTIME_A=$(simulate_task A 3)
RUNTIME_B=$(simulate_task B 5)
RUNTIME_C=$(simulate_task C 7)
