#!/bin/bash
echo "=== Priority Log ===" > priority_log.txt

for n in 0 5 10
do
	# Simulate workload
	(for i in {1..1000000}; do let x=i*i; done) &
	echo "Started PID $! with $n" >> priority_log.txt
done

for i in {1..5}
do
	echo "--- Snapshot $(date) ---" >> priority_log.txt
	# Report snapshot of processes with process id, nice value, cpu usage percentage of processes
	# with 0, 5, 10 NICE values
	ps -eo pid,ni,%cpu,comm --sort=-%cpu | grep -E ' 0 | 5 | 10 ' >> priority_log.txt
	sleep 3
done
