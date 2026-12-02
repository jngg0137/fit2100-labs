# Accept PID of watcher.sh as argument
PID=$1

# Validate process exists
if ! kill -0 "$PID" 2>/dev/null; then
	echo "Process with given PID  doesn't exist"
	exit 1
fi

# Send SIGUSR1 to PID
echo "Sending SIGUSR1 signal to PID"
kill -SIGUSR1 "$PID"
echo "SIGUSR1 signal sent"
