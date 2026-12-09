#!/bin/bash
# Ejercicio 1 — Positivo, negativo o cero

read -p "Pasame un número por favor: " num

if [ "$num" -gt 0 ]; then
    echo "El número $num es positivo"
elif [ "$num" -lt 0 ]; then
    echo "El número $num es negativo"
else
    echo "El número es igual a cero"
fi
