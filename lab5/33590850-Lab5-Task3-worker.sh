#!/bin/bash
pipe="job_pipe"

echo "Attempting to read from $pipe"

# Continuously read jobs from job_pipe
while true; do
	if read -r job < "$pipe"; then
		# Log start and end of each job
		echo "$job from PID $$  started at $(date)" >> job_log.txt
		sleep 1
		echo "Finished at $(date)" >> job_log.txt
		echo "Finished reading $job"
	fi
done
