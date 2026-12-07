# Módulo 5 - Editores básicos

## Descripción

Introducción a los editores de texto que permiten
crear y modificar archivos desde la terminal.

El módulo aborda Nano, Vim y una introducción
conceptual a Neovim y Emacs.

## Objetivos

- Comprender la utilidad de los editores de terminal.
- Crear y modificar archivos de texto.
- Guardar y descartar cambios.
- Buscar, copiar, cortar y pegar contenido.
- Comprender los modos de trabajo de Vim.
- Conocer alternativas de edición avanzadas.

## Clases

| Clase | Contenido | Estado |
| --- | --- | --- |
| 23 | [Editores básicos](Clase_23_Editores_Basicos/) | Completada |
| 24 | [Nano](Clase_24_Nano/) | Completada |
| 25 | [Vim](Clase_25_Vim/) | Completada |
| 26 | [Otros editores](Clase_26_Otros_Editores/) | Completada |
| 27 | [Ejercicios: Editores básicos](Clase_27_Ejercicios_Editores_Basicos/) | Completada |

## Herramientas utilizadas

| Herramienta | Versión |
| --- | --- |
| GNU Nano | 8.7.1 |
| Vim | 9.1 |
| Bash | Shell de trabajo |
| Ubuntu | WSL 2 |
| Warp | Terminal |

Neovim y Emacs fueron estudiados conceptualmente.
No se instalaron ni se verificaron sus versiones.

## Conocimientos adquiridos

### Nano

| Comando o atajo | Descripción |
| --- | --- |
| `nano archivo.txt` | Abre o permite crear un archivo. |
| `nano --version` | Consulta la versión instalada. |
| Ctrl + O | Guarda el archivo. |
| Ctrl + X | Sale del editor. |
| Ctrl + G | Muestra la ayuda. |
| Ctrl + W | Búsqueda según el material oficial. |
| Ctrl + F | Búsqueda según la interfaz instalada. |
| Ctrl + K | Corta una línea o selección. |
| Ctrl + U | Pega contenido. |
| Alt + 6 | Copia una línea o selección. |

### Vim

| Comando o tecla | Descripción |
| --- | --- |
| `vim archivo.txt` | Abre o permite crear un archivo. |
| `vim --version` | Consulta la versión instalada. |
| `i` | Entra en modo Inserción. |
| `Esc` | Regresa al modo Normal. |
| `h` | Desplaza el cursor a la izquierda. |
| `j` | Desplaza el cursor hacia abajo. |
| `k` | Desplaza el cursor hacia arriba. |
| `l` | Desplaza el cursor a la derecha. |
| `:w` | Guarda los cambios. |
| `:q` | Sale del editor si no hay cambios pendientes. |
| `:wq` | Guarda los cambios y sale. |
| `:q!` | Sale sin guardar los cambios. |
| `yy` | Copia una línea. |
| `p` | Pega una línea copiada debajo de la actual. |
| `dd` | Elimina una línea. |
| `u` | Deshace el último cambio. |
| `/texto` | Busca texto dentro del archivo. |

### Otros editores

- Neovim: fork de Vim orientado a la extensibilidad
  y modernización de su arquitectura.
- Emacs: entorno de edición altamente programable
  y personalizable.

## Evaluación

| Indicador | Resultado |
| --- | --- |
| Clases completadas | 5/5 |
| Ejercicios resueltos | 10/10 |
| Evaluación mixta | 100/100 |
| Ejercicios prácticos con evidencia | 6/6 |
| Ejercicios conceptuales | 4/4 |
| Precisión al primer intento | 100% |
| Errores registrados | 0 |
| Test oficial | 10/10 |
| Resultado del test | 100% |
| Estado | Aprobado |

## Aplicaciones profesionales

- Edición de scripts Bash.
- Edición de archivos de configuración.
- Administración de servidores Linux.
- Desarrollo Backend.
- Entornos Cloud y DevOps.
- Trabajo remoto mediante terminal.

## Fechas y progreso

- Inicio: 03/12/2026.
- Finalización: 07/12/2026.
- Progreso: 100%.
- Estado: Finalizado.

## Recursos oficiales

- [Curso de MoureDev](https://campus.mouredev.pro/courses/bash-desde-cero).
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell).
