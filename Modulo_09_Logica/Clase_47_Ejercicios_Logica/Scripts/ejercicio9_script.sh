#!/bin/bash
# Ejercicio 9 — Manejo de errores

# Evitar sobrescribir archivos existentes.
cp -n archivo_inexistente.txt destino.txt

if [ "$?" -ne 0 ]; then
    echo "Error: No se pudo copiar el archivo"
else
    echo "El comando finalizó sin error"
fi
