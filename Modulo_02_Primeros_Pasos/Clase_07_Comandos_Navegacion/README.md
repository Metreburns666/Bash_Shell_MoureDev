# Clase 7 — Comandos de navegación

## Módulo 2 — Primeros pasos

- Curso: Bash/Shell desde Cero — MoureDev.
- Profesor: Brais Moure.
- Fecha: 01/12/2026.
- Estado: Finalizada.

## Objetivo

Aprender a navegar por el sistema de archivos utilizando
los comandos de Bash.

## Comandos aprendidos

| Comando | Descripción |
|---|---|
| `cd directorio` | Ingresa en el directorio indicado. |
| `cd dir1/dir2/dir3` | Desciende varios niveles. |
| `cd ..` | Sube un nivel. |
| `cd ../..` | Sube dos niveles. |
| `cd ../../../../` | Sube cuatro niveles. |
| `cd .` | Hace referencia al directorio actual. |
| `cd ~` | Regresa al directorio personal del usuario. |
| `TAB` | Permite autocompletar comandos y rutas. |

## Símbolos importantes

- `.`: directorio actual.
- `..`: directorio padre.
- `~`: directorio personal (home).
- `/`: raíz del sistema al inicio de una ruta y separador de directorios.

## Práctica realizada

```bash
cd ~
ls
cd Development/
ls
la
cd Bash_Shell_MoureDev/
ls
la
```

También podemos acceder directamente al proyecto:

```bash
cd ~/Development/Bash_Shell_MoureDev/
```

## Atajos de teclado

En mi distribución de teclado de Windows:

- `AltGr + +`: escribe la virgulilla (`~`).
- `TAB`: autocompletado de comandos y rutas.

## Aplicaciones prácticas

- Navegación por sistemas Linux.
- Administración de servidores.
- Acceso a proyectos Backend.
- Trabajo con instancias de AWS.
- Automatización mediante Bash.

## Recursos oficiales

- [Curso de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero)
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell)

## Conclusión

Se comprendió el funcionamiento del comando `cd` y
la navegación entre directorios mediante Bash en Ubuntu,
utilizando WSL y Warp.
