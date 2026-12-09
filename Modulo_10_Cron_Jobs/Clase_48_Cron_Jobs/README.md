# Clase 48 — Cron Jobs

## Información de la clase

- Curso: Bash/Shell, Terminal y Línea de Comandos desde Cero.
- Profesor: Brais Moure (MoureDev).
- Módulo: 10 — Cron Jobs.
- Fecha: 09/12/2026.
- Estado: Completada.
- Práctica personal: Exitosa.

## Descripción

Cron es un servicio del sistema que permite ejecutar comandos
y scripts automáticamente mediante tareas programadas.

Utiliza tablas denominadas crontab, que pueden configurarse
a nivel de usuario o de sistema.

## Objetivos

- Comprender el funcionamiento de Cron.
- Administrar tareas programadas mediante crontab.
- Interpretar la sintaxis temporal de las tareas.
- Utilizar comodines, rangos e intervalos.
- Automatizar la ejecución de scripts Bash.
- Verificar los resultados de las tareas programadas.

## Contenido oficial

### 1. Explorador de archivos

| Entorno | Comando |
|---|---|
| Linux | `xdg-open .` |
| macOS | `open .` |
| Windows | `explorer .` |

### 2. Administración de crontab

| Comando | Descripción |
|---|---|
| `crontab -e` | Edita las tareas programadas del usuario. |
| `crontab -l` | Lista las tareas programadas. |
| `crontab -r` | Elimina toda la tabla del usuario. |

La configuración global del sistema puede encontrarse en `/etc/crontab`.

### 3. Sintaxis de crontab

```text
* * * * * comando_a_ejecutar
```

| Posición | Campo | Valores |
|---|---|---|
| 1 | Minuto | 0-59 |
| 2 | Hora | 0-23 |
| 3 | Día del mes | 1-31 |
| 4 | Mes | 1-12 |
| 5 | Día de la semana | 0-6 (0 = domingo) |

### 4. Ejemplos de programación

| Expresión | Frecuencia |
|---|---|
| `30 2 * * *` | Todos los días a las 02:30. |
| `*/5 * * * *` | Cada cinco minutos. |
| `0 9 * * 1` | Todos los lunes a las 09:00. |
| `0 0 1 * *` | El primer día de cada mes a medianoche. |

### 5. Comodines

| Operador | Función | Ejemplo |
|---|---|---|
| `*` | Cualquier valor. | `* * * * *` |
| `,` | Lista de valores. | `0 8,12 * * *` |
| `-` | Rango de valores. | `0 9-17 * * 1-5` |
| `/` | Intervalo o frecuencia. | `*/10 * * * *` |

### 6. Recomendaciones del material oficial

- Ejecutar manualmente los comandos antes de programarlos.
- Comprobar los permisos necesarios.
- Utilizar rutas absolutas para ejecutar scripts.

## Práctica personal

Se reutilizó el script desarrollado durante la Clase 39:

[script.sh](../../Scripts/script.sh)

No fue necesario desarrollar ni modificar scripts personales.

### 1. Apertura del explorador desde WSL

El comando adaptado al entorno Windows 11, Ubuntu y WSL fue:

```bash
explorer.exe .
```

### 2. Verificación del servicio Cron

```bash
service cron status
```

Resultado real:

```text
Active: active (running)
Main PID: 108 (cron)
```

El servicio se encontraba activo y habilitado.

### 3. Configuración de la tarea programada

```bash
crontab -e
```

Durante la configuración inicial se produjo un error de
sintaxis en el campo correspondiente al día de la semana.

Posteriormente se utilizaron rutas de acceso a WSL desde
Windows, que no eran válidas para la ejecución dentro de Ubuntu.

La configuración fue corregida utilizando rutas absolutas de Linux:

```cron
* * * * * /home/metre/Development/Bash_Shell_MoureDev/Scripts/script.sh >> /home/metre/Development/Bash_Shell_MoureDev/Scripts/cron.log
```

La tarea ejecuta el script cada minuto y añade su salida
estándar al archivo cron.log mediante el operador >>.

### 4. Validación de la configuración

```bash
crontab -l
sudo journalctl -u cron -n 20 --no-pager
```

Los registros confirmaron la recarga automática del crontab
y la invocación del script con las rutas corregidas.

