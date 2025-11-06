#!/bin/bash

while true; do
    echo "Seleccione una opción:"
    echo "1) List people"
    echo "2) Print money"
    echo "3) Create files"
    echo "4) Exit"
    read -p "#? " choice

    case $choice in
        1)
            while IFS=';' read -r name salary company; do
                echo $name
            done < millonaires.txt 
            ;;
        2)
            read -p "Enter the person name: " person

            found=false

            while IFS=';' read -r name salary company; do
                person="$(echo "$person" | xargs)"
                if [[ "$person" == "$name" ]]; then
                    found=true
                    echo "$person has $salary"
                    break
                fi
            done < millonaires.txt

            if [ "$found" = false ]; then
                echo "Person not found"
            fi

            ;;
        3)
            mkdir companies

            while IFS=';' read -r name salary company; do
                name="$(echo "$name" | xargs)"
                salary="$(echo "$salary" | xargs)"
                company="$(echo "$company" | xargs)"
                
                company_dir="companies/${company// /_}"

                if [ ! -d "$company_dir" ]; then
                    mkdir -p "$company_dir"  
                fi
                
                file_path="$company_dir/${name// /_}.txt"

                 echo "$salary" > "$file_path" 

            done < millonaires.txt


            ;;
        4)

            break
            ;;
        *)
            echo Unknown option
            ;;
    esac
done