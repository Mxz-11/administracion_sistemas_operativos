#!/bin/bash

if [ $# -ne 1 ]; then
    echo Usage: $0 text_file
    exit 1 #CUALQUIER NUMERO QUE NO SEA EL PUTO 0
fi

lineNum=1

while read line; do
    echo $lineNum : $line
    lineNum=$(($lineNum+1))
done < $1 #changing the stdin to the arguments

#OTRA FORMA DE HACERLO CON AWK (NO RECOMENDABLE)
#awk 'BEGIN { lines=0; } { lines++; print lines ": " $0 }' $1