#!/bin/bash

current_dir=$(pwd)
depth=0

while [ "$current_dir" != "/" ]; do
    cd ..
    depth=$((depth+1))
    current_dir=$(pwd)
done

echo the depth of the directory is: $depth


#OTRA FORMA DE HACER EL MISMO EJERCICIO

#depth2=$(pwd | tr '/' '\n' | wc -l)
#depth2=$((depth2-1))
#echo the depth of the directory is: $depth2