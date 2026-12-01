
# Clase 8 — Ruta absoluta y relativa

## Información de la clase

- Curso: Bash/Shell desde Cero — MoureDev.
- Profesor: Brais Moure.
- Módulo: 2 — Primeros pasos.
- Fecha: 01/12/2026.
- Estado: Finalizada.

## Objetivos

- Comprender las rutas absolutas y relativas.
- Identificar la raíz del sistema de archivos.
- Navegar entre directorios utilizando ambos tipos de rutas.
- Comprender la importancia del directorio actual.

## Ruta absoluta

Una ruta absoluta indica la ubicación completa de un archivo
o directorio desde la raíz del sistema de archivos.

Comienza con `/` y no depende del directorio actual.

### Ejemplo

```bash
cd /home/metre/Development/Bash_Shell_MoureDev
```

## Ruta relativa

Una ruta relativa indica la ubicación de un archivo o
directorio tomando como referencia el directorio actual.

No comienza con `/` y depende de nuestra ubicación.

### Ejemplo

```bash
cd Modulo_02_Primeros_Pasos
```

## Diferencias principales

| Característica | Absoluta | Relativa |
|---|---|---|
| Punto de partida | Raíz del sistema | Directorio actual |
| Comienza con `/` | Sí | No |
| Depende de la ubicación actual | No | Sí |
| Longitud habitual | Mayor | Menor |

## Comandos y símbolos utilizados

| Comando | Descripción |
|---|---|
| `cd /` | Accede a la raíz del sistema |
| `cd ~` | Accede al directorio personal |
| `cd ..` | Accede al directorio padre |
| `cd .` | Permanece en el directorio actual |
| `pwd` | Muestra la ruta del directorio actual |

## Práctica realizada

### Acceder a la raíz del sistema

```bash
cd /
pwd
```

### Navegar mediante una ruta absoluta

```bash
cd /home/metre/Development/Bash_Shell_MoureDev
pwd
```

### Navegar mediante una ruta relativa

```bash
cd Modulo_02_Primeros_Pasos
pwd
```

### Regresar a la raíz del repositorio

```bash
cd ..
pwd
git status
```

## Errores encontrados durante la práctica

Al intentar acceder al directorio del módulo mediante una
ruta relativa desde la raíz del sistema, Bash devolvió:

```text
No such file or directory
```

Esto ocurrió porque el directorio buscado no se encontraba
dentro de la ubicación actual.

También se comprobó que ejecutar `cd ..` desde `/`
no permite subir más niveles.

Finalmente, se verificó que `git status` requiere estar
dentro de un repositorio Git.

## Conclusiones

Las rutas absolutas permiten acceder a una ubicación
independientemente del directorio actual.

Las rutas relativas permiten navegar de manera más breve
cuando conocemos nuestra ubicación dentro del sistema.

Estos conocimientos son fundamentales para trabajar con
Linux, servidores, desarrollo Backend y automatización.

## Recursos oficiales

- [Curso Bash/Shell — MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)
