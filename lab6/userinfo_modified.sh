#!/bin/bash

# Reads /etc/passwd file & print own user's info
grep "^$USER" /etc/passwd | awk -F: '{print "Username: "$whoami", UID: "$3", GID: "$4", Shell: "$7", Home: "$6}'

# Loop through first 5 non-system users & send results to user_summary.txt
echo "Going through first 5 non-system users"
echo "First 5 non-system users" > user_summary.txt
users=$(awk -F: '$3 >= 1000 {print $1}' /etc/passwd | head -n 5)
for user in $users; do
	user_info=$(grep "^$user" /etc/passwd | awk -F: '{print "Username: "$1", UID: "$3", GID: "$4", Shell: "$7", Home: "$6}')
	echo "$user_info" >> user_summary.txt
done
echo "Done"
