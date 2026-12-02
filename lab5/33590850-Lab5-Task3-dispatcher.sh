#!/bin/bash

#Create pipe
mkfifo job_pipe 2>/dev/null

# Send message to pipe and pause before sending next message
for i in {1..5}; do
	echo "job$i" > job_pipe
	sleep 1
done
