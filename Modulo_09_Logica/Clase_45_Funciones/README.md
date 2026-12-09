# Clase 45 — Funciones

## Información de la clase

| Propiedad | Detalle |
|---|---|
| Módulo | 9 — Lógica |
| Fecha de inicio | 09/12/2026 |
| Fecha de finalización | 09/12/2026 |
| Modalidad | Teórica y práctica |
| Estado | Completada |
| Evaluación práctica personal | 100/100 (no oficial) |

## Descripción

Una función en Bash es un bloque de código reutilizable
que realiza una tarea específica.

Las funciones permiten organizar el código, mejorar su
legibilidad, facilitar el mantenimiento y evitar la
repetición de instrucciones.

Pueden recibir argumentos, acceder a variables globales,
declarar variables locales y devolver códigos de estado.

## Objetivos

- Comprender el funcionamiento de las funciones.
- Definir e invocar funciones simples.
- Utilizar funciones con parámetros.
- Comprender los códigos de retorno.
- Consultar el estado de salida mediante $?.
- Diferenciar variables globales y locales.
- Aplicar los conocimientos mediante un script personal.

## Material oficial

- 44_FUNCIONES.md.
- functions_script.sh.
- Descripción oficial de la Clase 45.

## Funciones simples

Una función agrupa instrucciones bajo un nombre.

    my_function() {
        echo "Hola desde la función"
    }

    my_function

La definición establece el contenido de la función.

La invocación ejecuta las instrucciones que contiene.

En Bash, las funciones se invocan mediante su nombre,
sin utilizar paréntesis.

## Funciones con parámetros

Las funciones pueden recibir argumentos posicionales.

    my_function_with_params() {
        echo "Hola $1"
    }

    my_function_with_params Brais

Resultado:

    Hola Brais

Dentro de una función, $1 representa el primer
argumento recibido por esa función.

Los argumentos se proporcionan durante la invocación,
separados mediante espacios.

## Funciones con retorno

El comando return permite finalizar una función
devolviendo un código de estado.

    my_function_with_return() {
        return 1
    }

    my_function_with_return
    echo $?

Resultado:

    1

### Códigos de estado

| Código | Significado |
|---|---|
| 0 | Estado exitoso |
| 1 | Estado no exitoso genérico |
| 2–255 | Otros estados no exitosos |

La variable especial $? permite consultar el estado
del último comando ejecutado.

Debe consultarse inmediatamente después de ejecutar
la función, porque otro comando puede modificarla.

En Bash, return devuelve un código de estado y no
un objeto arbitrario como sucede en Python.

## Variables globales y locales

El ámbito determina desde dónde puede accederse
a una variable.

### Variables globales

Las variables globales del script pueden utilizarse
dentro y fuera de las funciones.

    name=Lucas

### Variables locales

El comando local permite declarar variables cuyo
ámbito está asociado a la ejecución de una función.

    my_function_2() {
        local msj=" mundo,"
        echo "Hola$msj $name"
    }

La función puede acceder tanto a la variable local
msj como a la variable global name.

Utilizar local es una buena práctica para evitar
modificaciones accidentales de variables globales.

Como precisión complementaria, Bash utiliza ámbito
dinámico: una variable local también puede ser visible
desde otras funciones llamadas durante su ejecución.

## Comparación conceptual con Python

| Concepto | Bash | Python |
|---|---|---|
| Definición | nombre() { ...; } | def nombre(): |
| Invocación | nombre | nombre() |
| Argumentos | Parámetros posicionales | Parámetros declarados |
| Primer argumento | $1 | Nombre del parámetro |
| Variable local | local | Asignación dentro de la función |
| Retorno | Código de estado | Valor u objeto |

Las funciones de ambos lenguajes permiten reutilizar
código, aunque presentan diferencias en su sintaxis,
tratamiento de argumentos, ámbito y retorno.

## Práctica personal

Se desarrolló el siguiente script:

[functions_script.sh](../../Scripts/functions_script.sh)

Ubicación:

    /home/metre/Development/Bash_Shell_MoureDev/Scripts/

El archivo fue creado y editado mediante Nano
y ejecutado desde Warp.

### Código desarrollado

    my_function(){
        echo "Hola Gepeto querido, te hablo desde la funcion"
    }

    my_function

    my_function_with_params(){
        echo "Hola $1"
    }

    my_function_with_params Metre

    name=Lucas

    my_function_2(){
        local msj=" mundo,"
        echo "Hola$msj $name"
    }

    echo "Hola desde fuera $msj"

    my_function_2

    my_function_with_return(){
        return 1
    }

    my_function_with_return
    echo $?

### Funciones implementadas

