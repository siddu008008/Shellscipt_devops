#!/bin/bash

FILE="servers.csv"
REPORT="unhealthy_servers.txt"

CPU_LIMIT=80
MEM_LIMIT=80
DISK_LIMIT=80

echo "Unhealthy Server Report" > "$REPORT"

while IFS=, read -r HOST CPU MEM DISK
do

    # Skip header
    [ "$HOST" = "hostname" ] && continue

    if [ "$CPU" -ge "$CPU_LIMIT" ] ||
       [ "$MEM" -ge "$MEM_LIMIT" ] ||
       [ "$DISK" -ge "$DISK_LIMIT" ]; then

        echo "$HOST CPU=$CPU% MEM=$MEM% DISK=$DISK%" |
        tee -a "$REPORT"

    fi

done < "$FILE"

echo "Report generated!"
