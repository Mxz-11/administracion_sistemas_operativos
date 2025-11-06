#!/bin/bash

if [ $# -ne 1 ]; then
    echo Usage: $0 text_file
    exit 1 #CUALQUIER NUMERO QUE NO SEA EL PUTO 0
fi

lineNum=1

while read line; do
    lineNum=$(($lineNum+1))
done < $1

echo El numero de lineas es $lineNum