#!/bin/bash

select day in Monday Tuesday Wednesday Thursday Friday Saturday Sunday
do 
    case $day in
        Monday)
            echo "Correct!"
            break
            ;;
        Tuesday | Wednesday | Thursday | Friday | S*)
            echo "Try again!"
            ;;
        *)
            echo "Select an option between 1 and 7"
            ;;
    esac
done