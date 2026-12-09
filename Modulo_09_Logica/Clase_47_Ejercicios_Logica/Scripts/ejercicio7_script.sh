#!/bin/bash
# Ejercicio 7 — Función saludar

saludar() {
    local nombre="$1"
    echo "Hola $nombre, bienvenido al script."
}

read -p "Introduce tu nombre: " nombre

saludar "$nombre"
