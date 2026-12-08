# Clase 37 - Alias

## Descripción

Un alias en Bash es un atajo o nombre alternativo
que permite ejecutar un comando o una secuencia
de comandos utilizando un nombre más corto.

Los alias permiten simplificar comandos largos,
difíciles de recordar o utilizados frecuentemente.

## Objetivos

- Comprender el concepto de alias.
- Crear alias de comandos.
- Utilizar alias desde la terminal.
- Eliminar alias.
- Diferenciar alias temporales y permanentes.

## Contenido oficial

### Crear un alias

La sintaxis general es:

    alias atajo=comando

Cuando el comando contiene espacios, debe
encerrarse entre comillas.

Ejemplo:

    alias ll='ls -l'

Elementos de la definición:

- alias: comando interno de Bash.
- ll: nombre del atajo.
- =: operador de asignación.
- 'ls -l': comando asociado.

No deben colocarse espacios alrededor del
signo igual.

### Utilizar un alias

Una vez definido el alias:

    ll

Bash expande el alias antes de ejecutar
el comando correspondiente.

En este ejemplo, equivale a ejecutar:

    ls -l

### Eliminar un alias

    unalias ll

Elimina el alias de la sesión actual de Bash.

No elimina ni modifica el comando original.

### Persistencia de los alias

Los alias definidos directamente en la terminal
son temporales y se pierden al finalizar
la sesión de Bash.

Para hacerlos permanentes, deben incorporarse
a un archivo de configuración que Bash cargue
al iniciar una nueva sesión.

## Contenido complementario

### Consultar los alias existentes

    alias

Muestra todos los alias definidos en la sesión.

Para consultar un alias específico:

    alias ll

### Archivo de configuración de Bash

Los alias permanentes pueden definirse en:

    ~/.bashrc

Para editar este archivo:

    nano ~/.bashrc

Ejemplo de definición:

    alias ll='ls -l'

Para recargar la configuración:

    source ~/.bashrc

Esto permite cargar las definiciones sin
necesidad de cerrar la terminal.

### Archivo específico de alias

Ubuntu también puede utilizar:

    ~/.bash_aliases

Este archivo debe ser cargado desde ~/.bashrc
para que sus definiciones estén disponibles.

### Ejemplos de alias útiles

    alias ll='ls -l'
    alias la='ls -la'
    alias gs='git status'
    alias gl='git log --oneline'
    alias c='clear'
    alias dev='cd ~/Development'
    alias bashrepo='cd ~/Development/Bash_Shell_MoureDev'

Estos ejemplos son ilustrativos y no representan
configuraciones realizadas durante la clase.

### Evitar la expansión de un alias

Mediante una barra invertida:

    \ls

Mediante el comando interno command:

    command ls

Ambas alternativas permiten evitar la expansión
de un alias llamado ls.

## Resumen de comandos

| Comando | Descripción |
|---|---|
| `alias` | Listar los alias existentes. |
| `alias ll='ls -l'` | Crear un alias. |
| `alias ll` | Consultar un alias específico. |
| `unalias ll` | Eliminar un alias. |
| `nano ~/.bashrc` | Editar la configuración de Bash. |
| `source ~/.bashrc` | Recargar la configuración. |
| `\ls` | Evitar la expansión del alias ls. |
| `command ls` | Ejecutar ls sin expandir su alias. |

## Precauciones y buenas prácticas

- Comprobar los alias existentes antes de crear otros.
- Evitar sobrescribir alias preconfigurados.
- Utilizar nombres cortos y descriptivos.
- Recordar que los alias distinguen mayúsculas y minúsculas.
- Evitar ocultar comandos importantes del sistema.
- Recordar que unalias no modifica los archivos de configuración.
- Utilizar alias principalmente en sesiones interactivas.
- Revisar los archivos de configuración antes de modificarlos.

## Aplicaciones profesionales

Los alias permiten agilizar tareas habituales
en entornos de desarrollo de software,
Backend, Linux, Cloud y DevOps.

Algunas aplicaciones son:

- Simplificar comandos de Git.
- Acceder rápidamente a directorios de trabajo.
- Reducir la escritura repetitiva.
- Personalizar el entorno de desarrollo.
- Mejorar la productividad en la terminal.

## Registro de aprendizaje

- Clase oficial completada.
- Material oficial estudiado.
- Conceptos complementarios revisados.
- No se registraron resultados específicos de prácticas.
- No se confirmaron modificaciones de archivos de configuración.
- No se realizaron evaluaciones complementarias.

## Recursos oficiales

- [Curso oficial de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)
- Archivo oficial: 36_ALIAS.md.

## Estado

- Módulo: 7 - Procesos y Alias.
- Clase general: 37.
- Fecha de finalización: 08/12/2026.
- Estado: Completada.
