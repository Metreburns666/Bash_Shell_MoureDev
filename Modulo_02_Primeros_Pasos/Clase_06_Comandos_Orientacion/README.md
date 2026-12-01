# Clase 06 — Comandos de orientación

## Descripción

Introducción a los comandos de Bash que permiten identificar nuestra ubicación dentro del sistema de archivos y visualizar el contenido de los directorios.

## Comandos estudiados

| Comando | ¿Para qué sirve? |
|---|---|
| `pwd` | Imprime el directorio actual. |
| `ls` | Lista archivos y directorios no ocultos. |
| `ls -l` | Muestra información detallada. |
| `ls -a` | Incluye archivos y directorios ocultos. |
| `ls -lh` | Muestra información detallada con tamaños legibles. |

## Opciones del comando ls

| Opción | Significado |
|---|---|
| `-l` | Formato de listado largo. |
| `-a` | Incluye todos los elementos, incluso los ocultos. |
| `-h` | Muestra tamaños en unidades legibles para humanos. |

Las opciones pueden combinarse:

```bash
ls -lah
```

## Comandos complementarios

| Comando | ¿Para qué sirve? |
|---|---|
| `la` | Lista elementos ocultos y visibles, excepto `.` y `..`, mediante un alias de Ubuntu. |
| `la -l` | Muestra un listado detallado incluyendo elementos ocultos. |
| `la -lh` | Muestra un listado detallado con tamaños legibles incluyendo elementos ocultos. |
| `explorer.exe .` | Abre el directorio actual en el explorador de Windows desde WSL. |

## Sistema de archivos de Ubuntu y Windows

| Ruta | Descripción |
|---|---|
| `/` | Directorio raíz de Linux. |
| `/home/metre` | Directorio personal del usuario. |
| `~` | Representación del directorio personal. |
| `/mnt/c` | Acceso a la unidad C de Windows desde WSL. |
| `.` | Directorio actual. |
| `..` | Directorio padre. |

## Interpretación de listados detallados

El comando `ls -l` permite visualizar información relacionada con:

- Tipo de elemento.
- Permisos.
- Cantidad de enlaces físicos.
- Usuario propietario.
- Grupo propietario.
- Tamaño.
- Fecha de última modificación.
- Nombre del archivo o directorio.

## Archivo de práctica

El archivo `comandos_orientacion.sh` contiene los cinco comandos principales estudiados durante la clase.

Para ejecutarlo desde su directorio:

```bash
bash comandos_orientacion.sh
```

## Actividades complementarias

- Creación de la estructura local del curso dentro de Ubuntu.
- Integración de Visual Studio Code con WSL.
- Configuración de Git en Linux.
- Instalación y autenticación de GitHub CLI.
- Inicialización del repositorio local.
- Creación de documentación Markdown.

## Estado de la clase

**Estado:** Completada.

**Fecha de finalización:** 01/12/2026.