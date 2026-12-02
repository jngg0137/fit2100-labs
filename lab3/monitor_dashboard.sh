#!/bin/bash

# Loop 6 times with 5 seconds in between each loop
for i in {1..6}; do
	# Wait 5 seconds
	sleep 5

	echo "---Dashboard update $i ---"
	# List top 5 CPU processes
	echo "Top 5 CPU processes"
	ps -eo pid,ni,%cpu --sort=-%cpu | head -n 6

	#List count of running, sleeping and zombie processes
	running_processes=$(ps -eo stat | grep -c "^R")
	sleeping_processes=$(ps -eo stat | grep -c "^S")
	zombie_processes=$(ps -eo stat | grep -c "^Z")

	echo "Running processes: $running_processes"
	echo "Sleeping processes: $sleeping_processes"
	echo "Zombie processes: $zombie_processes"
done
