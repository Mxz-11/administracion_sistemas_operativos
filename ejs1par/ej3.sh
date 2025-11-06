#!/bin/bash

if [ $# -eq 0 ]; then
    echo Usage: $0 arguments
    exit 1 #CUALQUIER NUMERO QUE NO SEA EL PUTO 0
fi

i=1

for args in $@; do
    echo "Parameter $i:" $args
    i=$((i+1))
done