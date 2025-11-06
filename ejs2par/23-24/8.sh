#!/bin/bash

# Threshold for CPU usage
CPU_THRESHOLD=50.0

# Get the list of processes consuming more than the specified CPU threshold
PROCESS_LIST=$(ps -e -o pid=,%cpu=,ni= --sort=-%cpu | while read -r line; do
    PID=$(echo $line | cut -d' ' -f1)
    CPU=$(echo $line | cut -d' ' -f2)
    NI=$(echo $line | cut -d' ' -f3)
    if (( $(echo "$CPU > $CPU_THRESHOLD" | bc -l) )); then
        echo "$PID $CPU $NI"
    fi
done)

# Check if there are any processes to modify
if [ -z "$PROCESS_LIST" ]; then
    echo "No processes found consuming more than $CPU_THRESHOLD% CPU."
    exit 0
fi

# Process each line of the output
while read -r PID CPU_USAGE CURRENT_PRIORITY; do
    # Calculate the new priority
    NEW_PRIORITY=$((CURRENT_PRIORITY + 2))

    # Display information about the process
    echo "Process $PID is consuming $CPU_USAGE% CPU with a nice priority of $CURRENT_PRIORITY."
    echo "Setting new nice priority to $NEW_PRIORITY."

    # Change the priority of the process
    renice $NEW_PRIORITY -p $PID >/dev/null 2>&1

    # Check if renice command succeeded
    if [ $? -eq 0 ]; then
        echo "Successfully updated priority for process $PID."
    else
        echo "Failed to update priority for process $PID. Ensure you have sufficient permissions."
    fi

done <<< "$PROCESS_LIST"

exit 0


# Our company want to set up the following backup plan for the /home directory of our server:
# Every sunday, a level zero backup will be made.
# Every Monday, Wensday and Friday, a level 1 backup will be made.
# Every Tuesday, Thursday and Saturday, a level 2 backup will be made.
# The backups will be in tar format and compressed with gzip to save space.
# The backup file will have the following name: backup_N_YYYYMMDD.tgz, where N is the backup level, YYYY is the 4-digit year, MM is the 2-digit month number and DD is the 2-digit day number. For example: backup_1_20231211.tgz
# Backups will be stored in /mnt/backups.
# Carry out the needed actions to implement this plan:
# Develop a shell script to generate the backups.
# Schedule the shell script at the specified time.