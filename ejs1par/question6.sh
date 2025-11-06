#!/bin/bash

while true; do
    echo "Seleccione una opción:"
    echo "1) Add task"
    echo "2) Display all tasks"
    echo "3) Display pending tasks"
    echo "4) Quit"
    read -p "#? " choice
    case $choice in
            1)
                read -p "Enter the task: " task
                echo $task ";P" >> task.txt
                ;;
            2)
                IFS=';'
                while read -r task pend; do
                    echo $task
                    if [ $pend == P ]; then
                        echo "[pending]"
                    else
                        echo "[completed]"
                    fi
                done < task.txt
                ;;
            3)
                IFS=';'
                while read -r task pend; do
                    if [[ "$pend" == "P" ]]; then
                        found=true
                        echo $task
                    fi
                done < task.txt
                ;;
            4)
                break
                ;;
            *)
                echo Unknown option
                ;;
    esac
done