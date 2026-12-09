#!/bin/bash
# Nombre: limpiar_logs.sh
# Descripción: Elimina archivos .log de carpeta temporal

carpeta_temporal="$HOME/temp_logs"
log_limpieza="$HOME/limpieza.log"

mkdir -p "$carpeta_temporal"
cantidad_antes=$(find "$carpeta_temporal" -name "*.log" -type f | wc -l)
find "$carpeta_temporal" -name "*.log" -type f -delete
cantidad_despues=$(find "$carpeta_temporal" -name "*.log" -type f | wc -l)
eliminados=$((cantidad_antes - cantidad_despues))

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Archivos .log eliminados: $eliminados" >> "$log_limpieza"
