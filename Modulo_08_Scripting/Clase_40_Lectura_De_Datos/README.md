# Clase 40 — Lectura de datos

## Información de la clase

| Campo | Información |
|---|---|
| Curso | Bash/Shell desde Cero — MoureDev |
| Instructor | Brais Moure |
| Módulo | 8 — Scripting |
| Clase general | 40 |
| Clase dentro del módulo | 2 |
| Fecha de finalización | 08/12/2026 |
| Estado | Completada |

## Descripción

La lectura de datos en Bash permite obtener información directamente
del usuario durante la ejecución de un script.

Mediante el comando read, Bash espera que el usuario introduzca
información y presione Enter para continuar con la ejecución.

Los datos introducidos pueden almacenarse en variables y utilizarse
posteriormente dentro del script.

Esta funcionalidad permite desarrollar scripts interactivos y
adaptables a las necesidades del usuario.

## Objetivos

- Comprender la lectura interactiva de datos.
- Utilizar el comando read.
- Conocer las opciones -p y -s.
- Almacenar información introducida por el usuario.
- Recuperar los valores mediante la expansión de variables.
- Crear scripts interactivos en Bash.

## 1. Comando read

El comando read es un comando integrado de Bash que permite leer
información desde la entrada estándar.

Durante una ejecución interactiva, espera que el usuario introduzca
datos y presione Enter.

### Sintaxis

    read variable

### Ejemplo

    echo "¿Cual es tu nombre?"
    read name
    echo "Hola, $name"

### Funcionamiento

1. Se muestra una pregunta mediante echo.
2. read espera la entrada del usuario.
3. El valor introducido se almacena en la variable name.
4. Se recupera el valor mediante $name.
5. El script continúa con la siguiente instrucción.

### Ejemplo de ejecución

    ¿Cual es tu nombre?
    Metre
    Hola, Metre

## 2. Opción -p

La opción -p permite mostrar un mensaje o prompt antes de leer
la información introducida por el usuario.

Cuando la entrada proviene de una terminal, el mensaje aparece
sin un salto de línea final.

### Sintaxis

    read -p "Mensaje" variable

### Ejemplo

    read -p "¿Cual es tu edad? " age
    echo "Tu edad es $age"

### Ejemplo de ejecución interactiva

    ¿Cual es tu edad? 34
    Tu edad es 34

Esta opción permite solicitar información sin utilizar un comando
echo independiente para mostrar la pregunta.

## 3. Opción -s

La opción -s significa silent y permite ocultar los caracteres
introducidos por el usuario cuando la entrada proviene de una
terminal.

Resulta útil para solicitar información que no debería visualizarse
mientras se escribe, como una contraseña.

### Sintaxis

    read -s variable

### Ejemplo

    read -s password
    echo "La contraseña es: $password"

El valor introducido se almacena en la variable password.

Durante la escritura interactiva, los caracteres no aparecen
en pantalla.

El script oficial muestra posteriormente el valor almacenado
mediante echo con una finalidad exclusivamente didáctica.

## 4. Comparación de las opciones

| Comando | Descripción |
|---|---|
| read | Lee información y la almacena en una variable. |
| read -p | Muestra un mensaje antes de leer información. |
| read -s | Oculta los caracteres escritos en una terminal. |

## 5. Script personal desarrollado

Durante la clase se creó el archivo read_script.sh utilizando Nano.

El script se almacena permanentemente en el directorio Scripts,
ubicado en la raíz del repositorio.

Archivo: [read_script.sh](../../Scripts/read_script.sh).

### Código

    #!/bin/bash
    echo "¿Cual es tu nombre?"
    read name
    echo "Hola, $name"
    read -p "¿Cual es tu edad? " age
    echo "Tu edad es $age"
    read -s password
    echo "La contraseña es: $password"

### Variables utilizadas

| Variable | Información almacenada |
|---|---|
| name | Nombre introducido por el usuario. |
| age | Edad introducida por el usuario. |
| password | Contraseña ficticia introducida por el usuario. |

El script conserva la lógica del ejemplo oficial de MoureDev.

Se utiliza password como nombre de variable en lugar de pass.

## 6. Ejecución del script

Desde la raíz del repositorio:

    ./Scripts/read_script.sh

También puede ejecutarse desde el directorio Scripts:

    cd Scripts
    ./read_script.sh

El archivo cuenta con permisos de ejecución.

## 7. Validaciones complementarias

### Validación de sintaxis

    bash -n Scripts/read_script.sh

Resultado: sintaxis correcta.

### Verificación de permisos

    stat -c '%a %n' Scripts/read_script.sh

Resultado:

    755 Scripts/read_script.sh

### Verificación funcional automatizada

Se utilizaron datos ficticios mediante una redirección por pipe:

    printf '%s\n' 'Metre' '34' 'demo123' | bash Scripts/read_script.sh

Se verificaron las siguientes líneas de salida:

    Hola, Metre
    Tu edad es 34
    La contraseña es: demo123

Esta comprobación permite validar la lectura, el almacenamiento
y la expansión de las variables.

No sustituye una prueba interactiva de la visualización del prompt
ni del ocultamiento de caracteres en una terminal.

Los comandos de validación corresponden a contenido complementario.

## 8. Consideraciones de seguridad

La opción -s oculta los caracteres durante la escritura interactiva,
pero no cifra la información almacenada.

Mostrar una contraseña mediante echo no es una práctica adecuada
en aplicaciones reales.

El ejemplo se conserva con fines educativos y debe utilizarse
exclusivamente con datos ficticios.

No deben almacenarse credenciales reales dentro de scripts
ni publicarse en repositorios.

Estas consideraciones complementan el contenido oficial.

## 9. Entorno de trabajo

| Herramienta | Configuración |
|---|---|
| Sistema operativo | Windows 11 |
| Subsistema | WSL 2 |
| Distribución | Ubuntu |
| Shell | Bash |
| Terminal | Warp |
| Editor utilizado | Nano 8.7.1 |
| Git | 2.53.0 |
| GitHub CLI | 2.46.0 |

## 10. Material oficial

- Descripción oficial de MoureDev Campus.
- Archivo 39_LECTURA_DATOS.md.
- Script oficial read_script.sh.
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell).
- [Curso oficial](https://campus.mouredev.pro/courses/bash-desde-cero).

## 11. Conclusiones

La lectura de datos permite transformar scripts con valores
predefinidos en programas interactivos.

El comando read permite recibir información y almacenarla
en variables, mientras que las opciones -p y -s permiten
personalizar la interacción con el usuario.

La clase fue completada y el script personal fue conservado
como parte del repositorio de aprendizaje.

## Navegación

- [Clase anterior — Scripting](../Clase_39_Scripting/)
- [Módulo 8 — Scripting](../)
- [Repositorio principal](../../)
