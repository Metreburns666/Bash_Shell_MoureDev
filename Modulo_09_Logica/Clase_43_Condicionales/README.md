# Clase 43 — Condicionales

## Información de la clase

- Módulo: 9 — Lógica.
- Fecha: 08/12/2026.
- Estado: Completada.
- Modalidad: Teórica y práctica.
- Instructor: Brais Moure (MoureDev).

## Descripción

Los condicionales permiten tomar decisiones dentro de un script y
ejecutar diferentes bloques de código dependiendo del resultado
de una condición.

Las principales estructuras estudiadas son if y case.

## Objetivos

- Comprender el funcionamiento de los condicionales.
- Conocer los diferentes tipos de operadores.
- Utilizar if, elif y else.
- Utilizar case para evaluar un mismo valor.
- Combinar condiciones mediante operadores lógicos.
- Aplicar condicionales a scripts interactivos.

## Operadores aritméticos

| Operador | Descripción |
|---|---|
| `+` | Suma |
| `-` | Resta |
| `*` | Multiplicación |
| `/` | División entera |
| `%` | Módulo o resto |

Ejemplo de expansión aritmética:

    num1=10
    num2=3

    echo $((num1 + num2))
    echo $((num1 - num2))
    echo $((num1 * num2))
    echo $((num1 / num2))
    echo $((num1 % num2))

Resultados esperados:

    13
    7
    30
    3
    1

Bash realiza operaciones aritméticas enteras de forma nativa.

## Operadores numéricos

| Operador | Significado | Equivalente en Python |
|---|---|---|
| `-eq` | Igual | `==` |
| `-ne` | Distinto | `!=` |
| `-gt` | Mayor | `>` |
| `-lt` | Menor | `<` |
| `-ge` | Mayor o igual | `>=` |
| `-le` | Menor o igual | `<=` |

## Operadores de cadenas

| Operador | Descripción |
|---|---|
| `=` | Cadenas iguales |
| `!=` | Cadenas diferentes |
| `-z` | Cadena vacía |
| `-n` | Cadena no vacía |
| `>` | Posterior en orden lexicográfico |
| `<` | Anterior en orden lexicográfico |

Las comparaciones lexicográficas mediante > y < se realizan
dentro de [[ ]] según la sintaxis presentada en el material oficial.

Ejemplo:

    name="Metre"

    if [ -n "$name" ]; then
        echo "El nombre existe"
    fi

## Operadores lógicos

| Operador | Descripción | Equivalente en Python |
|---|---|---|
| `&&` | AND — Y | `and` |
| `\|\|` | OR — O | `or` |
| `!` | NOT — Negación | `not` |

Ejemplo:

    if [ "$num" -ge 18 ] && [ -n "$name" ]; then
        echo "Mayor de edad"
    fi

Ambas condiciones deben cumplirse para ejecutar el bloque.

## Operadores de archivos

| Operador | Descripción |
|---|---|
| `-e` | Existe |
| `-f` | Es un archivo regular |
| `-d` | Es un directorio |
| `-r` | Tiene acceso de lectura |
| `-w` | Tiene acceso de escritura |
| `-x` | Tiene acceso de ejecución |
| `-s` | Existe y no está vacío |

Ejemplo:

    if [ -e "./script.sh" ]; then
        echo "El archivo existe"
    fi

Estos operadores también pueden utilizarse mediante test.

    test ! -e archivo.txt

## Condicional if

Permite ejecutar instrucciones cuando se cumple una condición.

    if [ condicion ]; then
        comando
    fi

### Anatomía

- if: inicia la estructura condicional.
- [: inicia el comando de comprobación.
- ]: finaliza los argumentos de comprobación.
- then: introduce el bloque de ejecución.
- fi: finaliza la estructura.
- Los espacios dentro de los corchetes son obligatorios.
- La indentación mejora la legibilidad, pero no define los bloques.

## Condicional if/else

Permite ejecutar un bloque alternativo cuando la condición
no se cumple.

    if [ "$num" -ge 18 ]; then
        echo "Mayor de edad"
    else
        echo "Menor de edad"
    fi

## Condicional if/elif

Permite evaluar condiciones adicionales.

    if [ "$num" -gt 0 ]; then
        echo "Numero positivo"
    elif [ "$num" -eq 0 ]; then
        echo "Numero igual a cero"
    fi

No es obligatorio incorporar else.

## Condicional if/elif/else

    num=25

    if [ "$num" -ge 10 ]; then
        echo "Numero mayor o igual a 10"
    elif [ "$num" -eq 0 ]; then
        echo "Numero igual a 0"
    else
        echo "Condicion por defecto"
    fi

Cuando se cumple una condición, las restantes condiciones
de la misma estructura dejan de evaluarse.

## Condicional case

Permite evaluar un mismo valor contra diferentes patrones.

Resulta especialmente útil para menús y selección de acciones.

    read -p "Elige una opcion (1/2/3): " option

    case $option in
        1) echo "Elegiste 1" ;;
        2) echo "Elegiste 2" ;;
        3) echo "Elegiste 3" ;;
        *) echo "Opcion no valida" ;;
    esac

### Anatomía

