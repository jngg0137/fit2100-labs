#!/bin/bash
echo "Searching files"

# Look for aforementioned files
echo "Search for hidden files" > vuln_report.txt
find $HOME -type f -name ".*" >> vuln_report.txt
echo "-----" >> vuln_report.txt
echo "Search for SUID files" >> vuln_report.txt
find $HOME -type f -perm /4000 >> vuln_report.txt
echo "-----" >> vuln_report.txt
echo "Search for SGID files" >> vuln_report.txt
find $HOME -type f -perm /2000 >> vuln_report.txt
