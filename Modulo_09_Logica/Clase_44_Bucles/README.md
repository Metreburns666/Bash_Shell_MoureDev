# Clase 44 — Bucles

## Información de la clase

- Módulo: 9 — Lógica.
- Fecha de inicio: 08/12/2026.
- Fecha de finalización: 09/12/2026.
- Modalidad: Teórica y práctica.
- Estado: Completada.

## Descripción

Los bucles son estructuras de control que permiten ejecutar
repetidamente un bloque de código.

Son fundamentales para automatizar tareas, recorrer archivos,
procesar datos y repetir operaciones.

## Objetivos

- Comprender el funcionamiento de los bucles en Bash.
- Utilizar las estructuras for, while y until.
- Identificar cuándo utilizar cada tipo de bucle.
- Controlar las iteraciones mediante break y continue.
- Integrar bucles con estructuras condicionales.

## Bucle for

Permite recorrer un listado de valores, asignando cada elemento
a una variable durante cada iteración.

### Sintaxis

    for variable in listado
    do
        comandos
    done

### Recorrido de números

    for i in 1 2 3 4 5
    do
        echo "Numero: $i"
    done

Resultado obtenido:

    Numero: 1
    Numero: 2
    Numero: 3
    Numero: 4
    Numero: 5

### Recorrido de archivos

    for name in *.sh
    do
        echo "Archivo: $name"
    done

La wildcard *.sh permite recorrer los nombres de los archivos
con extensión .sh presentes en el directorio actual.

Resultado obtenido:

    Archivo: conditionals_script.sh
    Archivo: loops_script.sh
    Archivo: params_script.sh
    Archivo: read_script.sh
    Archivo: script.sh

Este ejemplo integra los conocimientos sobre wildcards
adquiridos durante el Módulo 3.

## Bucle while

Ejecuta un bloque de instrucciones mientras una condición
sea verdadera.

### Sintaxis

    while [ condicion ]
    do
        comandos
    done

### Ejemplo práctico

    count=1

    while [ $count -le 5 ]
    do
        echo "Contador: $count"
        ((count++))
    done

Elementos utilizados:

- count=1: inicialización del contador.
- -le: operador de comparación menor o igual que.
- ((count++)): incremento aritmético de una unidad.

Resultado obtenido:

    Contador: 1
    Contador: 2
    Contador: 3
    Contador: 4
    Contador: 5

Cuando count alcanza el valor 6, la condición deja de
cumplirse y el bucle finaliza.

## Bucle until

Ejecuta un bloque de instrucciones hasta que una condición
se vuelve verdadera.

### Sintaxis

    until [ condicion ]
    do
        comandos
    done

### Ejemplo práctico

    count=1

    until [ $count -gt 10 ]
    do
        echo "Contador: $count"
        ((count++))
    done

El operador -gt comprueba si un valor es mayor que otro.

Resultado obtenido:

    Contador: 1
    Contador: 2
    Contador: 3
    Contador: 4
    Contador: 5
    Contador: 6
    Contador: 7
    Contador: 8
    Contador: 9
    Contador: 10

Cuando count alcanza el valor 11, la condición se cumple
y el bucle finaliza.

## Comparación entre while y until

| Condición | while | until |
|---|---|---|
| Verdadera | Ejecuta | Finaliza |
| Falsa | Finaliza | Ejecuta |

Ambas estructuras evalúan la condición antes de ejecutar
el bloque de instrucciones.

En Bash, un estado de salida 0 representa éxito.

## Control de bucles

### continue

Interrumpe la iteración actual y continúa con la siguiente.

### break

Finaliza anticipadamente el bucle actual.

### Integración con condicionales

    for i in 1 2 3 4 5
    do
        if [ $i -eq 3 ]; then
            continue
        elif [ $i -eq 4 ]; then
            break
        fi
        echo "Numero: $i"
    done

Comportamiento observado:

| Valor | Comportamiento |
|---|---|
| 1 | Ejecuta echo. |
| 2 | Ejecuta echo. |
| 3 | Omite la iteración mediante continue. |
| 4 | Finaliza el bucle mediante break. |
| 5 | No se alcanza. |

