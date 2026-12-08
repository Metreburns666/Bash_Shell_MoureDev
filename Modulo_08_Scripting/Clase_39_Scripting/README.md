# Clase 39 — Scripting

## Información general

- Curso: Bash/Shell desde Cero — MoureDev.
- Módulo: 8 — Scripting.
- Clase dentro del módulo: 1.
- Fecha: 08/12/2026.
- Estado: Completada.

## Objetivos

- Comprender qué es un script de Bash.
- Crear y ejecutar scripts básicos.
- Comprender el funcionamiento del shebang.
- Crear y utilizar variables.
- Realizar operaciones aritméticas básicas.

## 1. Concepto de scripting

El scripting consiste en escribir y ejecutar programas mediante
el intérprete de comandos Bash.

Un script es un archivo de texto plano que contiene una secuencia
de comandos que se ejecutan para automatizar tareas.

## 2. Convenciones de Bash

La extensión .sh es una convención habitual, aunque Bash no
requiere que los scripts tengan dicha extensión.

Un script puede comenzar con el siguiente shebang:

    #!/bin/bash

El shebang indica al sistema operativo qué intérprete debe
utilizar para ejecutar directamente el archivo.

## 3. Creación de un script

Se utilizó Nano como editor de texto.

    nano script.sh

Para otorgar permisos de ejecución:

    chmod +x script.sh

Para ejecutar directamente el archivo:

    ./script.sh

El archivo personal fue verificado con permisos 755.

## 4. Comentarios

Los comentarios permiten documentar el código sin que Bash
ejecute su contenido como un comando.

    # Este es mi primer Script

## 5. Ejecución de comandos

Un script puede contener comandos estudiados anteriormente.

    echo "Hola, este es mi primer Script en Bash"
    date

Los comandos se ejecutan secuencialmente.

## 6. Sustitución de comandos

La sintaxis $(comando) permite ejecutar un comando e incorporar
su salida dentro de una expresión.

    echo "Tu directorio actual es: $(pwd)"

En este ejemplo, pwd devuelve el directorio de trabajo actual.

## 7. Variables

Para declarar una variable en Bash:

    name="Metre"

Para acceder a su valor:

    echo "Hola $name"

No deben colocarse espacios alrededor del signo igual en una
asignación de variables.

## 8. Operaciones aritméticas

Se declararon dos variables:

    a=5
    b=3

### Operaciones mediante let

    let sum=a+b
    echo "La suma entre a y b es $sum"

Resultado:

    La suma entre a y b es 8

### Expansión aritmética

    sum2=$((a+b))
    echo "La suma2 es igual a: $sum2 "

Resultado:

    La suma2 es igual a: 8

La expansión aritmética es una alternativa habitual en Bash moderno.

## 9. Práctica personal

Se creó un directorio permanente para almacenar los scripts
desarrollados durante el resto del curso.

Ruta:

    /home/metre/Development/Bash_Shell_MoureDev/Scripts

Archivo desarrollado:

[script.sh](../../Scripts/script.sh)

### Código final

    #!/bin/bash
    #  Este es mi primer Script

    echo "Hola, este es mi primer Script en Bash"
    date
    echo "Tu directorio actual es: $(pwd)"
    name="Metre"
    echo "Hola $name"
    a=5
    b=3
    let sum=a+b
    echo "La suma entre a y b es $sum"
    sum2=$((a+b))
    echo "La suma2 es igual a: $sum2 "

### Resultado de ejecución

    Hola, este es mi primer Script en Bash
    Tue Dec  8 15:32:05 UTC 2026
    Tu directorio actual es: /home/metre/Development/Bash_Shell_MoureDev/Scripts
    Hola Metre
    La suma entre a y b es 8
    La suma2 es igual a: 8

La ejecución final se completó sin errores observados.

## 10. Error detectado y solucionado

Durante la primera ejecución se produjo el siguiente error:

    ./script.sh: line 8: name: command not found

La causa probable fue una asignación incorrecta de la variable,
posiblemente por espacios alrededor del signo igual.

Ejemplo incorrecto:

    name = "Metre"

Ejemplo correcto:

    name="Metre"

Se modificó el archivo mediante Nano y se verificó que las
ejecuciones posteriores mostraran correctamente el nombre.

No se conservó la versión inicial del código, por lo que la
causa exacta del error no pudo verificarse independientemente.

## 11. Verificación complementaria

Se comprobó la sintaxis del script sin ejecutarlo:

    bash -n Scripts/script.sh

Resultado: Sintaxis correcta.

También se verificaron los permisos del archivo:

    -rwxr-xr-x

El script se conservará como parte permanente del repositorio.

## 12. Resumen de comandos y sintaxis

| Comando o sintaxis | Descripción |
|---|---|
| nano script.sh | Crear o editar el script. |
| #!/bin/bash | Indicar el intérprete Bash. |
| chmod +x script.sh | Otorgar permisos de ejecución. |
| ./script.sh | Ejecutar directamente el script. |
| echo | Mostrar texto. |
| date | Mostrar fecha y hora. |
| $(pwd) | Sustituir el comando por su salida. |
| name="Metre" | Declarar una variable. |
| $name | Expandir el valor de una variable. |
| let sum=a+b | Realizar una operación aritmética. |
| $((a+b)) | Realizar una expansión aritmética. |
| bash -n script.sh | Verificar la sintaxis sin ejecutar. |

## 13. Recursos oficiales

- Material oficial: 38_SCRIPTING.md.
- Script de ejemplo oficial: script.sh.
- [Curso de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)

## 14. Conclusiones

Se creó y ejecutó correctamente el primer script personal en Bash,
aplicando comandos, comentarios, variables, sustitución de comandos
y operaciones aritméticas.

La clase fue finalizada el 08/12/2026.
Las prácticas compartidas fueron verificadas mediante las salidas
de terminal y la revisión del código fuente.
