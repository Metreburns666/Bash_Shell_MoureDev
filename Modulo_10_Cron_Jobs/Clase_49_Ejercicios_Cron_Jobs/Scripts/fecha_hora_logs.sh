#!/bin/bash
# Nombre: fecha_hora_logs.sh
# Descripción: Guarda fecha/hora con manejo de salida y errores

archivo="$HOME/fecha_hora_output.log"

echo "=== Inicio de ejecución ==="
echo "Fecha y hora: $(date '+%d/%m/%Y %H:%M:%S')" >> "$archivo"

if [ $? -eq 0 ]; then
    echo "Registro exitoso"
else
    echo "Error al escribir en el archivo" >&2
fi
