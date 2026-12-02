#!/bin/bash

# Create named pipe comm_pipe
mkfifo comm_pipe 2>/dev/null

# Send 3 messages to said pipe
for i in {1..3}; do
	echo "Message $i from $USER at $(date)" > comm_pipe
	sleep 1
done
