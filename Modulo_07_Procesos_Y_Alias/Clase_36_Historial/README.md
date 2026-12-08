# Clase 36 - Historial

## Descripción

El historial de comandos en Bash es una funcionalidad
que almacena los comandos ejecutados anteriormente
en la línea de comandos.

Permite recuperar, modificar y volver a ejecutar
comandos sin necesidad de escribirlos nuevamente,
mejorando la productividad en la terminal.

## Objetivos

- Consultar el historial de comandos.
- Repetir el último comando ejecutado.
- Recuperar comandos mediante su número.
- Recuperar comandos mediante su prefijo.
- Comprender la expansión del historial.
- Evitar expansiones involuntarias.

## Contenido oficial

### history

Muestra el historial de comandos de Bash.

    history

Cada entrada del historial tiene asociado un número
que permite identificarla y recuperarla.

### Repetir el último comando

La expresión `!!` recupera y ejecuta el último
comando registrado en el historial.

    !!

Ejemplo:

    pwd
    !!

Bash expande la expresión y vuelve a ejecutar
el comando anterior.

### Recuperar comandos por número

La expresión `!n` permite recuperar y ejecutar
un comando mediante su número en el historial.

    !10

Ejecuta el comando asociado a la entrada número 10,
si existe.

### Recuperar comandos por prefijo

Permite ejecutar el comando más reciente que
comienza con una determinada cadena de texto.

    !ls

Recupera el último comando que comenzó con `ls`.

### Expansión del historial

Las expresiones `!!`, `!10` y `!ls` forman parte
del mecanismo de expansión del historial de Bash.

No son comandos independientes, sino expresiones
que Bash sustituye antes de ejecutar el comando.

### Precauciones con el signo de exclamación

El signo `!` puede provocar una expansión involuntaria
del historial dentro de una cadena de texto.

Por ejemplo:

    echo "Hola!mundo"

Si no existe una coincidencia en el historial,
Bash puede producir el error `event not found`.

Para evitar la expansión, podemos utilizar
comillas simples:

    echo 'Hola!mundo'

También podemos escapar el signo de exclamación:

    echo Hola\!mundo

## Contenido complementario

### Navegación por el historial

| Atajo | Descripción |
|---|---|
| Flecha arriba | Recuperar comandos anteriores. |
| Flecha abajo | Recuperar comandos posteriores. |
| Ctrl + R | Buscar comandos en el historial de forma inversa. |
| Ctrl + G | Cancelar la búsqueda inversa en Bash. |

El comportamiento de estos atajos puede variar
según la configuración de la terminal utilizada.

### Consultar las últimas entradas

    history 10

Muestra las últimas diez entradas del historial.

### Filtrar el historial

    history | grep git

Permite buscar entradas que contienen la cadena `git`.

Este ejemplo combina el historial con los pipes
y el comando grep estudiados anteriormente.

### Archivo del historial

Bash normalmente almacena el historial persistente
en el archivo `~/.bash_history`.

La variable de entorno HISTFILE permite consultar
la ubicación configurada:

    echo "$HISTFILE"

El guardado del historial depende de la configuración
de Bash y no necesariamente ocurre inmediatamente
después de ejecutar cada comando.

### Previsualizar comandos

El modificador `:p` permite visualizar el resultado
de una expansión sin ejecutar el comando recuperado.

    !!:p
    !10:p
    !ls:p

Es especialmente útil antes de recuperar comandos
que puedan modificar o eliminar archivos.

## Resumen de comandos

| Comando o expresión | Descripción |
|---|---|
| `history` | Mostrar el historial. |
| `!!` | Repetir el último comando. |
| `!10` | Ejecutar la entrada número 10. |
| `!ls` | Ejecutar el último comando que comenzó con ls. |
| `\!` | Evitar la expansión del signo de exclamación fuera de comillas. |
| `history 10` | Mostrar las últimas diez entradas. |
| `history \| grep git` | Filtrar entradas del historial. |
| `echo "$HISTFILE"` | Consultar la ubicación del archivo del historial. |
| `!!:p` | Previsualizar el último comando. |
| `!10:p` | Previsualizar una entrada por número. |
| `!ls:p` | Previsualizar una entrada por prefijo. |

## Buenas prácticas

- Consultar el historial antes de recuperar comandos.
- Verificar el número de la entrada seleccionada.
- Previsualizar comandos potencialmente destructivos.
- Evitar introducir contraseñas y secretos en comandos.
- Utilizar comillas simples cuando se necesite
  representar literalmente el signo de exclamación.

## Conclusión

El historial de Bash permite reutilizar comandos
y mejorar la eficiencia del trabajo en la terminal.

Comprender su funcionamiento facilita la recuperación
de comandos anteriores y evita tener que escribirlos
nuevamente.

## Estado

- Fecha de finalización: 08/12/2026.
- Estado: Completada.
- Comprensión del contenido: Confirmada.
