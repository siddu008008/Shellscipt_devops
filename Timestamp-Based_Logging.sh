#!/bin/bash

LOGFILE="application.log"

log()
{
    level=$1
    message=$2

    echo "$(date '+%Y-%m-%d %H:%M:%S') [$level] $message" >> "$LOGFILE"
}

log INFO "Application started"
log WARNING "High memory usage"
log ERROR "Database connection failed"
log INFO "User logged in"
log WARNING "Disk usage increasing"

echo "Logs generated successfully"
cat "$LOGFILE"
