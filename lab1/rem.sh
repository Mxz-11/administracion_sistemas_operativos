#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: $0 file..."
    exit 1
fi 

if [ -z "$MAX_FILES" ]; then
    if [ $# -ge 10 ]; then
        echo "You are going to delete $# files. Are you sure? (yes/no)"
        
        read -r response

        if [[ "$response" =~ ^[nN][oO]?$ ]]; then
            exit 0
        elif [[ "$response" =~ ^[yY][eE]?[sS]?$ ]]; then
            for arg in "$@"; do
                rm "$arg"
            done
        else
            echo "Not matching response"
            exit 1
        fi 
    else
        for arg in "$@"; do
            rm "$arg"
        done
    fi
else
    if [ $# -ge $MAX_FILES ]; then
        echo "You are going to delete $# files. Are you sure? (yes/no)"
        
        read -r response

        if [[ "$response" =~ ^[nN][oO]?$ ]]; then
            exit 0
        elif [[ "$response" =~ ^[yY][eE]?[sS]?$ ]]; then
            for arg in "$@"; do
                rm "$arg"
            done
        else
            echo "Not matching response"
            exit 1
        fi 
    else
        for arg in "$@"; do
            rm "$arg"
        done
    fi
fi
