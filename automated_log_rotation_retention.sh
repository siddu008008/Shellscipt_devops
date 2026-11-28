#!/bin/bash

LOG_DIR="/var/log/myapp"

BACKUP_DIR="/var/log/myapp/archive"

RETENTION_DAYS=30

DRY_RUN=true

mkdir -p "$BACKUP_DIR"

echo "Starting log rotation..."

# Find old rotated logs, excluding the active app.log
find "$LOG_DIR" -maxdepth 1 -type f \
    -name "*.log.*" -mtime +7 |
while read -r FILE
do

    ARCHIVE="$BACKUP_DIR/$(basename "$FILE").gz"

    if [ "$DRY_RUN" = true ]; then

        echo "DRY RUN: Would compress $FILE"

    else

        echo "Compressing $FILE"

        gzip -c "$FILE" > "$ARCHIVE"

        if gzip -t "$ARCHIVE"; then

            rm "$FILE"

            echo "Archive successful: $ARCHIVE"

        else

            echo "ERROR: Compression verification failed"

            rm -f "$ARCHIVE"

        fi

    fi

done

# Delete old archived files after retention period
find "$BACKUP_DIR" -type f -name "*.gz" -mtime +"$RETENTION_DAYS" |
while read -r FILE
do

    if [ "$DRY_RUN" = true ]; then

        echo "DRY RUN: Would delete $FILE"

    else

        rm "$FILE"

        echo "Deleted expired archive: $FILE"

    fi

done

echo "Log rotation completed!"
