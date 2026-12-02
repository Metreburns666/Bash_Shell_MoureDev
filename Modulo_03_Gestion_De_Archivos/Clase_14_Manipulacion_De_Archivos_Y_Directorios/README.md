# Clase 14 - Manipulación de archivos y directorios

## Descripción

Manipulación de archivos y directorios mediante
comandos fundamentales de Bash.

## Comandos aprendidos

| Comando | Descripción |
| --- | --- |
| `touch` | Crea archivos vacíos. |
| `mkdir` | Crea directorios. |
| `rmdir` | Elimina directorios vacíos. |
| `cp` | Copia archivos. |
| `cp -r` | Copia directorios recursivamente. |
| `cp -a` | Copia preservando atributos. |
| `mv` | Mueve o renombra archivos y directorios. |
| `rm` | Elimina archivos. |
| `rm -r` | Elimina directorios recursivamente. |
| `rm -ri` | Eliminación recursiva interactiva. |
| `rm -rf` | Eliminación recursiva forzada. |

## Ejemplos

```bash
mkdir carpeta
touch archivo.txt
cp archivo.txt copia.txt
cp -r carpeta carpeta_copia
cp -a carpeta carpeta_backup
mv archivo.txt carpeta/
mv copia.txt nuevo_nombre.txt
rm nuevo_nombre.txt
rmdir carpeta_copia
```

## Aprendizaje complementario

Opciones adicionales del comando cp:

| Opción | Descripción |
| --- | --- |
| `-i` | Solicita confirmación antes de sobrescribir. |
| `-v` | Muestra las operaciones realizadas. |
| `-n` | Evita sobrescribir archivos existentes. |
| `-p` | Preserva permisos, propietario y fechas cuando es posible. |
| `-u` | Copia archivos nuevos o más recientes. |
| `-f` | Fuerza la copia cuando corresponde. |

También estudiamos la combinación de opciones,
como cp -rv, cp -ri y cp -av.

## Precauciones

Los archivos eliminados con rm no se envían
a la papelera.

Utilizar rm -rf con extrema precaución.

## Material oficial

- 13_MANIPULACION_ARCHIVOS_DIRECTORIOS.md
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

Clase finalizada el 02/12/2026.
