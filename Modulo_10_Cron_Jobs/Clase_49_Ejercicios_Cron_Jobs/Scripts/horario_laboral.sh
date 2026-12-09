#!/bin/bash
# Nombre: horario_laboral.sh
# Descripción: Registra la hora durante el horario laboral

archivo="$HOME/horario_laboral.log"

echo "Hora registrada: $(date '+%H:%M:%S - %d/%m/%Y')" >> "$archivo"
