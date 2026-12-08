# Clase 41 — Argumentos y parámetros

## Información de la clase

| Campo | Detalle |
|---|---|
| Curso | Bash/Shell desde Cero — MoureDev |
| Módulo | 8 — Scripting |
| Clase | 41 |
| Fecha | 08/12/2026 |
| Estado | Completada |
| Instructor | Brais Moure |

## Descripción

Los argumentos y parámetros en Bash permiten proporcionar información
desde la línea de comandos a un script para que pueda procesarla
de manera dinámica.

Su utilización permite desarrollar scripts flexibles y reutilizables,
sin necesidad de modificar su código cada vez que se trabaja con
datos diferentes.

## Objetivos

- Comprender el concepto de argumentos y parámetros.
- Crear scripts que reciban argumentos.
- Ejecutar scripts proporcionando datos desde la terminal.
- Utilizar parámetros posicionales.
- Obtener la cantidad total de argumentos.
- Acceder a todos los argumentos recibidos.
- Comprender el comportamiento de las comillas en los argumentos.

## Material oficial

- Descripción de la clase en MoureDev Campus.
- Archivo 40_ARGUMENTOS_PARAMETROS.md.
- Script oficial params_script.sh.
- Clase audiovisual correspondiente a argumentos y parámetros.

## Argumentos y parámetros

Los argumentos son los valores proporcionados al ejecutar un script
desde la línea de comandos.

Los parámetros posicionales son variables especiales de Bash que
permiten acceder a esos valores según su posición.

Ejemplo:

    ./params_script.sh argumento1 argumento2

En este caso, el script recibe dos argumentos.

## Parámetros posicionales

| Parámetro | Descripción |
|---|---|
| `$0` | Nombre o ruta utilizada para invocar el script. |
| `$1` | Primer argumento recibido. |
| `$2` | Segundo argumento recibido. |
| `$3` | Tercer argumento recibido. |
| `$#` | Cantidad total de argumentos recibidos. |
| `$@` | Todos los argumentos recibidos. |

Bash asigna automáticamente los argumentos a los parámetros
posicionales según el orden en que fueron proporcionados.

## Parámetro $0

Permite acceder al nombre o ruta utilizada para ejecutar el script.

Ejemplo:

    echo "El nombre del script es: $0"

Si el script se ejecuta mediante:

    ./params_script.sh

El valor de $0 será:

    ./params_script.sh

El parámetro $0 no se incluye en la cantidad de argumentos
devuelta por $#.

## Parámetro $1

Permite acceder al primer argumento proporcionado.

Ejemplo:

    echo "El primer parametro es: $1"

Si el script se ejecuta mediante:

    ./params_script.sh Bash Linux

El valor de $1 será Bash.

## Parámetro $2

Permite acceder al segundo argumento proporcionado.

Ejemplo:

    echo "El segundo parametro es: $2"

Si el script se ejecuta mediante:

    ./params_script.sh Bash Linux

El valor de $2 será Linux.

## Parámetro $#

Permite obtener la cantidad total de argumentos proporcionados
al ejecutar el script.

Ejemplo:

    echo "El numero de parametros es: $#"

Si se proporcionan dos argumentos, el resultado será 2.

Si no se proporciona ningún argumento, el resultado será 0.

## Parámetro $@

Permite acceder a todos los argumentos proporcionados al script.

Ejemplo:

    echo "Todos los argumentos: $@"

En el ejemplo estudiado se utiliza echo para mostrar los argumentos
recibidos en una misma línea.

## Utilización de comillas

Las comillas permiten proporcionar valores que contienen espacios
como un único argumento.

Ejemplo:

    ./params_script.sh "Te quiero mucho" "Gepeto querido"

En este caso:

- El primer argumento contiene tres palabras.
- El segundo argumento contiene dos palabras.
- La cantidad total de argumentos es 2.

Sin las comillas, esas cinco palabras serían interpretadas como
cinco argumentos independientes.

## Diferencia entre lectura de datos y argumentos

| Característica | Lectura de datos | Argumentos |
|---|---|---|
| Clase | 40 | 41 |
| Mecanismo | read | Parámetros posicionales |
| Entrada | Durante la ejecución | Al iniciar la ejecución |
| Interacción posterior | Requerida por read | No requerida en este ejemplo |
| Script | read_script.sh | params_script.sh |

Ambos mecanismos permiten proporcionar información a un script,
pero se diferencian en el momento y la forma de recibirla.

## Práctica personal

Se creó un nuevo script dentro del directorio permanente Scripts
del repositorio personal.

Directorio de trabajo confirmado:

    /home/metre/Development/Bash_Shell_MoureDev/Scripts

Archivo desarrollado:

    params_script.sh

### Creación del archivo

    touch params_script.sh

