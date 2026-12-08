# Clase 38 - Ejercicios: Procesos y Alias

## Descripción

Resolución de los ejercicios oficiales correspondientes
al Módulo 7 del curso de Bash/Shell de MoureDev.

Los ejercicios permiten consolidar los conocimientos
sobre procesos, trabajos, recursos del sistema,
historial de comandos y alias.

## Objetivos

- Consultar los procesos del sistema.
- Monitorizar los recursos disponibles.
- Gestionar trabajos en primer y segundo plano.
- Identificar y finalizar procesos mediante su PID.
- Consultar y reutilizar comandos del historial.
- Crear, utilizar y eliminar alias.

## Ejercicio 1 - Procesos del sistema

Muestra todos los procesos del sistema.

### Resolución

    ps aux

Opciones:

- a: procesos de todos los usuarios.
- u: formato orientado al usuario.
- x: incluye procesos sin terminal de control.

Resultado: correcto.

## Ejercicio 2 - Monitor interactivo

Muestra el monitor interactivo de procesos.

### Resolución

    htop

Permite monitorizar procesos, CPU, memoria RAM
y otros recursos del sistema.

También es válido utilizar top.

Resultado: correcto.

## Ejercicio 3 - Memoria del sistema

Utiliza el comando free de manera correcta.

### Resolución

    free -h

Muestra información sobre memoria RAM y Swap
en un formato legible para humanos.

Resultado: correcto.

## Ejercicio 4 - Gestión de trabajos

Lanza sleep 100 en la terminal, suspéndelo,
mándalo al segundo plano y tráelo al primer plano.

### Resolución

    sleep 100

Suspender mediante Ctrl + Z.

    bg %1
    fg %1

- Ctrl + Z: suspende el trabajo.
- bg %1: reanuda el trabajo en segundo plano.
- fg %1: devuelve el trabajo al primer plano.

El número 1 debe corresponder al trabajo asignado
por Bash.

Resultado: correcto.

## Ejercicio 5 - Terminación de procesos

Lanza un proceso como sleep y termínalo usando su PID.

### Resolución

Durante la práctica se identificó el proceso mediante:

    pgrep -fl sleep

Resultado compartido:

    31742 sleep

Opciones utilizadas:

- -f: busca en la línea de comandos completa.
- -l: muestra el PID y el nombre del proceso.

Se solicitó la terminación mediante:

    kill 31742

Según lo observado durante la práctica, el proceso
no finalizó inicialmente, por lo que se utilizó:

    kill -9 31742

Finalmente, se consultaron los trabajos de la sesión:

    jobs

El resultado informado fue que no quedaban trabajos
activos en la terminal.

### Señales utilizadas

| Señal | Número | Descripción |
|---|---|---|
| SIGTERM | 15 | Solicita la terminación del proceso. |
| SIGKILL | 9 | Fuerza la terminación del proceso. |

Antes de utilizar SIGKILL, es recomendable verificar
que el proceso continúa existiendo y que el PID
corresponde al proceso que se desea finalizar.

    ps -p 31742

El PID registrado corresponde exclusivamente a la
práctica realizada y no debe reutilizarse sin verificarlo.

El comando jobs solo consulta los trabajos asociados
a la sesión actual de Bash.

Resultado: correcto.

## Ejercicio 6 - Espacio en disco

Consulta el espacio en disco.

### Resolución

    df -h

Muestra el espacio total, utilizado y disponible
de los sistemas de archivos montados.

Resultado: correcto.

## Ejercicio 7 - Historial

Consulta el historial.

### Resolución

    history

Muestra las entradas del historial de Bash
junto con su numeración.

Resultado: correcto.

## Ejercicio 8 - Repetición de comandos

Repite el último comando.

### Resolución

    !!

Ejecuta nuevamente el último comando del historial.

Es importante comprobar el comando anterior antes
de repetir operaciones potencialmente destructivas.

Resultado: correcto.

## Ejercicio 9 - Creación y utilización de alias

Crea y prueba un alias.

### Respuesta inicial

    alias ssh_disco = 'df -h'

### Corrección de sintaxis

    alias ssh_disco='df -h'

No deben existir espacios alrededor del signo igual.

### Utilización

    ssh_disco

El alias ejecuta el comando df -h.

Resultado: resuelto con una corrección de sintaxis.

## Ejercicio 10 - Eliminación de alias

Elimina el alias que acabas de crear.

### Resolución

    unalias ssh_disco

Elimina el alias de la sesión actual de Bash.

Resultado: correcto.

## Resultados de los ejercicios

| Ejercicio | Tema | Resultado |
|---|---|---|
| 1 | Procesos | Correcto |
| 2 | Monitor interactivo | Correcto |
| 3 | Memoria RAM | Correcto |
| 4 | Gestión de trabajos | Correcto |
| 5 | Terminación mediante PID | Correcto |
| 6 | Espacio en disco | Correcto |
| 7 | Historial | Correcto |
| 8 | Repetición de comandos | Correcto |
| 9 | Creación de alias | Correcto tras corrección |
| 10 | Eliminación de alias | Correcto |

- Ejercicios oficiales resueltos: 10/10.
- Correctos sin ayuda: 9/10.
- Resueltos con corrección de sintaxis: 1/10.

La revisión se realizó sobre las respuestas proporcionadas
y los resultados de terminal compartidos.

No se verificó independientemente la ejecución de todos
los comandos ni se realizaron evaluaciones adicionales.

## Test oficial de conocimientos

Evaluación realizada en MoureDev Campus.

| Indicador | Resultado |
|---|---|
| Fecha | 08/12/2026 |
| Preguntas | 10 |
| Respuestas correctas | 10 |
| Respuestas incorrectas | 0 |
| Puntuación | 100% |
| Mínimo requerido | 80% |
| Estado | Aprobado |

### Temas evaluados

- Procesos del sistema.
- Identificadores de procesos (PID).
- Suspensión de procesos.
- Trabajos en segundo plano.
- Terminación forzada de procesos.
- Repetición de comandos.
- Historial de Bash.
- Concepto y funcionamiento de los alias.
- Espacio ocupado por archivos y directorios.

La calificación fue confirmada mediante las capturas
del resultado oficial de MoureDev Campus.

## Material oficial

- 37_EJERCICIOS_PROCESOS_ALIAS.md
- 37_CORRECCION_EJERCICIOS_PROCESOS_ALIAS.md

## Estado

- Fecha de finalización: 08/12/2026.
- Clase: completada.
- Ejercicios oficiales: resueltos.
- Test oficial: aprobado (100%).
- Módulo 7: finalizado.
