#!/bin/bash

# Check if a username argument is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <username>"
    exit 1
fi

USERNAME=$1
HOME_DIR="/home/$USERNAME"
BACKUP_DIR="/backups"

# Check if the user's home directory exists
if [ ! -d "$HOME_DIR" ]; then
    echo "Error: Home directory $HOME_DIR does not exist."
    exit 1
fi

# Create the /backups directory if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir -p "$BACKUP_DIR"
    if [ $? -ne 0 ]; then
        echo "Error: Could not create backup directory $BACKUP_DIR."
        exit 1
    fi
fi

# Calculate the size of the user's home directory
HOME_SIZE=$(du -sh "$HOME_DIR" | awk '{print $1}')

# Inform the user about the total size
echo "The directory $HOME_DIR occupies $HOME_SIZE"

# Generate the backup file name with timestamp
TIMESTAMP=$(date +"%y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${USERNAME}_$TIMESTAMP.tgz"

# Create the backup tarball
echo "Creating file $BACKUP_FILE"
tar -czvf "$BACKUP_FILE" "$HOME_DIR"

# Check if the tar command succeeded
if [ $? -eq 0 ]; then
    echo "Backup created successfully: $BACKUP_FILE"
else
    echo "Error: Backup failed."
    exit 1
fi

exit 0

# Develop a script to perform an incremental back-up of a user's home directory passed as an argument.
# The back-up will be stored in a compressed tarball in a directory called /backups. The script will 
# also inform the user about the total size of the home directory before creating the back-up 
# (hint: use the "du" command).
# The tarball file will be named following this pattern: backup_username_YY-MM-DD_HH-MM-SS.tgz 
# (where YY-MM-DD is the current date and HH-MM-SS is the current time).
# The script must behave like this:
# ./backup.sh jaortega
# The directory /home/jaortega occupies 112K
# Creating file /backups/backup_jaortega_23-01-24_23-54-23.tgz
# ...tar command output..