# Módulo 7 - Procesos y Alias

## Descripción

Este módulo aborda la monitorización de procesos,
la gestión de trabajos, el historial de comandos
y la utilización de alias en Bash.

## Objetivos

- Comprender el concepto de proceso.
- Monitorizar los recursos del sistema.
- Gestionar trabajos desde la terminal.
- Consultar y utilizar el historial de comandos.
- Crear y utilizar alias.

## Contenido

- [x] [Clase 34 - Procesos](Clase_34_Procesos/)
- [x] [Clase 35 - Trabajos (Jobs)](Clase_35_Trabajos/)
- [x] [Clase 36 - Historial](Clase_36_Historial/)
- [x] [Clase 37 - Alias](Clase_37_Alias/)
- [x] [Clase 38 - Ejercicios: Procesos y Alias](Clase_38_Ejercicios_Procesos_Y_Alias/)
- [x] Test oficial de conocimientos (10/10 - 100%).

## Comandos estudiados

| Comando | Descripción |
|---|---|
| `ps` | Procesos asociados a la terminal actual. |
| `ps aux` | Procesos del sistema. |
| `top` | Monitorización en tiempo real. |
| `htop` | Monitorización interactiva avanzada. |
| `free -h` | Información sobre memoria RAM y Swap. |
| `df -h` | Utilización de los sistemas de archivos. |
| `du` | Espacio ocupado en disco. |
| `du -sh` | Tamaño total del directorio actual. |
| `du -sh *` | Tamaño de cada elemento visible. |
| `jobs` | Listar trabajos de la sesión actual. |
| `Ctrl + Z` | Suspender un trabajo. |
| `bg %1` | Reanudar un trabajo en segundo plano. |
| `fg %1` | Llevar un trabajo al primer plano. |
| `sleep` | Esperar durante un tiempo determinado. |
| `pgrep -fl sleep` | Buscar procesos por su línea de comandos y mostrar PID y nombre. |
| `kill PID` | Solicitar la terminación de un proceso. |
| `kill -9 PID` | Forzar la terminación de un proceso. |
| `history` | Mostrar el historial de comandos. |
| `!!` | Repetir el último comando. |
| `!10` | Ejecutar una entrada del historial por número. |
| `!ls` | Ejecutar el último comando que comenzó con ls. |
| `history 10` | Mostrar las últimas diez entradas. |
| `Ctrl + R` | Buscar comandos en el historial. |
| `!!:p` | Previsualizar el último comando. |
| `!10:p` | Previsualizar una entrada por número. |
| `!ls:p` | Previsualizar una entrada por prefijo. |
| `alias` | Listar los alias existentes. |
| `alias ll='ls -l'` | Crear un alias. |
| `alias ll` | Consultar un alias específico. |
| `unalias ll` | Eliminar un alias. |
| `nano ~/.bashrc` | Editar la configuración de Bash. |
| `source ~/.bashrc` | Recargar la configuración. |
| `command ls` | Ejecutar ls sin expandir su alias. |

## Herramientas incorporadas

- htop 3.4.1.

## Progreso

- Fecha de inicio: 08/12/2026.
- Última actualización: 08/12/2026.
- Clases completadas: 5/5.
- Progreso académico: 100%.
- Ejercicios oficiales resueltos: 10/10.
- Correctos sin ayuda: 9/10.
- Correcciones de sintaxis: 1.
- Test oficial: Aprobado (10/10 - 100%).
- Fecha de finalización: 08/12/2026.
- Estado: Finalizado.
