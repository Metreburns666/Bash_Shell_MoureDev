#!/bin/bash
# Nombre: sistema_ok.sh
# Descripción: Monitoreo simple del sistema

log_file="$HOME/sistema_monitor.log"

carga=$(uptime | awk -F'load average:' '{print $2}' | awk '{print $1}')
memoria_libre=$(free -h 2>/dev/null | grep Mem | awk '{print $4}' || echo "N/A")

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Sistema OK - Carga: $carga - Memoria libre: $memoria_libre" >> "$log_file"
