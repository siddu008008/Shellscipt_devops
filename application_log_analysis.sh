#!/bin/bash

LOG="app.log"

echo "Total ERROR:"
grep -c "ERROR" "$LOG"

echo "Total WARNING:"
grep -c "WARNING" "$LOG"

echo "Total INFO:"
grep -c "INFO" "$LOG"

echo ""
echo "Top 5 Error Messages:"

grep "ERROR" "$LOG" |
sed 's/.*ERROR[: ]*//' |
sort |
uniq -c |
sort -nr |
head -5
