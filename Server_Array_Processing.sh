#!/bin/bash

servers=("server1" "server2" "server3" "server4" "server5")

for i in "${!servers[@]}"
do
    echo "Index: $i - Server: ${servers[$i]}"
done
