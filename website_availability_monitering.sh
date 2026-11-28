#!/bin/bash

FILE="urls.txt"

while read -r URL
do

    [ -z "$URL" ] && continue

    echo "Checking $URL"

    RESULT=$(curl -sS -o /dev/null \
        --connect-timeout 5 \
        -w "%{http_code} %{time_total}" "$URL")

    if [ $? -ne 0 ]; then
        echo "$URL is UNAVAILABLE"
        continue
    fi

    CODE=$(echo "$RESULT" | awk '{print $1}')
    TIME=$(echo "$RESULT" | awk '{print $2}')

    echo "HTTP Code: $CODE"
    echo "Response Time: $TIME seconds"

    if [ "$CODE" -lt 200 ] || [ "$CODE" -ge 400 ]; then

        echo "Website is UNAVAILABLE"

    elif awk -v t="$TIME" 'BEGIN {exit !(t > 3)}'; then

        echo "WARNING: Website is SLOW"

    else

        echo "Website is HEALTHY"

    fi

    echo "-----------------------"

done < "$FILE"
