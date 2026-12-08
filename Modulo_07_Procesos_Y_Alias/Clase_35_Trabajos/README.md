# Clase 35 - Trabajos (Jobs)

## Descripción

Los trabajos (jobs) permiten gestionar la ejecución
de procesos desde la Shell.

Bash permite suspender, reanudar y controlar trabajos
en primer y segundo plano.

## Diferencia entre proceso y trabajo

- Un proceso es gestionado por el sistema operativo.
- Un trabajo es gestionado por la Shell.
- Un proceso se identifica mediante un PID.
- Un trabajo se identifica mediante un número de Job.
- Un trabajo puede contener uno o varios procesos.

## Estados de un trabajo

| Estado | Descripción |
|---|---|
| Foreground | Ejecución en primer plano. |
| Background | Ejecución en segundo plano. |
| Stopped | Trabajo suspendido temporalmente. |

### Foreground

El trabajo se ejecuta en primer plano y la Shell
espera a que finalice.

### Background

El trabajo se ejecuta en segundo plano, permitiendo
continuar utilizando la terminal.

### Stopped

El trabajo está suspendido y puede reanudarse
posteriormente.

## Comandos oficiales

| Comando | Descripción |
|---|---|
| `jobs` | Lista los trabajos de la sesión actual. |
| `Ctrl + Z` | Suspende el trabajo en primer plano. |
| `bg %1` | Reanuda el trabajo 1 en segundo plano. |
| `fg %1` | Lleva el trabajo 1 al primer plano. |
| `sleep 300` | Espera durante 300 segundos. |
| `kill PID` | Solicita la terminación de un proceso. |
| `kill -9 PID` | Fuerza la terminación de un proceso. |

## Gestión de trabajos

### Simular un trabajo

    sleep 300

El comando sleep permite simular una tarea
de larga duración.

### Suspender un trabajo

Presionar Ctrl + Z para suspender el trabajo
en primer plano y recuperar el control de la Shell.

### Listar trabajos

    jobs

Ejemplo ilustrativo de salida:

    [1]+  Stopped    sleep 300

- [1]: número del trabajo.
- +: trabajo actual.
- Stopped: estado del trabajo.
- sleep 300: comando asociado.

### Reanudar en segundo plano

    bg %1

El trabajo continúa ejecutándose mientras
la terminal permanece disponible.

### Regresar al primer plano

    fg %1

El trabajo vuelve al primer plano.

Los números de trabajo deben verificarse
previamente mediante jobs.

## Terminación de procesos

### Terminación normal

    kill PID

Envía la señal SIGTERM (15), solicitando
la terminación del proceso.

Permite que el proceso realice tareas de limpieza
antes de finalizar, si está preparado para ello.

### Terminación forzada

    kill -9 PID

Envía la señal SIGKILL (9), que no puede
ser capturada, bloqueada ni ignorada.

Debe utilizarse como último recurso.

| Señal | Número | Descripción |
|---|---|---|
| SIGTERM | 15 | Solicitud de terminación. |
| SIGKILL | 9 | Terminación forzada. |

PID representa el identificador real del proceso
y debe verificarse antes de ejecutar kill.

## Contenido complementario

### Ejecutar directamente en segundo plano

    sleep 300 &

El operador & permite iniciar un trabajo
directamente en segundo plano.

### Consultar trabajos y PID

    jobs -l

Muestra información de los trabajos incluyendo
sus identificadores de proceso.

### Terminar un trabajo mediante su número

    kill %1

Solicita la terminación del trabajo identificado
con el número 1.

### Diferencia entre Ctrl + C y Ctrl + Z

| Atajo | Señal habitual | Acción |
|---|---|---|
| Ctrl + C | SIGINT | Interrumpir un trabajo. |
| Ctrl + Z | SIGTSTP | Suspender un trabajo. |

### Terminar un trabajo suspendido

Llevar el trabajo al primer plano mediante fg
y posteriormente presionar Ctrl + C.

### Verificar trabajos pendientes

    jobs -l

Si no aparece ningún resultado, no quedan
trabajos registrados en la sesión consultada.

## Buenas prácticas

- Verificar el PID antes de terminar un proceso.
- Diferenciar el PID del número de Job.
- Utilizar SIGTERM antes de recurrir a SIGKILL.
- Evitar terminar procesos desconocidos.
- Comprobar los trabajos pendientes al finalizar.
- No confundir suspensión con terminación.

## Recursos oficiales

- [Curso oficial de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)

## Estado de la clase

- Fecha de finalización: 08/12/2026.
- Contenido oficial: Completado.
- Comprensión de los conceptos: Confirmada.
- Trabajos pendientes en la sesión consultada: Ninguno.
- Estado: Finalizada.
