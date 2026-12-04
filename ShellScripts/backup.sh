#!/bin/bash
# Author: Aashi Jain (Roll No: 2601420011)
# Description: Creates a timestamped .tar.gz backup of a folder.
# Usage: ./backup.sh <folder>

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
LOG_FILE="$BACKUP_DIR/backup.log"

# 1. Argument check
if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE="$1"

# 2. Folder existence check
if [ ! -d "$SOURCE" ]; then
    echo "Error: folder '$SOURCE' does not exist."
    exit 1
fi

# 3. Create the backup
mkdir -p "$BACKUP_DIR"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_FILE"

if tar -czf "$BACKUP_PATH" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_PATH" | cut -f1)
    echo "Backup successful!"
    echo "File : $BACKUP_FILE"
    echo "Size : $SIZE"
    echo "$(date +"%Y-%m-%d %H:%M:%S") | SUCCESS | $BACKUP_FILE | $SIZE | source: $SOURCE" >> "$LOG_FILE"
else
    echo "Error: backup failed."
    echo "$(date +"%Y-%m-%d %H:%M:%S") | FAILED | source: $SOURCE" >> "$LOG_FILE"
    exit 1
fi
