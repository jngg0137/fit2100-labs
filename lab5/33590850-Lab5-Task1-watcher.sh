#!/bin/bash

# Catch signal & execute using trap
trap "echo 'Signal received by PID $$ at $(date)' >> signal_log.txt" SIGUSR1
echo "Watcher started with PID $$"
while true; do sleep 1; done
