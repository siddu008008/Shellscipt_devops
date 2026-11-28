#!/bin/bash

OLD="config_old.txt"
NEW="config_new.txt"

REPORT="config_difference.txt"

echo "Configuration Comparison" > "$REPORT"

diff -u "$OLD" "$NEW" >> "$REPORT"

echo "Comparison completed!"

cat "$REPORT"
