#!/bin/bash

# Get writer label
label=$1

(
# Get lock for file descriptor 200
flock -x 200

# Write section
for i in {1..10}; do
	echo "Label $label: line $i" >> race.txt
	sleep 0.5
done

# Match file descriptor 200 with the lock file
)200>.race.lock
