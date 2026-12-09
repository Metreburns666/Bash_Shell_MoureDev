#!/bin/bash
# Ejercicio 8 — Función de suma
# return devuelve códigos de estado entre 0 y 255.
# Se utiliza echo para devolver el resultado aritmético.

sumar() {
    local num1=$1
    local num2=$2
    local suma=$((num1 + num2))

    echo "$suma"
}

read -p "Introduce el primer número: " a
read -p "Introduce el segundo número: " b

resultado=$(sumar "$a" "$b")

echo "El resultado es: $resultado"
