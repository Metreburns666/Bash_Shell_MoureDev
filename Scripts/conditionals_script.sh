#!/bin/bash
read -p "Chavalito cuantos años tienes?" num
if [ "$num" -ge 10 ]; then
	echo "Numero mayor o igual a 10"
elif [ "$num" -eq 0 ]; then
	echo "Numero igual a 0"
else
	echo "Condicion por defecto"
fi
read -p "Elige una opcion (1/2/3): " option
case $option in
	1) echo "Elegiste 1" ;;
	2) echo "Elegiste 2" ;;
	3) echo "Elegiste 3" ;;
	*) echo "Opcion no valida" ;;
esac
read -p "Ey cabeza de chorlito como te llamas?" name
if [ -n "$name" ]; then
	echo "El nombre existe"
fi
if [ "$num" -ge 18 ] && [ -n "$name" ]; then
	echo "Ey $name eres mayor de edad tienes $num años"
fi
if [ -e "./script.sh" ]; then
	echo "El archivo scripts si existe"
fi
