#!/bin/bash

LOG="/var/log/myapp/app.log"

REPORT="/home/ubuntu/daily_report.txt"

YESTERDAY=$(date -d "yesterday" +%Y-%m-%d)

echo "Daily Application Log Report" > "$REPORT"

echo "Date: $YESTERDAY" >> "$REPORT"

ERRORS=$(grep "$YESTERDAY" "$LOG" | grep -c "ERROR")

WARNINGS=$(grep "$YESTERDAY" "$LOG" | grep -c "WARNING")

echo "Total Errors: $ERRORS" >> "$REPORT"

echo "Total Warnings: $WARNINGS" >> "$REPORT"

echo "Report generated!"
