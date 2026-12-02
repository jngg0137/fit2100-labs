#!/bin/bash
pipe="comm_pipe"

echo "Attempting to read from $pipe"

# read from comm_pipe and put details in ipc_log.txt
while true; do
if read -r message < "$pipe"; then
	# Append each message with PID & timestamp
	echo "PID: $$ | $(date) | Message: $message" >> ipc_log.txt
	echo "Received $message"
fi
done
