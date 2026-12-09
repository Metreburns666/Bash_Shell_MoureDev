#!/bin/bash
# Ejercicio 6 — Break y continue

for i in {1..10}; do

    if [ "$i" -eq 5 ]; then
        continue
    fi

    echo "$i"

    if [ "$i" -eq 8 ]; then
        break
    fi
done
