#!/bin/bash

# Autor: Lucas Metrebian
# Fecha: 09/12/2026
# Descripción: Lista los archivos .sh del directorio actual.

echo "Scripts encontrados en el directorio actual:"

for archivo in *.sh; do
    if [ -f "$archivo" ]; then
        echo "$archivo"
    fi
done
