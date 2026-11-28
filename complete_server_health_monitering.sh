#!/bin/bash

CPU_WARNING=70
CPU_CRITICAL=90

MEM_WARNING=70
MEM_CRITICAL=90

DISK_WARNING=70
DISK_CRITICAL=90

# Check CPU usage
CPU=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {
    for(i=1;i<=NF;i++)
        if($i ~ /id/) {
            gsub(/[^0-9.]/,"",$i)
            print 100-$i
        }
}' | cut -d. -f1)

# Check memory usage
MEM=$(free | awk '/Mem:/ {print int($3/$2*100)}')

# Check disk usage
DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

STATUS="HEALTHY"

echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEM%"
echo "Disk Usage: $DISK%"

# Check critical conditions
if [ "$CPU" -ge "$CPU_CRITICAL" ] ||
   [ "$MEM" -ge "$MEM_CRITICAL" ] ||
   [ "$DISK" -ge "$DISK_CRITICAL" ]; then

    STATUS="CRITICAL"

elif [ "$CPU" -ge "$CPU_WARNING" ] ||
     [ "$MEM" -ge "$MEM_WARNING" ] ||
     [ "$DISK" -ge "$DISK_WARNING" ]; then

    STATUS="WARNING"
fi

echo "Overall Server Status: $STATUS"
