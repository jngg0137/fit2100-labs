#!/bin/bash

# Get writer label
label=$1

for i in {1..10}; do
	echo "Label $label: line $i" >> race.txt
	sleep 0.5
done
