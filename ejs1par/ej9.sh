#!/bin/bash

if [ $# -lt 2 ]; then
    echo "Usage: $0 [-d] [-f] directory"
    exit 1
fi

#VARIABLES BOOLEANAS PARA CONTROLAR LOS FLAGS
count_dirs=0
count_files=0
#VARIABLE PARA GUARDAR EL DIRECTORIO A BUSCAR
target_dir=""

for arg in "$@"; do
    case $arg in
        -d)
            #ACTIVAMOS EL FLAG
            count_dirs=1
            echo Counting directories
            ;;
        -f)
            #ACTIVAMOS EL FLAG
            count_files=1
            echo Counting files
            ;;
        *)
            #GUARDAMOS EL DIRECTORIO A BUSCAR
            if [ -d "$arg" ]; then
                target_dir="$arg"
            fi
            ;;
    esac
done

#CONFIRMAMOS QUE EL DIRECTORIO EXISTA
if [ -z "$target_dir" ]; then
    echo "Error: A valid directory must be provided."
    exit 1
fi

#BUSCAMOS CON FIND LOS DIRECTORIOS
if [ $count_dirs -eq 1 ]; then
    num_dirs=$(find "$target_dir" -type d | wc -l)
    echo "Number of directories: $num_dirs"
fi

#BUSCAMOS CON FIND LOS ARCHIVOS
if [ $count_files -eq 1 ]; then
    num_files=$(find "$target_dir" -type f | wc -l)
    echo "Number of files: $num_files"
fi

#SUMAMOS EL TOTAL EN CASO QUE AMBOS FLAGS ESTEN ACTIVOS
if [ $count_dirs -eq 1 ] && [ $count_files -eq 1 ]; then
    total=$((num_dirs + num_files))
    echo "Total number of items: $total"
fi