#!/bin/bash
echo "System Report for $USER" > sys_report.txt
# Display CPU info
echo "CPU Info:" >> sys_report.txt
lscpu | grep "Model name" >> sys_report.txt
# Display kernel version
echo "Kernel Version:" >> sys_report.txt
uname -r >> sys_report.txt