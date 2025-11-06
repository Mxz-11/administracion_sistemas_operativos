#!/bin/bash

if [ $# -ne 1 ] && [ $# -ne 2 ]; then
    echo Usage: $0 text_file [outfile]
    exit 1
fi 

echo -n > $2    #truncar el fichero para que no haya nada

prev_line=""
first=1 #booleano para ver que es la primera linea

while read line; do
    if [ $first -eq 1 ] || [ "$line" != "$prev_line" ]; then
        if [ $# -eq 1 ]; then
            echo $line
        else
            echo $line >> $2
        fi
        first=0
    fi
    prev_line=$line
done < $1



#OTRA FORMA DE HACERLO MÁS FACIL
#remove_repeated(){
#   while read line; do
#       if [ $first -eq 1 ] || [ "$line" != "$prev_line" ]; then
#            echo $line
#            fist=0
#       fi
#       prev_line=$line
#   done < $1
#}
#if [ $# -eq 1 ]; then
#   remove_repeated $1
#else
#   remove_repeated $1 > $2
#fi

#SE HACE UNA FUNCION A LA QUE SE LE PASA COMO PARAMETROS TODO. PUNTO PELOTA