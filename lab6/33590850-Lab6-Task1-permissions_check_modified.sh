#!/bin/bash
directory=$1

echo "Finding files in $directory"
echo "Files in $directory" > perm_report.txt
echo "-----------------------" >> perm_report.txt
# List all files in given directory
echo "Files in $directory" >> perm_report.txt
ls -l "$directory" >> perm_report.txt
echo "" perm_report.txt

echo "Finding files with 777 permissions"
echo "Files with 777 permissions" >> perm_report.txt
echo "----------------------------------------" >> perm_report.txt
# List files with 777 permissions
find "$directory" -type f -perm 0777 >> perm_report.txt
echo "" >> perm_report.txt

# List number of unsafe files
echo "$(find "$directory" -type f -perm 0777 | wc -l)"

echo "Identify files owned by root"
echo "Files owned by root" >> perm_report.txt
echo "----------------------------" >> perm_report.txt
# Find files owned by root
find "$directory" -type f -user root >> perm_report.txt
echo "" >> perm_report.txt
