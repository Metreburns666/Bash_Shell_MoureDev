#!/bin/bash
# Nombre: hola_cron.sh
# Descripción: Escribe un mensaje en un archivo cada 5 minutos

archivo="$HOME/hola_cron.log"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Hola desde cron" >> "$archivo"
