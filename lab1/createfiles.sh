#!/bin/bash

if [ $# -ne 2 ]; then
    echo Usage: $0 directory num_of_files
    exit 1
fi 

if [ ! -d "$1" ]; then
    echo "$1 is not a valid directory"
    exit 1
fi

for ((i = 1; i <= $2; i++)); do
    filename="$1/file$i"
    touch "$filename"
done