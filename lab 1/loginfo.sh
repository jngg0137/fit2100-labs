#!/bin/bash
echo "Log report" > log.txt
echo "User: $USER" >> log.txt
# Display uptime & number of running processes
echo "Uptime: $(uptime)" >> log.txt
echo "Running processes: $(ps aux | wc -l)" >> log.txt