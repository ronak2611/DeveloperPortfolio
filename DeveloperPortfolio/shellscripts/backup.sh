#!/bin/bash
# Author: Ronak, Roll No: 2601730450

# Check that an argument is provided
if [ $# -eq 0 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# Check that the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
FILENAME="backup_$TIMESTAMP.tar.gz"
DEST="$BACKUP_DIR/$FILENAME"

# Create the compressed archive
tar -czf "$DEST" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

if [ $? -eq 0 ]; then
    SIZE=$(du -h "$DEST" | cut -f1)
    echo "Backup successful: $FILENAME (Size: $SIZE)"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCCESS - $FILENAME" >> "$BACKUP_DIR/backup.log"
else
    echo "Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') - FAILED - $FILENAME" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
