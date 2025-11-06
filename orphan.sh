#!/bin/bash

number=0

while true; do
    
    PID=""
    ps -e -o pid,ppid | while read -r line; do
        PID=$(echo $line | cut -d' ' -f2)
        if [ $PID == 1 ]; then
            number=$((number+1))
        fi
    done
    echo $number
    echo $number >> /tmp/orphan.txt
    sleep 30
done