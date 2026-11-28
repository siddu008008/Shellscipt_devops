#!/bin/bash

SERVICE="nginx"
LOG_FILE="service.log"

ADMIN="admin@example.com"

if systemctl is-active --quiet "$SERVICE"; then

    echo "$SERVICE is running"

else

    echo "ALERT: $SERVICE is DOWN!"

    echo "$(date) - $SERVICE is DOWN" >> "$LOG_FILE"

    # Send email notification
    echo "$SERVICE service is down!" |
    mail -s "Service Alert" "$ADMIN"

fi
