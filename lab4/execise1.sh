#!/bin/bash

if [ "$SUDO_USER" ]; then
    HOME_DIR=$(eval echo ~$SUDO_USER)  
else
    HOME_DIR="/home/$USER"
fi

BACKUP_DIR="/backup"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/home_backup_$TIMESTAMP.tar.gz"
SNAPSHOT_FILE="$BACKUP_DIR/last_snapshot.snar"

mkdir -p "$BACKUP_DIR"

tar --create --gzip --file="$BACKUP_FILE" --listed-incremental="$SNAPSHOT_FILE" "$HOME_DIR"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully: $BACKUP_FILE"
else
    echo "Backup failed!"
    exit 1
fi
