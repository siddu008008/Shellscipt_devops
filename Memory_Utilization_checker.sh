#!/bin/bash

total=$(free -m | awk '/Mem:/ {print $2}')
used=$(free -m | awk '/Mem:/ {print $3}')
available=$(free -m | awk '/Mem:/ {print $7}')

usage=$((used * 100 / total))

echo "Total Memory: $total MB"
echo "Used Memory: $used MB"
echo "Available Memory: $available MB"
echo "Memory Utilization: $usage%"

if [ "$usage" -gt 80 ]
then
    echo "WARNING: Memory usage is above 80%"
else
    echo "NORMAL: Memory usage is below or equal to 80%"
fi
