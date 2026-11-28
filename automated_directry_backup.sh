#!/bin/bash

SOURCE="/home/ubuntu/myapp"
DEST="/home/ubuntu/backups"

DATE=$(date +%Y%m%d_%H%M%S)

mkdir -p "$DEST"

BACKUP="$DEST/backup_$DATE.tar.gz"

echo "Starting backup..."

tar -czf "$BACKUP" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then

    echo "Backup created successfully!"

    # Verify archive
    if tar -tzf "$BACKUP" > /dev/null; then
        echo "Backup verification successful!"
    else
        echo "Backup verification failed!"
        exit 1
    fi

else

    echo "Backup failed!"
    exit 1

fi
