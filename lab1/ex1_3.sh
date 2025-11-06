#!/bin/bash

if [ $# -ne 1 ]; then
    echo Usage: $0 filename
    exit 1
fi

if [ -d "$1" ]; then
    echo "$1 is a directory"
elif [ -f "$1" ]; then
    echo "$1 is a regular file"
else
    echo "The file does not exist"
fi