#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 file"
    exit 1
fi

found=""

IFS=':'
for dir in $PATH; do
    if [ -f "$dir/$1" ]; then
        found="$dir"
        break
    fi
done

if [ -n "$found" ]; then
    echo "File found in $found"
else
    echo "$1 not found"
fi