# Clase 18 - Lectura de archivos

## Descripción

Comandos que permiten visualizar el contenido de archivos
de forma completa, paginada, parcial o en tiempo real.

## Comandos aprendidos

| Comando | Descripción |
| --- | --- |
| `cat archivo` | Muestra todo el contenido. |
| `less archivo` | Visualiza archivos mediante paginación. |
| `more archivo` | Permite una paginación básica. |
| `head archivo` | Muestra las primeras 10 líneas. |
| `head -n 20 archivo` | Muestra las primeras 20 líneas. |
| `tail archivo` | Muestra las últimas 10 líneas. |
| `tail -n 20 archivo` | Muestra las últimas 20 líneas. |
| `tail -f archivo.log` | Monitoriza nuevas líneas en tiempo real. |

## Navegación

- Flechas de dirección.
- Page Up y Page Down.
- Barra espaciadora.
- Scroll.
- Tecla q para salir de less.

## Observaciones del entorno

Durante la práctica con more en Warp y Ubuntu mediante WSL,
las flechas interactuaban con el historial y el autocompletado
de la terminal en lugar de desplazar el contenido.

Fue posible visualizar el archivo y desplazarse mediante
el scroll de la terminal.

Este comportamiento difiere del mostrado por el instructor.
La causa exacta no fue verificada.

## Aplicaciones prácticas

- Lectura de archivos de configuración.
- Previsualización de archivos extensos.
- Monitorización de logs.
- Administración de servidores Linux.

## Contenido complementario

- Ctrl + C permite detener tail -f.
- less ofrece mayor flexibilidad de navegación que more.

## Material oficial

- 17_LECTURA_ARCHIVOS.md
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

Clase finalizada el 03/12/2026.
