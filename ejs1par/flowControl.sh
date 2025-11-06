#!/bin/bash

days=(Monday Tuesday Wednesday Thursday Friday Saturday Sunday)
for day in ${days[*]}
do 
    echo $day
done

for number in 1 2 3 4 5
do 
    echo $number
done

for script in *.sh
do  
    echo $script
done 
