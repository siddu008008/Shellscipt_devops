#!/bin/bash

REPORT="server_health.csv"

HOST=$(hostname)

IP=$(hostname -I | awk '{print $1}')

UPTIME=$(uptime -p)

CPU=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {
    for(i=1;i<=NF;i++)
        if($i ~ /id/) {
            gsub(/[^0-9.]/,"",$i)
            print 100-$i
        }
}' | cut -d. -f1)

MEM=$(free | awk '/Mem:/ {print int($3/$2*100)}')

DISK=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

DATE=$(date '+%Y-%m-%d_%H:%M:%S')

# Create CSV header
echo "Date,Hostname,IP,Uptime,CPU,Memory,Disk" > "$REPORT"

# Save server information
echo "$DATE,$HOST,$IP,$UPTIME,$CPU,$MEM,$DISK" >> "$REPORT"

echo "Health report generated!"
cat "$REPORT"
