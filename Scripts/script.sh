#!/bin/bash
#  Este es mi primer Script

echo "Hola, este es mi primer Script en Bash"
date
echo "Tu directorio actual es: $(pwd)"
name="Metre"
echo "Hola $name"
a=5
b=3
let sum=a+b
echo "La suma entre a y b es $sum"
sum2=$((a+b))
echo "La suma2 es igual a: $sum2 "
