#!/bin/bash
echo "Finding files in $HOME"
echo "Files in home directory" > perm_777.txt
echo "-----------------------" >> perm_777.txt
# List all files in home directory
echo "Files in home directory" >> perm_777.txt
ls -l "$HOME" >> perm_777.txt

echo "Finding files with 777 permissions"
echo ""
echo "Files with 777 permissions" >> perm_777.txt
echo "----------------------------------------" >> perm_777.txt
# List files with 777 permissions
find "$HOME" -type f -perm 0777 >> perm_777.txt
