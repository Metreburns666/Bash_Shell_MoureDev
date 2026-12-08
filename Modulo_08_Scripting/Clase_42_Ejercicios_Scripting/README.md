# Clase 42 — Ejercicios: Scripting

## Información general

- Curso: Bash/Shell desde Cero — MoureDev.
- Instructor: Brais Moure.
- Módulo: 8 — Scripting.
- Clase: 42.
- Fecha: 08/12/2026.
- Estado: Completada.
- Modalidad: Resolución conceptual de ejercicios oficiales.

## Objetivos

- Consolidar los conocimientos de scripting en Bash.
- Crear scripts utilizando los comandos estudiados.
- Declarar y utilizar variables.
- Realizar operaciones aritméticas.
- Leer datos introducidos por el usuario.
- Trabajar con argumentos y parámetros posicionales.
- Aplicar redirecciones de salida.
- Completar el test oficial del módulo.

## Metodología

Se resolvieron los diez ejercicios oficiales de manera
secuencial, utilizando los conocimientos adquiridos
durante las clases anteriores.

Las respuestas fueron desarrolladas de memoria y revisadas
conceptualmente. No se verificó su ejecución en terminal.

Se aceptaron soluciones alternativas técnicamente correctas,
sin exigir contenidos correspondientes a módulos posteriores.

Los pasos de creación, edición, guardado y asignación de
permisos se consideraron conocimientos previamente adquiridos.

## Ejercicio 1 — Hola mundo

### Consigna

Crea un script que imprima en pantalla:
Hola mundo desde Bash.

### Solución personal

    #!/bin/bash

    echo "Hola mundo desde Bash"

### Conceptos aplicados

- Shebang.
- Comando echo.
- Creación y ejecución de scripts.

### Resultado

Correcto sin ayuda en la lógica del ejercicio.

## Ejercicio 2 — Fecha y directorio actual

### Consigna

Crea un script que muestre la fecha y el directorio actual.

### Solución personal

    echo "La fecha actual es: $(date)"
    echo "Tu directorio actual es: $(pwd)"

### Conceptos aplicados

- Comando date.
- Comando pwd.
- Sustitución de comandos mediante $(comando).

### Resultado

Correcto sin ayuda.

## Ejercicio 3 — Nombre en una variable

### Consigna

Crea un script que guarde tu nombre en una variable
y lo muestre en pantalla.

### Solución personal

    echo "Cual es tu nombre?"
    read name
    echo "Tu nombre es $name"

### Explicación

Se utilizó una solución interactiva en lugar de asignar
directamente un nombre a la variable.

El comando read almacena el valor introducido por el
usuario en la variable name.

Posteriormente, echo muestra el contenido de la variable.

### Resultado

Correcto sin ayuda.

## Ejercicio 4 — Operaciones aritméticas

### Consigna

Crea un script que declare dos variables numéricas,
las sume, reste y multiplique, mostrando el resultado
de cada operación.

### Solución personal original

    valor_a=20
    valor_b=15
    sum=((a+b))
    resta=((a-b))
    div=((a/b))
    multi=((a*b))

    echo "El resultado de a+b: $sum"
    echo "El resultado de a-b: $resta"
    echo "El resultado de a/b: $div"
    echo "El resultado de a*b: $multi"

### Correcciones

- Incorporar el símbolo $ en la expansión aritmética.
- Utilizar los nombres de las variables declaradas.

### Versión corregida durante la revisión

    valor_a=20
    valor_b=15

    sum=$((valor_a + valor_b))
    resta=$((valor_a - valor_b))
    div=$((valor_a / valor_b))
    multi=$((valor_a * valor_b))

    echo "El resultado de a+b: $sum"
    echo "El resultado de a-b: $resta"
    echo "El resultado de a/b: $div"
    echo "El resultado de a*b: $multi"

### Resultados esperados

