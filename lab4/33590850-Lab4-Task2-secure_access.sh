#!/bin/bash

echo "" > access.log

# Create file with content & remove all permissions
echo "Creating file secret.txt with content"
echo "Top secret" > secret.txt
chmod 000 secret.txt

# Try to read file
echo "Attempting to read file at $(date)"
if [ -r secret.txt ]; then
	echo "Displaying contents.."
	cat secret.txt
else
	echo "Permission denied - skipping"
	echo "Failed to read file secret.txt at $(date)" >> access.log
fi

# Restore read permission
echo "Restoring read permission for secret.txt"
chmod 644 secret.txt

# Try to read again
echo "Attempting to read file again at $(date)"
if [ -r secret.txt ]; then
	echo "Displaying contents.."
	cat secret.txt
else
	echo "Permission denied again - skipping"
	echo "Failed to read file secret.txt again after restoring read permission at $(date)" >> access.log
fi
