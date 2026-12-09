#!/bin/bash
cp file.txt ../Modulo_09_Logica
if [ $? -ne 0 ]; then
	echo "Error al copiar el archivo"
fi

cp file.txt ../Modulo_09_Logica || echo "Otra vez se produjo este error"
#cp script.sh ../Modulo_09_Logica && echo "No se ha producido un error"
