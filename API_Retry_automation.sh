#!/bin/bash

URL="https://example.com/api"

MAX_RETRIES=5
COUNT=1

while [ "$COUNT" -le "$MAX_RETRIES" ]
do

    echo "Attempt $COUNT"

    HTTP_CODE=$(curl -sS -o /tmp/api_response \
        -w "%{http_code}" \
        --connect-timeout 5 \
        "$URL")

    if [ "$HTTP_CODE" -ge 200 ] &&
       [ "$HTTP_CODE" -lt 300 ]; then

        echo "API request successful!"
        cat /tmp/api_response
        exit 0

    fi

    echo "API failed. HTTP Code: $HTTP_CODE"

    # Stop retrying for client errors
    if [[ "$HTTP_CODE" =~ ^4[0-9][0-9]$ ]]; then
        echo "Client error. Stopping retries."
        exit 1
    fi

    COUNT=$((COUNT+1))

    sleep 3

done

echo "API failed after 5 attempts"
exit 1