### Edición mediante Nano

    nano params_script.sh

### Código desarrollado

    #!/bin/bash

    echo "El nombre del script es: $0"
    echo "El primer parametro es: $1"
    echo "El segundo parametro es: $2"
    echo "El numero de parametros es: $#"
    echo "Todos los argumentos: $@"

El script conserva la lógica del ejemplo oficial de MoureDev,
con pequeñas diferencias en los textos mostrados mediante echo.

### Permisos de ejecución

    chmod +x params_script.sh

Este comando permite ejecutar directamente el archivo.

## Primera ejecución: sin argumentos

Comando ejecutado:

    ./params_script.sh

Resultado obtenido:

    El nombre del script es: ./params_script.sh
    El primer parametro es:
    El segundo parametro es:
    El numero de parametros es: 0
    Todos los argumentos:

### Análisis

- $0 contiene la ruta utilizada para ejecutar el script.
- $1 y $2 se expanden como valores vacíos.
- $# devuelve 0.
- $@ no contiene argumentos.

El script se ejecutó correctamente sin recibir argumentos.

## Segunda ejecución: con argumentos

Comando ejecutado:

    ./params_script.sh "Te quiero mucho" "Gepeto querido"

Resultado obtenido:

    El nombre del script es: ./params_script.sh
    El primer parametro es: Te quiero mucho
    El segundo parametro es: Gepeto querido
    El numero de parametros es: 2
    Todos los argumentos: Te quiero mucho Gepeto querido

### Análisis

- $0 contiene ./params_script.sh.
- $1 contiene Te quiero mucho.
- $2 contiene Gepeto querido.
- $# devuelve 2.
- $@ permite mostrar ambos argumentos.
- Las comillas conservaron cada frase como un argumento individual.

El resultado confirma el funcionamiento de los parámetros
posicionales estudiados durante la clase.

## Validación del entorno

Se confirmó la ubicación mediante:

    pwd

Resultado:

    /home/metre/Development/Bash_Shell_MoureDev/Scripts

Se verificaron los archivos existentes mediante:

    ls

Resultado:

    params_script.sh  read_script.sh  script.sh

Los scripts desarrollados en las clases anteriores fueron conservados.

## Validación de sintaxis

Desde la raíz del repositorio se ejecutó:

    bash -n Scripts/params_script.sh

Resultado confirmado: sintaxis correcta.

Este comando constituye una validación complementaria al
contenido oficial de la clase.

## Validación de permisos

    stat -c '%a %n' Scripts/params_script.sh

Resultado obtenido:

    755 Scripts/params_script.sh

El archivo cuenta con permisos de ejecución.

## Observaciones de formato

Durante la inspección se detectó una línea vacía adicional
al final del script.

Se preparó su eliminación mediante:

    sed -i '${/^$/d;}' Scripts/params_script.sh

Esta corrección únicamente afecta al formato del archivo,
sin modificar su lógica ni los mensajes del script.

## Comandos y sintaxis utilizados

| Comando o sintaxis | Función |
|---|---|
| `touch` | Crear el archivo del script. |
| `nano` | Editar el contenido del script. |
| `chmod +x` | Agregar permisos de ejecución. |
| `./params_script.sh` | Ejecutar el script. |
| `$0` | Acceder al nombre o ruta del script. |
| `$1` | Acceder al primer argumento. |
| `$2` | Acceder al segundo argumento. |
| `$#` | Obtener la cantidad de argumentos. |
| `$@` | Acceder a todos los argumentos. |
| `pwd` | Mostrar el directorio actual. |
| `ls` | Listar los archivos existentes. |
| `bash -n` | Validar la sintaxis del script. |
| `stat` | Consultar los permisos del archivo. |

## Conocimientos adquiridos

- Concepto de argumentos y parámetros.
- Entrada de datos desde la línea de comandos.
- Parámetros posicionales.
- Acceso al nombre del script.
- Acceso a argumentos individuales.
- Recuento de argumentos.
- Acceso al conjunto de argumentos.
- Utilización de comillas para conservar espacios.
- Ejecución de scripts con y sin argumentos.
- Diferencia entre argumentos y lectura interactiva de datos.

## Script desarrollado

- [params_script.sh](../../Scripts/params_script.sh)

## Recursos oficiales

- [MoureDev Campus](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)
- [Curso completo en YouTube](https://youtu.be/ABgLEKFhlZE)

## Conclusión

Se completó la clase de argumentos y parámetros en Bash,
comprendiendo cómo proporcionar información a un script desde
la línea de comandos y acceder a ella mediante parámetros
posicionales.

Las ejecuciones realizadas confirmaron el funcionamiento del
script tanto sin argumentos como con argumentos que contienen
espacios.

Clase completada correctamente el 08/12/2026.
