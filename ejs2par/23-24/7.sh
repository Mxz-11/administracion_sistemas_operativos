#!/bin/bash

# Define the backup directory and source directory
BACKUP_DIR="/mnt/backups"
SOURCE_DIR="/home"

# Ensure the backup directory exists
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
fi

# Determine the backup level based on the day of the week
DAY_OF_WEEK=$(date +%u) # 1 (Monday) to 7 (Sunday)
if [ "$DAY_OF_WEEK" -eq 7 ]; then
    BACKUP_LEVEL=0
elif [ "$DAY_OF_WEEK" -eq 1 ] || [ "$DAY_OF_WEEK" -eq 3 ] || [ "$DAY_OF_WEEK" -eq 5 ]; then
    BACKUP_LEVEL=1
else
    BACKUP_LEVEL=2
fi

# Generate the backup file name
DATE=$(date +"%Y%m%d")
BACKUP_FILE="$BACKUP_DIR/backup_${BACKUP_LEVEL}_${DATE}.tgz"

# Create the backup
echo "Creating level $BACKUP_LEVEL backup: $BACKUP_FILE"
tar --listed-incremental="$BACKUP_DIR/snapshot_${BACKUP_LEVEL}.snar" -czf "$BACKUP_FILE" "$SOURCE_DIR"

# Verify the backup creation
if [ $? -eq 0 ]; then
    echo "Backup created successfully: $BACKUP_FILE"
else
    echo "Backup failed."
    exit 1
fi

exit 0

# Level 0 backup every Sunday at 2 AM
# 0 2 * * 7 /path/to/backup.sh

# Level 1 backup every Monday, Wednesday, and Friday at 2 AM
# 0 2 * * 1,3,5 /path/to/backup.sh

# Level 2 backup every Tuesday, Thursday, and Saturday at 2 AM
# 0 2 * * 2,4,6 /path/to/backup.sh



#Enunciado:
# Our company want to set up the following backup plan for the /home directory of our server:
# - Every sunday, a level zero backup will be made.
# - Every Monday, Wensday and Friday, a level 1 backup will be made.
# - Every Tuesday, Thursday and Saturday, a level 2 backup will be made.
# - The backups will be in tar format and compressed with gzip to save space.
# - The backup file will have the following name: backup_N_YYYYMMDD.tgz, where N is the backup level,
#  YYYY is the 4-digit year, MM is the 2-digit month number and DD is the 2-digit day number. For example: backup_1_20231211.tgz
# - Backups will be stored in /mnt/backups.

# Carry out the needed actions to implement this plan:
# - Develop a shell script to generate the backups.
# - Schedule the shell script at the specified time.