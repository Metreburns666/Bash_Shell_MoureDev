#!/bin/bash
# Nombre: fecha_hora.sh
# Descripción: Guarda la fecha y hora actual en un archivo

archivo="$HOME/fecha_hora.log"

echo "Fecha y hora: $(date '+%d/%m/%Y %H:%M:%S')" >> "$archivo"
