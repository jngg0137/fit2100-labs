#!/bin/bash

# Initialize world-writable file counter
counter=0

# Header
echo "--- Permission Report ---" > conf_report.txt

# Iterate through .conf files
for file in /etc/*.conf; do
	# List file name, owner, group & permissions
	perm=$(stat -c "%A" "$file")
	echo "File: $file" >> conf_report.txt
	echo "Owner: $(stat -c "%U" "$file")" >> conf_report.txt
	echo "Group: $(stat -c "%G" "$file")" >> conf_report.txt
	echo "Permissions: $perm" >> conf_report.txt

	# Check if file is world-writable
	if [[ "${perm:8:1}" == "w" ]]; then
		echo "This file is world-writable" >> conf_report.txt
		counter=$((counter+1))
	fi
	echo "" >> conf_report.txt
	echo "==================================================" >> conf_report.txt
	echo "" >> conf_report.txt
done

# List the number of world-writable files
echo "Number of world-writable files: $counter" >> conf_report.txt
