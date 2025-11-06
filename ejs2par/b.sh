 #!/bin/bash

# Parameters
source_dir="$1"        # Source directory for the backup
destination_dir="$2"   # Destination directory for the backups
backup_level="$3"      # Backup level (0 = full, 1+ = incremental)
tar_name="backup_${backup_level}_$(date +%Y%m%d_%H%M%S).tgz" # Unique tar name
snapshot_file="$destination_dir/snapshot_${backup_level}.snar"

# Handle level 0 (full backup)
if [ "$backup_level" -eq 0 ]; then
    echo "Performing full backup (level 0)"
    rm -f "$snapshot_file" # Start with a fresh snapshot for full backups

# Handle incremental backups
else
    previous_snapshot="$destination_dir/snapshot_$(($backup_level - 1)).snar"
    if [ -f "$previous_snapshot" ]; then
        echo "Using previous snapshot: $previous_snapshot"
        cp "$previous_snapshot" "$snapshot_file" # Copy previous snapshot
    else
        echo "No previous snapshot found. Creating fresh incremental backup."
        rm -f "$snapshot_file"
    fi
fi

# Create the backup
echo "Creating backup: $destination_dir/$tar_name"
tar cz --listed-incremental="$snapshot_file" -f "$destination_dir/$tar_name" "$source_dir"

# Verify if the backup succeeded
if [ $? -eq 0 ]; then
    echo "Backup completed successfully: $destination_dir/$tar_name"
else
    echo "Error: Backup failed."
    exit 1
fi