- Suma: 35.
- Resta: 5.
- División entera: 1.
- Multiplicación: 300.

La división fue incorporada voluntariamente como una
operación adicional.

### Resultado

Lógica correcta con correcciones de sintaxis y referencias
a variables.

## Ejercicio 5 — Lectura del nombre

### Consigna

Crea un script que pida tu nombre con read y lo muestre.

### Solución personal

    echo "Cual es tu nombre?"
    read name
    echo "Tu nombre es $name"

### Explicación

Se reutilizó la solución desarrollada en el ejercicio 3,
ya que cumple completamente esta consigna.

### Resultado

Correcto sin ayuda.

## Ejercicio 6 — Suma de números introducidos

### Consigna

Crea un script que pida dos números al usuario
y muestre su suma.

### Solución personal

    echo "Ingrese el primer valor por favor"
    read num1
    echo "Ingrese el segundo valor por favor"
    read num2
    sum=$((num1 + num2))
    echo "El valor de la suma entre el primer y segundo valor es de: $sum"

### Conceptos aplicados

- Lectura interactiva de datos.
- Almacenamiento en variables.
- Expansión aritmética.
- Expansión de variables.

### Resultado

Correcto sin ayuda.

## Ejercicio 7 — Argumentos posicionales

### Consigna

Crea un script con tres argumentos que muestre
el primero y el tercero.

### Solución personal

    echo "El primer argumento es: $1"
    echo "El tercer argumento es: $3"

### Ejemplo ilustrativo de ejecución

    ./script.sh uno dos tres

### Salida esperada

    El primer argumento es: uno
    El tercer argumento es: tres

### Explicación

Los parámetros posicionales $1 y $3 permiten acceder
al primer y tercer argumento recibido.

No se incorporaron condicionales para validar argumentos,
ya que pertenecen a contenidos posteriores.

### Resultado

Correcto sin ayuda.

## Ejercicio 8 — Cantidad de argumentos

### Consigna

Crea un script con argumentos que muestre el número total.

### Solución personal

Se reutilizó el ejercicio anterior incorporando:

    echo "El numero total de argumentos recibidos es de: $#"

### Script resultante

    echo "El primer argumento es: $1"
    echo "El tercer argumento es: $3"
    echo "El numero total de argumentos recibidos es de: $#"

### Explicación

El parámetro especial $# devuelve la cantidad total
de argumentos recibidos, sin incluir el nombre del script.

### Resultado

Correcto sin ayuda.

## Ejercicio 9 — Calculadora mediante argumentos

### Consigna

Crea un script que reciba dos números como argumentos
y muestre su suma, resta, multiplicación y división.

### Solución personal original

    sum=(($1+$2))
    resta=(($1-$2))
    div=(($1/$2))
    multi=(($1*$2))

    echo "El resultado de a+b: $sum"
    echo "El resultado de a-b: $resta"
    echo "El resultado de a/b: $div"
    echo "El resultado de a*b: $multi"

### Corrección

Se incorporó el símbolo $ delante de los paréntesis
de la expansión aritmética.

### Versión corregida durante la revisión

    sum=$(($1+$2))
    resta=$(($1-$2))
    div=$(($1/$2))
    multi=$(($1*$2))

    echo "El resultado de a+b: $sum"
    echo "El resultado de a-b: $resta"
    echo "El resultado de a/b: $div"
    echo "El resultado de a*b: $multi"

### Consideraciones

- Los argumentos deben representar números enteros.
- La división aritmética de Bash es entera.
- El segundo argumento debe ser distinto de cero.
- No se incorporaron validaciones mediante condicionales.

### Resultado

Lógica correcta con corrección de sintaxis.

## Ejercicio 10 — Creación de un archivo de texto

### Consigna

Crea un script que cree un archivo de texto
y guarde tu nombre en su interior.

### Primera respuesta personal

    echo "El nombre del archivo es: $0"

### Observación

