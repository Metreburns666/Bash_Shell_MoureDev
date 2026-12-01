#!/bin/bash

# Curso Bash/Shell desde Cero - MoureDev
# Modulo 2 - Primeros pasos
# Clase 7 - Comandos de navegacion
# Fecha: 01/12/2026

# Mostrar el directorio actual
echo "Directorio inicial:"
pwd

# Ir al directorio personal
echo "Directorio personal:"
cd ~
pwd

# Navegar hacia el proyecto
echo "Directorio del proyecto:"
cd Development/Bash_Shell_MoureDev/
pwd

# Ingresar al modulo 2
echo "Directorio del modulo 2:"
cd Modulo_02_Primeros_Pasos/
pwd

# Ingresar a la carpeta de la clase 7
echo "Directorio de la clase 7:"
cd Clase_07_Comandos_Navegacion/
pwd

# Permanecer en el directorio actual
echo "Directorio actual:"
cd .
pwd

# Subir un nivel
echo "Directorio superior:"
cd ..
pwd

# Subir dos niveles
echo "Dos niveles superiores:"
cd ../..
pwd

# Regresar directamente al proyecto
echo "Regreso al proyecto:"
cd ~/Development/Bash_Shell_MoureDev/
pwd

# Regresar al directorio personal
echo "Regreso al home:"
cd ~
pwd
