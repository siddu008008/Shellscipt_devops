#!/bin/bash

APP_NAME="myapp"
CONFIG_FILE="/home/ubuntu/myapp/config.yml"
APP_DIR="/home/ubuntu/myapp"
PORT=8080

ERROR=0

echo "Starting deployment validation..."

# Check environment variable
if [ -z "$APP_NAME" ]; then
    echo "ERROR: APP_NAME is missing"
    ERROR=1
fi

# Check configuration file
if [ ! -f "$CONFIG_FILE" ]; then
    echo "ERROR: Configuration file missing"
    ERROR=1
fi

# Check application port
if ss -lnt | awk '{print $4}' | grep -Eq "[:.]${PORT}$"; then
    echo "ERROR: Port $PORT is already in use"
    ERROR=1
fi

# Check directory permissions
if [ ! -w "$APP_DIR" ]; then
    echo "ERROR: Directory is not writable"
    ERROR=1
fi

# Final result
if [ "$ERROR" -eq 0 ]; then
    echo "All validations passed!"
    echo "Deployment can proceed."
else
    echo "Validation failed!"
    echo "Deployment stopped."
    exit 1
fi
