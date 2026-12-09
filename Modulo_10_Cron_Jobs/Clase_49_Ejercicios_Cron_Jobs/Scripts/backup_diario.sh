#!/bin/bash
# Nombre: backup_diario.sh
# Descripción: Realiza backup comprimido de una carpeta

carpeta_origen="$HOME/documentos"
carpeta_destino="$HOME/backups"
fecha=$(date '+%Y%m%d_%H%M%S')
nombre_backup="backup_${fecha}.tar.gz"
log_file="$carpeta_destino/backup.log"

mkdir -p "$carpeta_destino"

if tar -czf "$carpeta_destino/$nombre_backup" -C "$HOME" "documentos" 2>/dev/null; then
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Backup exitoso: $nombre_backup" >> "$log_file"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Error en backup" >> "$log_file"
fi

# Opcional: Eliminar backups antiguos
find "$carpeta_destino" -name "backup_*.tar.gz" -mtime +7 -delete
