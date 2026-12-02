# Ejercicios - Primeros pasos

## Ejercicio 1 - Directorio actual

```bash
pwd
```

Resultado: /home/metre/Development/Bash_Shell_MoureDev

## Ejercicio 2 - Navegación

Se utilizó Development como alternativa a Documents.

```bash
cd ~
pwd
cd /
pwd
ls
cd home
ls
cd metre/Development/Bash_Shell_MoureDev/
ls
```

## Ejercicio 3 - Ruta absoluta

```bash
cd /home/metre/Development/
pwd
```

## Ejercicio 4 - Directorio padre

```bash
cd ..
pwd
```

## Ejercicio 5 - Listado de archivos

```bash
ls
ls -l
ls -h
la
la -h
la -l
ls -a -h
ls -a -l
```

La opción -h resulta útil al mostrar tamaños,
por ejemplo mediante ls -lh.

## Ejercicio 6 - Manual de comandos

```bash
man ls
```

El comando man cd no encontró una página individual
de manual porque cd es un comando interno de Bash
y dicha página no está instalada en este entorno.

## Ejercicio 7 - Ayuda de comandos

```bash
help cd
```

## Ejercicio 8 - Información del sistema

```bash
whoami
hostname
cal
date
```

Usuario: metre.
Equipo: Metre.
Zona horaria del entorno: UTC.

## Ejercicio 9 - Regreso al directorio inicial

Ruta relativa:

```bash
cd ~
cd Development/Bash_Shell_MoureDev/
pwd
```

Ruta absoluta:

```bash
cd /home/metre/Development/Bash_Shell_MoureDev
pwd
```

Navegación por etapas:

```bash
cd ~
cd Development/
cd Bash_Shell_MoureDev/
pwd
```

## Ejercicio 10 - Limpiar la pantalla

```bash
clear
```

## Evaluación

10 ejercicios resueltos correctamente.
Calificación práctica: 10/10.
