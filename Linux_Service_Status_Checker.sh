#!/bin/bash

echo "Enter service name:"
read -r name

if systemctl list-unit-files "$name.service" --no-legend | grep -q "$name.service"
then
    if systemctl is-active --quiet "$name"
    then
        echo "Service is ACTIVE"
    else
        echo "Service is NOT ACTIVE"
    fi
else
    echo "Invalid service name"
fi
