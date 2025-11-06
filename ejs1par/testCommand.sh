#!/bin/bash


if [ $# -ne 3 ]; then
  echo "Se requieren exactamente 3 parámetros."
  exit 1
fi

parameter1=$1
parameter2=$2
parameter3=$3

if [ $parameter1 -gt $parameter2 ]; then
  result=$((parameter1 + parameter3))
  echo "La suma de parameter1 y parameter3 es: $result"
else
	echo "El parametro 1 ($parameter1) no es mayor que el parametro 2 ($parameter2)"
fi

