#!/bin/bash

days=(Monday Tuesday Wednesday Thursday Friday Saturday Sunday)
workdays=0

for day in ${days[*]}; do
    if [ $workdays -le 4 ]; then
        echo $day
        workdays=$((workdays+1))
    else    
        break
    fi
done
