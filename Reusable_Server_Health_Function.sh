#!/bin/bash

THRESHOLD=80

check_cpu()
{
    cpu=$1

    if [ "$cpu" -le "$THRESHOLD" ]
    then
        echo "CPU usage is NORMAL: $cpu%"
        return 0
    else
        echo "WARNING: CPU usage is HIGH: $cpu%"
        return 1
    fi
}
read -p "Enter the cpu usage: " cpu 
check_cpu $cpu

if [ $? -eq 0 ]
then
    echo "Server is healthy"
else
    echo "Server needs attention"
fi
