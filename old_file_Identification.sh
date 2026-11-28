#!/bin/bash

DIRECTORY="/var/log"
REPORT="old_files.txt"

echo "Old Files Report" > "$REPORT"

find "$DIRECTORY" -type f -mtime +7 \
-printf "Name: %p | Size: %s bytes | Modified: %TY-%Tm-%Td\n" \
>> "$REPORT"

echo "Report generated successfully!"

cat "$REPORT"
