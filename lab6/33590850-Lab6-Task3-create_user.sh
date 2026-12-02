#!/bin/bash

username=$1

# Don't do anything if user exists
if id "$username" &>/dev/null; then
	echo "User $username already exists."
# Create user if new
else
	sudo useradd -m -s /bin/bash -G fit2100 $username
	echo "User $username created and added to fit2100 group."
fi
