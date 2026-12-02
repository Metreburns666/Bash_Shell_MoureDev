# Clase 13 - Sistema de archivos Unix

## Descripción

Introducción a la estructura jerárquica del sistema de archivos Unix, organizada en un único árbol que comienza en el directorio raíz `/`.

## Directorios principales

| Directorio | Descripción |
| --- | --- |
| `/` | Raíz del sistema de archivos. |
| `/home` | Directorios personales de usuarios. |
| `/etc` | Archivos de configuración. |
| `/bin` | Programas y comandos básicos. |
| `/usr` | Programas y recursos del sistema. |
| `/var` | Datos variables, registros y logs. |
| `/tmp` | Archivos temporales. |

## Prácticas realizadas

Exploración de los directorios principales en Ubuntu mediante WSL.

```bash
cd /etc
ls

cd /bin
ls

cd /usr
ls

cd /var
ls

cd /tmp
ls

ls /
```

Finalmente, desde el directorio del proyecto:

```bash
cd /home/metre/Development/Bash_Shell_MoureDev/
ls /
```

Esto demuestra que podemos listar un directorio mediante su ruta absoluta sin necesidad de desplazarnos hasta él.

## Conceptos aprendidos

- Organización jerárquica de Unix.
- Directorio raíz `/`.
- Función de los directorios principales.
- Exploración mediante rutas absolutas y relativas.
- Diferencia entre navegar hacia un directorio y listar su contenido.

## Material oficial

- 12_SISTEMA_ARCHIVOS_UNIX.md
- Curso Bash/Shell desde Cero - MoureDev.

## Entorno

- Windows 11.
- Ubuntu mediante WSL 2.
- Bash y Warp.

## Estado

Clase finalizada el 02/12/2026.