Se interpretó inicialmente que la consigna solicitaba
mostrar el nombre del script.

El parámetro $0 permite obtener el nombre o ruta de
invocación del script, pero no crea un archivo de texto.

### Segundo planteamiento personal

    echo "Cual es tu nombre?"
    read name
    nano $name.txt

### Observación

Nano permite abrir un archivo para editarlo manualmente,
pero no almacena automáticamente el contenido de la
variable name dentro del archivo.

### Solución proporcionada durante la revisión

    #!/bin/bash

    echo "Cual es tu nombre?"
    read name
    echo "$name" > nombre.txt

### Explicación

El operador > redirige la salida de echo hacia el archivo.

Si el archivo no existe, lo crea. Si existe, sobrescribe
su contenido.

Debe verificarse previamente que no se sobrescriban
archivos importantes.

### Resultado

Resuelto con ayuda.

## Resultados de los ejercicios

| Ejercicio | Tema | Resultado |
|---|---|---|
| 1 | Hola mundo | Correcto sin ayuda |
| 2 | Fecha y directorio | Correcto sin ayuda |
| 3 | Variables | Correcto sin ayuda |
| 4 | Operaciones aritméticas | Corregido |
| 5 | Lectura del nombre | Correcto sin ayuda |
| 6 | Suma interactiva | Correcto sin ayuda |
| 7 | Argumentos posicionales | Correcto sin ayuda |
| 8 | Cantidad de argumentos | Correcto sin ayuda |
| 9 | Calculadora | Corregido |
| 10 | Redirección a archivo | Resuelto con ayuda |

### Resumen

- Ejercicios oficiales: 10.
- Ejercicios completados: 10.
- Correctos sin ayuda: 7.
- Correctos con correcciones: 2.
- Resueltos con ayuda: 1.
- Pendientes: 0.
- Progreso de ejercicios: 100%.
- Modalidad: Conceptual.
- Ejecuciones verificadas en terminal: No.

El porcentaje de finalización no representa una
calificación de respuestas correctas sin ayuda.

## Test oficial del Módulo 8

- Plataforma: MoureDev Campus.
- Preguntas: 10.
- Respuestas correctas: 10.
- Respuestas incorrectas: 0.
- Calificación: 100%.
- Porcentaje mínimo requerido: 80%.
- Resultado: Aprobado.
- Fecha: 08/12/2026.

## Conocimientos consolidados

- Creación y ejecución de scripts.
- Shebang y permisos de ejecución.
- Comando echo.
- Declaración y expansión de variables.
- Sustitución de comandos.
- Expansión aritmética mediante $((expresion)).
- Lectura interactiva mediante read.
- Parámetros posicionales $1, $2 y $3.
- Nombre de invocación mediante $0.
- Cantidad de argumentos mediante $#.
- Redirección de salida mediante >.
- Reutilización de soluciones anteriores.

## Aspectos para reforzar

- Diferenciar ((expresion)) de $((expresion)).
- Mantener consistencia en los nombres de variables.
- Diferenciar almacenamiento en variables y archivos.
- Recordar el comportamiento de la redirección >.
- Validar la sintaxis de los scripts mediante bash -n.

## Scripts personales

Se conservaron los scripts desarrollados durante
las clases anteriores:

- [script.sh](../../Scripts/script.sh)
- [read_script.sh](../../Scripts/read_script.sh)
- [params_script.sh](../../Scripts/params_script.sh)

No se incorporaron nuevos scripts ejecutables durante
esta clase, debido a su modalidad de resolución conceptual.

## Material oficial

- 41_EJERCICIOS_SCRIPTING.md.
- 41_CORRECCION_EJERCICIOS_SCRIPTING.md.
- Test oficial del Campus MoureDev.

## Conclusión

Se completaron los diez ejercicios oficiales y se aprobó
el test de conocimientos con una calificación del 100%.

El Módulo 8 — Scripting queda finalizado.
