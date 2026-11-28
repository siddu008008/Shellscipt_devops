#!/bin/bash

USER="ubuntu"

REPORT="multi_server_report.txt"

> "$REPORT"

while read -r SERVER
do

    [ -z "$SERVER" ] && continue

    echo "Checking server: $SERVER"

    # Connect to remote server with timeout
    RESULT=$(timeout 15 ssh \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        -o StrictHostKeyChecking=accept-new \
        "$USER@$SERVER" '

        echo "Hostname: $(hostname)"

        echo "Uptime: $(uptime -p)"

        echo "Memory:"
        free -h

        echo "Disk:"
        df -h /

        echo "CPU:"
        top -bn1 | head -5

    ' 2>&1)

    if [ $? -eq 0 ]; then

        echo "SERVER: $SERVER" >> "$REPORT"
        echo "$RESULT" >> "$REPORT"

        echo "Server is reachable"

    else

        echo "SERVER: $SERVER - CONNECTION FAILED" >> "$REPORT"

        echo "Server is unreachable"

    fi

    echo "------------------------" >> "$REPORT"

done < servers.txt

echo "Consolidated report generated!"

cat "$REPORT"
