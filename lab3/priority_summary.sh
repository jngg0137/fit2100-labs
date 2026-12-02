#!/bin/bash

echo "CPU Usage"
echo "==================================="

# Use awk to check that first column has numbers
awk '$1 ~ /^[0-9]+$/{
	# Store NI and cpu usage values
	nice=$2
	cpu=$3
	sum[nice]+=cpu
	count[nice]++
} END {
	most_cpu=0
	nice_most_cpu=0
	# List average CPU usage of all nice values & which has highest CPU usage
	for (nice in sum)
	{
		average_cpu=sum[nice]/count[nice]
		if (average_cpu > most_cpu)
		{
			most_cpu=average_cpu
			nice_most_cpu=nice
		}
	printf "Nice %s\n",nice
	printf "Average CPU Usage: %.2f%%\n----------------\n",average_cpu
	}
	printf "Nice %s has the highest CPU usage (%.2f%%)\n",nice_most_cpu,most_cpu
}
' "priority_log.txt"

echo ""