| Función | Propósito |
|---|---|
| my_function | Mostrar un mensaje |
| my_function_with_params | Recibir un argumento |
| my_function_2 | Utilizar variables globales y locales |
| my_function_with_return | Devolver un código de estado |

## Incidencia durante la ejecución

Durante la primera ejecución se escribió Local
con mayúscula en lugar de local.

Código inicial:

    Local msj=" mundo,"

Error obtenido:

    ./functions_script.sh: line 16: Local: command not found

Bash distingue entre mayúsculas y minúsculas.

El comando Local no fue reconocido y la variable
msj no quedó definida.

La ejecución continuó y mostró:

    Hola Lucas

### Corrección aplicada

Se modificó la declaración de la variable:

    local msj=" mundo,"

Después de la corrección se ejecutó nuevamente
el script y se comprobó su funcionamiento.

El problema correspondía a un error de escritura
que provocaba un fallo de ejecución, no a un error
de sintaxis ni a un error conceptual sobre funciones.

## Validación de sintaxis

Comando utilizado:

    bash -n functions_script.sh

Resultado:

    Sintaxis correcta

La validación mediante bash -n comprueba la sintaxis,
pero no garantiza el correcto funcionamiento del script.

Por este motivo también se realizó una ejecución real.

## Verificación de permisos

Comando utilizado:

    stat -c '%a %n' functions_script.sh

Resultado:

    755 functions_script.sh

El archivo cuenta con permisos de lectura, escritura
y ejecución para su propietario, y permisos de lectura
y ejecución para el grupo y otros usuarios.

## Ejecución final

Comando utilizado:

    ./functions_script.sh

Resultado obtenido:

    Hola Gepeto querido, te hablo desde la funcion
    Hola Metre
    Hola desde fuera
    Hola mundo, Lucas
    1

El mensaje externo no contiene el valor de msj,
porque todavía no se ha invocado la función.

Dentro de my_function_2 se utilizan correctamente
la variable local y la variable global.

El código 1 es intencional y corresponde al estado
devuelto mediante return 1.

La ejecución final no presentó mensajes de error.

## Observaciones técnicas

- El script personal conserva su implementación original
  después de corregir Local por local.
- El archivo no contiene una línea shebang.
- Su ejecución desde Bash fue comprobada correctamente.
- El ejemplo oficial incluye el shebang #!/bin/bash.
- No se realizó una comprobación adicional de msj
  después de finalizar la función.
- No se realizaron ejercicios ni tests adicionales
  fuera del contenido oficial.

## Características del archivo

| Propiedad | Resultado |
|---|---|
| Nombre | functions_script.sh |
| Directorio | Scripts/ |
| Tamaño | 356 bytes |
| Líneas | 29 |
| Permisos | 755 |
| Funciones implementadas | 4 |
| Sintaxis | Correcta |
| Ejecución final | Correcta |

## Resumen de comandos y sintaxis

| Comando o sintaxis | Descripción |
|---|---|
| nombre() { ...; } | Define una función |
| nombre | Invoca una función |
| nombre argumento | Invoca una función con argumentos |
| $1 | Primer argumento posicional |
| local | Declara una variable local |
| return | Finaliza una función con un código de estado |
| $? | Consulta el estado del último comando |
| bash -n | Valida la sintaxis de un script |
| stat -c | Consulta información con formato personalizado |

## Conocimientos adquiridos

- Definición de funciones.
- Invocación de funciones.
- Reutilización de bloques de código.
- Funciones con argumentos posicionales.
- Variables globales y locales.
- Ámbito de las variables.
- Retorno de códigos de estado.
- Consulta del estado mediante $?.
- Diferencias conceptuales entre Bash y Python.
- Distinción entre errores de sintaxis y ejecución.
- Validación de scripts mediante pruebas reales.

## Evaluación práctica personal

| Concepto | Resultado |
|---|---|
| Definición e invocación | Correcto |
| Parámetros posicionales | Correcto |
| Variables globales | Correcto |
| Variables locales | Correcto |
| Retorno de estados | Correcto |
| Consulta mediante $? | Correcto |
| Validación de sintaxis | Correcto |
| Permisos de ejecución | Correcto |
| Ejecución final | Correcto |

Resultado de la evaluación práctica personal:
100/100 (no oficial).

## Estado final

- Contenido oficial completado.
- Script personal desarrollado.
- Incidencia de ejecución corregida.
- Sintaxis validada.
- Permisos de ejecución comprobados.
- Funcionamiento final confirmado.
- Clase finalizada el 09/12/2026.

## Recursos

- [Curso oficial de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)
- [Script personal](../../Scripts/functions_script.sh)
- [Módulo 9 — Lógica](../README.md)
