#!/bin/bash

read -p "Enter a file name: " input

if [ -d "$input" ]; then
    echo "$input is a directory"
elif [ -f "$input" ]; then
    echo "$input is a regular file"
else
    echo "The file does not exist"
fi