No fue necesario reiniciar el servicio Cron.

### 5. Resultados obtenidos

Se verificó el contenido del archivo generado automáticamente:

```bash
cat /home/metre/Development/Bash_Shell_MoureDev/Scripts/cron.log
```

Resultado real:

```text
Hola, este es mi primer Script en Bash
Wed Dec  9 19:48:01 UTC 2026
Tu directorio actual es: /home/metre
Hola Metre
La suma entre a y b es 8
La suma2 es igual a: 8
Hola, este es mi primer Script en Bash
Wed Dec  9 19:49:01 UTC 2026
Tu directorio actual es: /home/metre
Hola Metre
La suma entre a y b es 8
La suma2 es igual a: 8
Hola, este es mi primer Script en Bash
Wed Dec  9 19:50:01 UTC 2026
Tu directorio actual es: /home/metre
Hola Metre
La suma entre a y b es 8
La suma2 es igual a: 8
```

| Ejecución | Hora UTC | Resultado |
|---|---|---|
| 1 | 19:48:01 | Correcto |
| 2 | 19:49:01 | Correcto |
| 3 | 19:50:01 | Correcto |

Se comprobaron tres ejecuciones consecutivas separadas
por intervalos de 60 segundos.

### 6. Entorno de ejecución

| Característica | Manual | Cron |
|---|---|---|
| Usuario | metre | metre |
| Directorio de trabajo | Directorio Scripts | /home/metre |
| Destino de salida | Terminal | cron.log |
| Resultados aritméticos | Correctos | Correctos |

La ejecución manual devolvió un código de salida igual a 0.

Cron utiliza un entorno independiente de la terminal interactiva.
Por este motivo, las rutas absolutas son especialmente importantes.

### 7. Desactivación de la tarea

La tarea fue desactivada mediante un comentario:

```cron
#* * * * * /home/metre/Development/Bash_Shell_MoureDev/Scripts/script.sh >> /home/metre/Development/Bash_Shell_MoureDev/Scripts/cron.log
```

La configuración quedó conservada para futuras prácticas.
El servicio Cron permaneció activo.

El archivo cron.log fue eliminado después de verificar los resultados.
No se incorporó al repositorio.

## Validaciones realizadas

```bash
bash -n Scripts/script.sh
stat -c '%a %n' Scripts/script.sh
```

Resultado real:

```text
Sintaxis correcta
755 Scripts/script.sh
```

- Servicio Cron activo y habilitado.
- Crontab instalado correctamente.
- Ejecución manual exitosa.
- Tres ejecuciones automáticas verificadas.
- Frecuencia de un minuto comprobada.
- Tarea programada desactivada.
- Archivo temporal de registro eliminado.

## Contenido complementario

- Interoperabilidad entre Windows y WSL mediante archivos .exe.
- Consulta del servicio Cron mediante service.
- Inspección de registros mediante journalctl.
- Diferencias entre rutas de Windows y Linux.
- Diferencias entre ejecución interactiva y automática.
- Desactivación de tareas mediante comentarios.
- En WSL, Cron necesita que la distribución esté en ejecución.

## Aplicaciones futuras

- Automatización de copias de seguridad.
- Ejecución periódica de scripts Python.
- Generación automática de informes.
- Mantenimiento de servidores.
- Automatización de procesos Backend, Cloud y DevOps.

Estas aplicaciones representan posibilidades futuras y no
implementaciones realizadas durante esta clase.

## Conocimientos adquiridos

- Funcionamiento del servicio Cron.
- Administración de tareas programadas.
- Interpretación de expresiones temporales.
- Utilización de comodines e intervalos.
- Automatización de scripts mediante rutas absolutas.
- Acumulación de resultados mediante redirecciones.
- Verificación y desactivación de tareas programadas.

## Recursos oficiales

- Curso Bash/Shell desde Cero de MoureDev.
- Archivo teórico: 47_CRON_JOBS.md.
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell).

## Conclusión

La clase permitió incorporar la automatización temporal
de tareas mediante Cron, integrando conocimientos previos
de scripting, permisos, rutas absolutas y redirecciones.

La práctica fue completada satisfactoriamente mediante
ejecuciones automáticas verificadas en Ubuntu WSL.

No se realizó una evaluación práctica numérica ni un test
oficial adicional durante esta clase.
