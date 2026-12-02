# Ejercicios - Gestión de archivos

Resoluciones personales de los diez ejercicios oficiales.

## Ejercicio 01 - Crear un directorio

```bash
mkdir Prueba
ls
```

Resultado: directorio creado correctamente.

Calificación: 10/10.

## Ejercicio 02 - Eliminar un directorio

```bash
rm -r Prueba/
ls
```

Resultado: directorio eliminado correctamente.

Mejora: utilizar rmdir cuando el directorio está vacío.

Calificación: 10/10.

## Ejercicio 03 - Copiar un archivo

Con el directorio Prueba previamente creado:

```bash
cp -r README.md LEEME.md
ls
cp -r README.md /home/metre/Development/Bash_Shell_MoureDev/Prueba/LEEME.md
cd Prueba/
ls
```

Resultado: ambas copias creadas correctamente.

Mejora: la opción -r no es necesaria para archivos individuales.

Calificación: 10/10.

## Ejercicio 04 - Mover un archivo

Desde la raíz del repositorio:

```bash
ls
mv LEEME.md ./Modulo_01_Configuracion/
ls
cd Modulo_01_Configuracion/
ls
```

Resultado: archivo movido correctamente.

Calificación: 10/10.

## Ejercicio 05 - Renombrar un archivo

```bash
ls
mv LEEME.md .//HOLAGEPETO.md
ls
```

Resultado: archivo renombrado correctamente.

Mejora: utilizar una ruta más sencilla, sin barras redundantes.

Calificación: 10/10.

## Ejercicio 06 - Listar archivos mediante comodines

```bash
ls
ls *.md
```

Resultado:

```text
HOLAGEPETO.md  README.md
```

Calificación: 10/10.

## Ejercicio 07 - Eliminación recursiva

Desde la raíz del repositorio:

```bash
mkdir Prueba
ls
cp -r README.md /home/metre/Development/Bash_Shell_MoureDev/Prueba/LEEME.md
cd Prueba
ls
cd ..
rm -ri Prueba/
ls
```

Resultado: directorio y contenido eliminados mediante
confirmación interactiva.

Calificación: 10/10.

## Ejercicio 08 - Eliminar archivos de un mismo tipo

Con tres archivos de prueba previamente creados:

```bash
ls
rm *.txt
ls
```

Archivos eliminados:

- LEEME.txt
- LEEME2.txt
- LEEME3.txt

Mejora: verificar previamente el patrón y utilizar
confirmación interactiva con rm -i.

Calificación: 10/10.

## Ejercicio 09 - Visualización jerárquica

```bash
cd ~
pwd
tree
```

Resultado:

- Directorio de origen: /home/metre.
- 22 directorios.
- 23 archivos.

Calificación: 10/10.

## Ejercicio 10 - Buscar un archivo

```bash
pwd
find . -name "hola_mundo.sh"
```

Resultado:

```text
./Development/Bash_Shell_MoureDev/Modulo_02_Primeros_Pasos/Clase_05_Hola_Mundo/hola_mundo.sh
```

Calificación: 10/10.

## Evaluación final

- Ejercicios aprobados: 10/10.
- Puntuación acumulada: 100/100.
- Promedio: 10/10.
- Resolución autónoma: 10 ejercicios.
- Test oficial del módulo: 100%.

La calificación se basa en los enunciados oficiales.

## Observaciones

Los comandos documentados corresponden a las resoluciones
realizadas durante la clase.

Para futuras prácticas se recomienda utilizar un directorio
independiente del repositorio, especialmente al ejecutar
comandos destructivos.

Fecha de finalización: 02/12/2026.
