#!/bin/bash
echo "Reading from userlist.txt and creating users" > user_creation_log.txt
echo $(date) >> user_creation_log.txt

# Read users from userlist.txt
while IFS= read -r username || [[ -n "$line" ]]; do

# Don't create user if user exists
if id "$username" &>/dev/null; then
	echo "User $username already exists." >> user_creation_log.txt
# Create user if new
else
	sudo useradd -m -s /bin/bash -G fit2100 $username
	echo "User $username created and added to fit2100 group." >> user_creation_log.txt
fi

done < userlist.txt
