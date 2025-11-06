#!/bin/bash

if [ $# -eq 0 ]; then
    echo Usage: $0 filename "[filename]"
    exit 1
fi

type_of_file(){
    if [ -d "$1" ]; then
        echo "$1 is a directory"
    elif [ -f "$1" ]; then
        echo "$1 is a regular file"
    else
        echo "The file does not exist"
    fi
}

for arg in "$@"; do
    type_of_file "$arg"
done