Resultado obtenido:

    Numero: 1
    Numero: 2

## Cuándo utilizar cada estructura

| Estructura | Utilidad |
|---|---|
| for | Recorrer un conjunto de elementos. |
| while | Repetir instrucciones mientras se cumpla una condición. |
| until | Repetir instrucciones hasta alcanzar una condición. |
| continue | Omitir una iteración. |
| break | Finalizar anticipadamente un bucle. |

## Relación con Python

Como explicación complementaria, se compararon las estructuras
for y while de Bash con sus equivalentes en Python.

Python también dispone de break y continue.

Python no dispone de until como estructura nativa, pero
su comportamiento puede reproducirse negando la condición
de un bucle while.

## Script personal desarrollado

Archivo: [loops_script.sh](../../Scripts/loops_script.sh).

El script contiene cinco bloques:

1. Bucle for con números.
2. Bucle for con archivos.
3. Bucle while con contador.
4. Bucle until con contador.
5. Bucle for con condicionales, break y continue.

El archivo se creó mediante Nano y se ejecutó desde Warp.

Directorio de trabajo:

    /home/metre/Development/Bash_Shell_MoureDev/Scripts

## Incidencia detectada y corregida

Inicialmente, el script se creó con el nombre:

    loops_script.ssh

Aunque el archivo se ejecutaba correctamente, no aparecía
entre los resultados del patrón *.sh.

La extensión se corrigió mediante:

    mv -n -- loops_script.ssh loops_script.sh

Después de renombrarlo, el propio script apareció correctamente
entre los cinco archivos encontrados por el segundo bucle.

Esta incidencia permitió comprobar de manera práctica
el funcionamiento de las wildcards y la independencia
entre la extensión de un archivo y su capacidad de ejecución.

## Validaciones realizadas

### Sintaxis

    bash -n loops_script.sh

Resultado: sintaxis correcta.

### Permisos

    stat -c '%a %n' loops_script.sh

Resultado:

    755 loops_script.sh

### Ejecución

    ./loops_script.sh

Resultado: ejecución completa y correcta de los cinco bloques.

### Características del archivo

- Nombre: loops_script.sh.
- Tamaño: 438 bytes.
- Permisos: 755.
- Intérprete: /bin/bash.
- Ubicación: Scripts/loops_script.sh.

## Consideraciones técnicas complementarias

- Las estructuras while y until pueden realizar cero iteraciones.
- Los contadores deben actualizarse cuando corresponda.
- Una condición que nunca cambia puede provocar un bucle infinito.
- Ctrl+C permite interrumpir una ejecución en primer plano.
- Las wildcards dependen del directorio de trabajo actual.
- El patrón *.sh no realiza una búsqueda recursiva.
- Si no existen coincidencias, Bash conserva normalmente
  el patrón literal con su configuración predeterminada.
- La validación de sintaxis no sustituye las pruebas de ejecución.

Estas consideraciones se estudiaron conceptualmente.
No se realizaron pruebas adicionales de bucles infinitos
ni de directorios sin archivos coincidentes.

## Evaluación práctica

- Contenido oficial: completado.
- Script personal: desarrollado.
- Bloques de código validados: 5/5.
- Evaluación práctica personal: 100/100.
- Validación de sintaxis: superada.
- Validación de permisos: superada.
- Validación de funcionamiento: superada.

La evaluación práctica personal no corresponde a un test
oficial del Campus.

## Recursos oficiales

- Descripción de la Clase 44 en MoureDev Campus.
- Documentación oficial: 43_BUCLES.md.
- Script oficial de ejemplo: loops_script.sh.
- [Curso oficial](https://campus.mouredev.pro/courses/bash-desde-cero).
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell).

## Conclusión

Se completó el estudio de los bucles en Bash mediante
las estructuras for, while y until, incorporando el control
de iteraciones con break y continue.

Los conocimientos adquiridos permiten combinar estructuras
repetitivas con condicionales y automatizar operaciones
sobre conjuntos de elementos y archivos.
