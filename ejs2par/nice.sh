#!/bin/bash

# LIMITE DE MEMORIA A USAR
MEM_THRESHOLD=20.0

# OBTENER LOS PROCESOS QUE SE PASAN DE ESE LÍMITE
PROCESS_LIST=$(ps -e -o pid=,%mem=,ni= --sort=-%mem | while read -r line; do
    PID=$(echo $line | cut -d' ' -f1)
    MEM=$(echo $line | cut -d' ' -f2)
    NI=$(echo $line | cut -d' ' -f3)
    if (( $(echo "$MEM > $MEM_THRESHOLD" | bc -l) )); then
        echo "$PID $MEM $NI"
    fi
done)

# MIRAR SI HAY ALGÚN PROCESO QUE TRATAR
if [ -z "$PROCESS_LIST" ]; then
    echo "No processes found consuming more than $MEM_THRESHOLD% memory."
    exit 0
fi

# EJECUTAR PARA CADA PROCESO
while read -r PID MEM_USAGE CURRENT_PRIORITY; do
    # CALCULAR LA NUEVA PRIORIDAD
    NEW_PRIORITY=$((CURRENT_PRIORITY + 2))

    # MOSTRAR INFORMACIÓN
    echo "Process $PID is consuming $MEM_USAGE% memory with a nice priority of $CURRENT_PRIORITY."
    echo "Setting new nice priority to $NEW_PRIORITY."

    # CAMBIAR LA PRIORIDAD
    renice $NEW_PRIORITY -p $PID >/dev/null 2>&1

    # VER SI EL COMANDO HA FUNCIONADO
    if [ $? -eq 0 ]; then
        echo "Successfully updated priority for process $PID."
    else
        echo "Failed to update priority for process $PID. Ensure you have sufficient permissions."
    fi

done <<< "$PROCESS_LIST"

exit 0
