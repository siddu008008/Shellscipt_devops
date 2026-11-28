#!/bin/bash

INPUT="servers.txt"

REACHABLE="reachable.txt"
UNREACHABLE="unreachable.txt"

> "$REACHABLE"
> "$UNREACHABLE"

while read -r SERVER
do

    # Skip empty lines
    [ -z "$SERVER" ] && continue

    echo "Checking $SERVER..."

    if ssh -o BatchMode=yes \
           -o ConnectTimeout=5 \
           -o StrictHostKeyChecking=accept-new \
           "user@$SERVER" "exit" 2>/dev/null; then

        echo "$SERVER" >> "$REACHABLE"
        echo "$SERVER is REACHABLE"

    else

        echo "$SERVER" >> "$UNREACHABLE"
        echo "$SERVER is UNREACHABLE"

    fi

done < "$INPUT"

echo "Connectivity checking completed!"
