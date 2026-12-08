# Clase 34 - Procesos

## Descripción

Un proceso es una instancia en ejecución de un programa
dentro del sistema operativo.

Los procesos constituyen una unidad fundamental de ejecución
en sistemas Unix y Linux.

Cada proceso activo cuenta con un identificador denominado
PID (Process ID), que permite identificarlo y gestionarlo.

La monitorización de procesos permite conocer el estado
del sistema y analizar el consumo de recursos.

## Entorno de trabajo

- Windows 11.
- WSL con Ubuntu.
- Bash.
- Warp.
- htop 3.4.1.

## Monitorización de procesos

| Comando | Descripción |
|---|---|
| `ps` | Muestra los procesos asociados a la terminal actual. |
| `ps aux` | Muestra información detallada de los procesos del sistema. |
| `top` | Monitoriza procesos en tiempo real. |
| `htop` | Monitoriza procesos mediante una interfaz interactiva mejorada. |

### Comando ps

```bash
ps
```

Permite consultar los procesos asociados a la terminal actual.

| Columna | Descripción |
|---|---|
| PID | Identificador del proceso. |
| TTY | Terminal asociada. |
| TIME | Tiempo de CPU acumulado. |
| CMD | Comando asociado al proceso. |

### Comando ps aux

```bash
ps aux
```

Permite consultar información detallada de los procesos
del sistema.

| Opción | Descripción |
|---|---|
| `a` | Incluye procesos de otros usuarios asociados a terminales. |
| `u` | Utiliza un formato orientado al usuario. |
| `x` | Incluye procesos sin terminal asociada. |

Entre los datos disponibles se encuentran:

- Usuario propietario.
- Identificador del proceso (PID).
- Porcentaje de utilización de CPU.
- Porcentaje de utilización de memoria.
- Estado del proceso.
- Comando asociado.

### Comando top

```bash
top
```

Monitor interactivo que permite consultar en tiempo real:

- Procesos activos.
- Utilización de CPU.
- Consumo de memoria RAM.
- Memoria Swap.
- Carga del sistema.

Para salir se puede utilizar `q` o `Ctrl+C`.

### Comando htop

```bash
htop
```

Alternativa interactiva a top que proporciona una interfaz
más visual para monitorizar los procesos y recursos.

Permite visualizar el consumo de CPU, memoria y Swap,
además de navegar por los procesos del sistema.

Para salir se puede utilizar `q`, `F10` o `Ctrl+C`.

## Instalación de htop

Durante la clase se detectó que htop no estaba instalado.

Ubuntu ofreció dos alternativas de instalación:

- Snap: versión 3.5.3.
- APT: versión 3.4.1-5build2.

Se eligió APT por su integración con Ubuntu y por no
requerir la infraestructura adicional de Snap.

Procedimiento de instalación recomendado:

```bash
sudo apt update
sudo apt install htop
```

Verificación realizada:

```bash
htop --version
```

Resultado real obtenido:

```text
htop 3.4.1
```

## Monitorización de memoria

### Comando free

```bash
free -h
```

Muestra información sobre la memoria RAM y Swap.

| Columna | Descripción |
|---|---|
| total | Memoria total. |
| used | Memoria utilizada. |
| free | Memoria completamente libre. |
| shared | Memoria compartida. |
| buff/cache | Memoria utilizada para buffers y caché. |
| available | Memoria estimada disponible para nuevas aplicaciones. |

En WSL, la información corresponde a la memoria visible
desde el entorno Linux.

## Monitorización del almacenamiento

### Comando df

```bash
df -h
```

Muestra el espacio utilizado y disponible en los sistemas
de archivos montados.

| Columna | Descripción |
|---|---|
| Filesystem | Sistema de archivos. |
| Size | Capacidad total. |
| Used | Espacio utilizado. |
| Avail | Espacio disponible. |
| Use% | Porcentaje de ocupación. |
| Mounted on | Punto de montaje. |

### Comando du

```bash
du
```

Muestra el espacio ocupado en disco por el directorio
actual y sus subdirectorios.

```bash
du -sh
```

Muestra el espacio total ocupado por el directorio actual
en un formato legible.

```bash
du -sh *
```

Muestra el espacio ocupado por cada archivo o directorio
visible de la ubicación actual.

| Opción | Descripción |
|---|---|
| `-s` | Muestra un total resumido por elemento. |
| `-h` | Muestra los tamaños en formato legible. |
| `*` | Selecciona los elementos visibles mediante un wildcard. |

## Diferencia entre df y du

- `df` informa sobre la utilización de los sistemas de archivos.
- `du` informa sobre el espacio ocupado por archivos y directorios.

## Formato human-readable

La opción `-h` permite mostrar tamaños en unidades
más fáciles de interpretar.

Ejemplos:

- KiB.
- MiB.
- GiB.
- TiB.

Esta opción se utiliza en comandos como free, df y du.

## Aplicaciones profesionales

- Monitorización de servidores Linux.
- Diagnóstico de problemas de rendimiento.
- Identificación de procesos con elevado consumo de CPU.
- Análisis del consumo de memoria RAM.
- Verificación del almacenamiento disponible.
- Administración de servidores Backend, Cloud y DevOps.

## Contenido complementario

No todos los comandos ejecutados desde Bash generan
un proceso independiente.

Los comandos internos de la shell, como cd, pueden
ejecutarse dentro del propio proceso de Bash.

## Práctica realizada

Durante la clase se estudiaron y practicaron comandos
de monitorización de procesos, memoria y almacenamiento.

Se confirmó la finalización de la práctica oficial.

La instalación de htop quedó verificada mediante
la consulta de su versión.

No se registraron valores específicos de consumo de CPU,
memoria o almacenamiento.

## Estado

- Clase completada.
- Práctica oficial finalizada.
- Instalación de htop verificada.
- Fecha de finalización: 08/12/2026.