- case: inicia la estructura.
- in: introduce los patrones.
- ): finaliza la definición del patrón.
- ;;: finaliza las instrucciones del caso.
- *: patrón por defecto.
- esac: finaliza la estructura.

## Diferencias respecto a Python

- Bash utiliza then y fi para delimitar los condicionales.
- Python utiliza la indentación para definir los bloques.
- Bash utiliza operadores numéricos específicos dentro de [ ].
- case presenta similitudes con match/case de Python.
- Bash evalúa estados de salida de comandos.

## Explicaciones complementarias

### Estados de salida

El condicional if evalúa el estado de salida del comando
utilizado como condición.

- 0: ejecución exitosa o condición verdadera.
- Distinto de 0: condición falsa o error.

Ejemplo conceptual:

    test 25 -ge 10
    echo $?

Resultado esperado: 0.

    test 25 -lt 10
    echo $?

Resultado esperado: 1.

### Expansión de variables entre comillas

Es recomendable utilizar comillas dobles al expandir variables
dentro de las comprobaciones.

Incorrecto para comprobar de forma fiable una cadena:

    [ -n $name ]

Correcto:

    [ -n "$name" ]

Las comillas evitan problemas con cadenas vacías y nombres
que contienen espacios.

No sustituyen la validación de entradas numéricas.

### Rutas relativas

La expresión ./script.sh hace referencia al directorio de
trabajo actual y no necesariamente al directorio del script
que se está ejecutando.

### Observación sobre el material oficial

En la documentación oficial se describe incorrectamente
$num -eq 0 como una comparación de igualdad con 10.

La comparación correcta es con 0.

El código oficial no contiene ese error.

## Práctica personal

Se desarrolló un script interactivo basado en el ejemplo
oficial de MoureDev.

Archivo:

[conditionals_script.sh](../../Scripts/conditionals_script.sh)

### Características

- Solicitud interactiva de la edad mediante read -p.
- Evaluación numérica mediante if, elif y else.
- Menú interactivo mediante case.
- Solicitud del nombre del usuario.
- Comprobación de cadenas mediante -n.
- Combinación de condiciones mediante &&.
- Mensajes personalizados con nombre y edad.
- Comprobación de existencia de script.sh.

### Primera ejecución

Datos introducidos:

- Edad: 34.
- Opción: 1.
- Nombre: Metre.

Resultado obtenido:

    Numero mayor o igual a 10
    Elegiste 1
    El nombre existe
    Ey Metre eres mayor de edad tienes 34 años
    El archivo scripts si existe

Directorio de ejecución:

    /home/metre/Development/Bash_Shell_MoureDev/Scripts

### Correcciones realizadas

Durante la revisión se detectó un espacio faltante antes
del corchete de cierre del elif.

Código original:

    elif [ $num -eq 0]; then

Código corregido:

    elif [ "$num" -eq 0 ]; then

También se incorporaron comillas dobles en las expansiones
de num y name utilizadas dentro de las comprobaciones.

Las correcciones se aplicaron mediante sed, conservando
la lógica y los mensajes del script personal.

### Aprendizaje derivado de la corrección

bash -n comprueba la sintaxis de Bash, pero no garantiza
el funcionamiento correcto de todos los comandos internos.

La primera ejecución no detectó el error del elif porque
la primera condición resultó verdadera.

Por ello es importante comprobar diferentes ramas
de una estructura condicional.

## Pruebas realizadas

Las pruebas adicionales se ejecutaron mediante printf y pipes.

    printf '34\n1\nMetre\n' | ./conditionals_script.sh
    printf '0\n2\nMetre\n' | ./conditionals_script.sh
    printf '5\n3\nMetre\n' | ./conditionals_script.sh
    printf '17\n4\nMetre\n' | ./conditionals_script.sh
    printf '25\n1\n\n' | ./conditionals_script.sh
    printf '34\n1\nLucas Metrebian\n' | ./conditionals_script.sh

| Prueba | Resultado comprobado | Estado |
|---|---|---|
| 1 | Mayor de edad | Correcto |
| 2 | Número igual a cero | Correcto |
| 3 | Condición por defecto | Correcto |
| 4 | Opción no válida | Correcto |
| 5 | Nombre vacío | Correcto |
| 6 | Nombre con espacios | Correcto |

Resultado: 6/6 pruebas correctas.

No se realizaron pruebas con edades no numéricas ni con
script.sh inexistente.

## Validación técnica

    bash -n Scripts/conditionals_script.sh
    stat -c '%a %n' Scripts/conditionals_script.sh

Resultados confirmados:

- Sintaxis: correcta.
- Permisos: 755.
- Primera ejecución interactiva: correcta.
- Pruebas adicionales: 6/6 correctas.
- Scripts anteriores: conservados.

## Recursos oficiales

- [Campus de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)
- Documentación oficial: 42_CONDICIONALES.md.
- Script oficial: conditionals_script.sh.

## Conclusión

Los condicionales permiten incorporar lógica de decisión
a los scripts de Bash.

Durante esta clase se integraron conocimientos de scripting,
variables, lectura de datos, operadores y comprobaciones
de archivos en un script interactivo.

Clase completada el 08/12/2026.
