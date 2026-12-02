#!/bin/bash
pipe="job_pipe"

echo "Attempting to read from $pipe"

# Continuously read jobs from job_pipe
while true; do
	(
	# Get lock for file descriptor 200
	flock -x 200
	if read -r job < "$pipe"; then
		# Log start and end of each job
		echo "$job from PID $$  started at $(date)" >> job_log.txt
		sleep 1
		echo "Finished at $(date)" >> job_log.txt
		echo "Finished reading $job"
	fi
	)200>.race.lock
done
