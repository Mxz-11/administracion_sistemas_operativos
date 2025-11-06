#!/bin/bash

IFS=';'
while read -r name phone; do
    echo $name
done < phonebook.txt

#OTRAS FORMAS DE HACERLO

#cut -d ';' -f 1  phonebook.txt | uniq
#sed 's/;.*$//' phonebook.txt | uniq
#awk -F ';' '{ print $1; } phonebook.txt | uniq