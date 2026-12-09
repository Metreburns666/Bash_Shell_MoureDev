#!/bin/bash
# Ejercicio 5 — Contador de números

contador=0

while true; do
    read -p "Introduce un número: " num || break

    if [ "$num" -eq 0 ]; then
        break
    fi

    ((contador++))
done

echo "Introdujiste $contador números en total"
