#!/bin/bash

df -h | awk 'NR>1 {print $5, $6}' | while read -r usage mount
do
    usage=${usage%\%}

    if [ "$usage" -gt 80 ]
    then
        echo "WARNING: $mount is using $usage%"
else
	echo "Normal: $mount is using $usege%"
    fi
done

