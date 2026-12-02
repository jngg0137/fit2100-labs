#!/bin/bash

pid=$1

echo "Process info PID $pid"
echo "================================"

# List process name
name=$(cat /proc/$pid/comm)
echo "Name = $name"

# List process priority
priority=$(awk '{print $18}' /proc/$pid/stat)
echo "Priority = $priority"

# List voluntary and non-voluntary context switches
context_switches=$(cat /proc/$pid/status | grep ctxt)
echo "Context switches:"
echo $context_switches
