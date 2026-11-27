#!/bin/bash

for dir in development testing staging production
do
    mkdir -p "$dir"

    if [ -d "$dir" ]
    then
        echo "$dir directory created successfully"
    else
        echo "Failed to create $dir"
    fi
done
