#!/bin/bash

source_dir="/home"
destination_dir="/mnt/backups"
backup_level="$1"
tar_name="backup_${backup_level}_$(date +%Y%m%d).tgz"
snapshot_file="$destination_dir/snapshot_${backup_level}.snar"

if [ "$backup_level" -eq 0 ]; then
    echo "Performing full backup (level 0)"
    rm -f "$snapshot_file"

else
    previous_snapshot="$destination_dir/snapshot_$(($backup_level - 1)).snar"
    if [ -f "$previous_snapshot" ]; then
        echo "Using previous snapshot: $previous_snapshot"
        cp "$previous_snapshot" "$snapshot_file"
    else
        echo "No previous snapshot found. Creating fresh incremental backup."
        rm -f "$snapshot_file"
    fi
fi

echo "Creating backup: $destination_dir/$tar_name"
sudo tar cz --listed-incremental="$snapshot_file" -f "$destination_dir/$tar_name" "$source_dir"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully: $destination_dir/$tar_name"
else
    echo "Error: Backup failed."
    exit 1
fi