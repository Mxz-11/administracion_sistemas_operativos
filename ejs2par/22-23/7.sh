#!/bin/bash

# Get the PID and CPU usage of all processes, sorted by CPU usage in descending order
TOP_PROCESS=$(ps -e -o pid=,%cpu= --sort=-%cpu | head -n 1)

# Extract the PID and CPU usage from the output
PID=$(echo $TOP_PROCESS | cut -d' ' -f1)
CPU_USAGE=$(echo $TOP_PROCESS | cut -d' ' -f3)

# Get the nice priority of the top process
CURRENT_PRIORITY=$(ps -e -q $PID -o ni= | tr -s ' ' | cut -d' ' -f2)

# Display information about the process
echo "The process $PID is consuming $CPU_USAGE% CPU with a nice priority of $CURRENT_PRIORITY"

# Calculate the new priority
NEW_PRIORITY=$((CURRENT_PRIORITY + 2))

# Change the nice priority of the process
renice $NEW_PRIORITY -p $PID >/dev/null 2>&1

# Check if the renice command succeeded
if [ $? -eq 0 ]; then
    echo "Setting the nice priority to $NEW_PRIORITY"
    echo "$PID (process ID) old priority $CURRENT_PRIORITY, new priority $NEW_PRIORITY"
else
    echo "Failed to change the priority of process $PID. Make sure you have the necessary permissions."
fi

exit 0

# Develop a script to identify which process is consuming the most CPU. Then, print a message that shows the PID,
# the amount of consumed CPU and the nice priority of that process. Finally, the script will decrease the priority 
# of the process by 2 units.The script must behave like this:
# ./checkProcesses.sh
# The process 17360 is consuming 99.2 with a nice priority of 10
# Setting the nice priority to 12
# 17360 (process ID) old priority 10, new priority 12
# Hints:
# -Use this command to get the PID and CPU usage of each process (it removes the header): ps -e -o pid= -o %cpu=
# -Use this command to display only one specific process using ps: ps -e  -q <PID> (Replacing <PID> by the PID of the process you want to display)