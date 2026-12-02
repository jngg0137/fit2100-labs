#!/bin/bash
datetime=$(date)
echo "System monitor" >> monitor.log
echo "Date: $datetime" >> monitor.log
echo "" >> monitor.log
echo "--------------------------------------------" >> monitor.log

# Log top 3 CPU-consuming processes
echo "Top 3 CPU-consuming processes:" >> monitor.log
echo "" >> monitor.log
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4 >> monitor.log
echo "" >> monitor.log
echo "--------------------------------------------" >> monitor.log

# Log top 10 lines of /proc/interrupts
echo "Top 10 lines of /proc/interrupts" >> monitor.log
head -n 10 /proc/interrupts >> monitor.log
echo "-" >> monitor.log
echo "============================================" >> monitor.log
echo "" >> monitor.log