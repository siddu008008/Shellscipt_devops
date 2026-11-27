#!/bin/bash

echo "Enter process name:"
read -r name

pid=$(pgrep "$name")

if [ -n "$pid" ]
then
    echo "Process is RUNNING"
    echo "PID: $pid"
else
    echo "PROCESS NOT RUNNING"
fi
