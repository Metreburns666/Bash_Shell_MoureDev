#!/bin/bash
# Ejercicio 3 — Menú de opciones

echo "=== MENÚ PRINCIPAL ==="
echo "1. Mostrar fecha y hora"
echo "2. Listar archivos"
echo "3. Mostrar información del usuario"

read -p "Selecciona una opción: " opcion

case "$opcion" in
    1)
        date
        ;;
    2)
        ls -lh
        ;;
    3)
        echo "Usuario: $USER"
        echo "Home: $HOME"
        echo "Shell: $SHELL"
        ;;
    *)
        echo "Opción inválida"
        ;;
esac
