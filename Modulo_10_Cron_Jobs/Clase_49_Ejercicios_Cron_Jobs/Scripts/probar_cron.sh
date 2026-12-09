#!/bin/bash
# Nombre: probar_cron.sh
# Descripción: Script de prueba para verificar cron

archivo="$HOME/prueba_cron.log"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Probando cron - Ejecución exitosa" >> "$archivo"
echo "Cron ejecutado correctamente a las $(date '+%H:%M:%S')"
