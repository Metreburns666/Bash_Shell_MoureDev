#!/bin/bash
# Nombre: practicar.sh
# Descripción: Recordatorio para practicar lunes, miércoles y viernes

archivo="$HOME/recordatorios.log"
dia_semana=$(date '+%A')

echo "[$(date '+%Y-%m-%d %H:%M:%S')] - $dia_semana - Hoy toca practicar" >> "$archivo"
