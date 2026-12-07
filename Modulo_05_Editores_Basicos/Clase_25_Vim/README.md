# Clase 25 - Vim

## Descripción

Vim (Vi IMproved) es un editor de texto para terminal,
potente, avanzado y altamente personalizable.

A diferencia de Nano, Vim utiliza diferentes modos
de trabajo para separar la escritura de texto,
la navegación y la ejecución de comandos.

Presenta una curva de aprendizaje más pronunciada,
pero permite editar archivos de manera eficiente.

## Entorno de trabajo

- Windows 11.
- WSL 2 con Ubuntu.
- Bash.
- Warp.
- Vim 9.1.
- Variante Huge version without GUI.
- Fecha de compilación: 24/08/2026.

Vim ya estaba instalado y operativo.
No fue necesario realizar una instalación adicional.

## Verificación de la versión

```bash
vim --version | head -n 5
```

Versión verificada: Vim 9.1.

## Comandos básicos

| Comando | Descripción |
| --- | --- |
| `vim` | Abre el editor. |
| `vim archivo.txt` | Abre un archivo existente o permite editar uno nuevo. |
| `vim --version` | Consulta la versión instalada. |

Un archivo nuevo se crea efectivamente en el sistema
de archivos cuando se guarda desde el editor.

## Modos de Vim

| Modo | Descripción |
| --- | --- |
| Normal | Permite navegar y ejecutar acciones sobre el texto. |
| Inserción | Permite escribir y modificar texto. |
| Comando | Permite introducir comandos especiales desde el modo Normal. |
| Visual | Permite seleccionar texto. |

El material Markdown oficial desarrolla los modos
Normal, Inserción y Comando.

La descripción del campus también menciona el modo Visual,
sin desarrollar sus atajos en esta documentación.

## Cambio de modo

| Tecla | Descripción |
| --- | --- |
| `i` | Entra en modo Inserción desde el modo Normal. |
| `Esc` | Regresa al modo Normal desde el modo Inserción. |

## Navegación

| Tecla | Dirección |
| --- | --- |
| `h` | Izquierda. |
| `j` | Abajo. |
| `k` | Arriba. |
| `l` | Derecha. |
| Flechas | Desplazamiento mediante las teclas de dirección. |

## Guardado y salida

| Comando | Descripción |
| --- | --- |
| `:q` | Sale del editor si no existen cambios pendientes. |
| `:wq` | Guarda los cambios y sale del editor. |
| `:q!` | Sale descartando los cambios no guardados. |

Los comandos se introducen desde el modo Normal
y se ejecutan presionando Enter.

Como contenido complementario, se incorporó:

| Comando | Descripción |
| --- | --- |
| `:w` | Guarda los cambios sin salir del editor. |

## Edición de texto

| Comando | Descripción |
| --- | --- |
| `dd` | Elimina la línea actual. |
| `yy` | Copia la línea actual. |
| `p` | Pega el contenido copiado o eliminado. |
| `u` | Deshace una acción. |

Estos comandos se ejecutan desde el modo Normal.

Cuando se copia una línea completa mediante `yy`,
el comando `p` permite pegarla debajo de la línea actual.

## Búsqueda de texto

```text
/palabra
```

Permite buscar una palabra o patrón dentro del archivo.

La búsqueda se introduce desde el modo Normal
y se ejecuta presionando Enter.

## Diferencias entre Nano y Vim

| Característica | Nano | Vim |
| --- | --- | --- |
| Escritura | Directa. | Mediante el modo Inserción. |
| Funcionamiento | Atajos de teclado. | Modos y comandos. |
| Curva de aprendizaje | Más sencilla. | Más pronunciada. |
| Personalización | Disponible. | Amplia. |
| Entorno | Terminal. | Terminal en la variante utilizada. |

## Prácticas realizadas

Durante la clase se practicaron las siguientes operaciones:

- Apertura del editor.
- Creación de archivos.
- Apertura de archivos existentes.
- Escritura y edición de texto.
- Guardado de archivos.
- Salida del editor.
- Salida descartando cambios.
- Copia y pegado de líneas.
- Eliminación de líneas.
- Deshacer acciones.
- Búsqueda de palabras.

También se realizó una práctica complementaria de creación,
escritura y guardado de un archivo mediante Vim.

El contenido guardado se verificó mediante `cat`.

No se realizó una evaluación formal de conocimientos.
Los ejercicios del módulo se reservan para la Clase 27.

## Entorno seguro de prácticas

Se creó un directorio independiente del repositorio:

```bash
mkdir -p ~/Practicas_Bash/Clase_25_Vim
cd ~/Practicas_Bash/Clase_25_Vim
```

Esto permite practicar sin modificar accidentalmente
los archivos de documentación del curso.

## Incidencias y aprendizaje complementario

### Cambios pendientes de guardar

Durante la práctica aparecieron los errores E37 y E162,
relacionados con modificaciones pendientes de guardar.

Se estudiaron las siguientes alternativas:

- `:wq`: guardar y salir.
- `:q!`: salir descartando cambios.

### Archivos de intercambio

Vim puede generar archivos temporales de intercambio
para facilitar la recuperación de información.

Algunas extensiones habituales son:

- `.swp`
- `.swo`
- `.swn`

Durante la práctica se detectó el archivo:

```text
.archivo.txt.swo
```

Este archivo permanecía en el repositorio después
de eliminar el archivo de texto utilizado en la clase.

### Sesiones suspendidas

Se comprobó la existencia de dos procesos de Vim:

```bash
pgrep -a vim
```

Se consultó el estado de ambos procesos:

```bash
ps -o pid,ppid,stat,tty,cmd -p 7622,8196
```

La columna STAT mostraba el valor `Tl`:

- `T`: proceso detenido.
- `l`: proceso con múltiples hilos.

Mediante el siguiente comando se confirmó que ambos
trabajos estaban suspendidos:

```bash
jobs -l
```

Se recuperaron individualmente mediante:

```bash
fg %1
```

```bash
fg %2
```

Cada sesión se cerró correctamente utilizando `:q!`.

El archivo de intercambio desapareció automáticamente
al cerrar las sesiones.

No fue necesario finalizar procesos a la fuerza
ni eliminar manualmente el archivo de intercambio.

La causa exacta de la suspensión no fue confirmada.

### Verificación final de la incidencia

```bash
jobs -l
pgrep -a vim
git status
```

Resultados verificados:

- Sin trabajos suspendidos.
- Sin procesos de Vim detectados.
- Sin archivos temporales pendientes en el repositorio.
- Rama main sincronizada con origin/main.
- Árbol de trabajo limpio.

## Comandos complementarios

| Comando o atajo | Descripción |
| --- | --- |
| `Ctrl + Z` | Suspende el trabajo en primer plano. |
| `jobs -l` | Lista los trabajos de Bash con sus PID. |
| `fg %1` | Recupera el trabajo número 1 en primer plano. |
| `pgrep -a vim` | Busca procesos de Vim y muestra sus comandos. |
| `ps -p PID` | Consulta información de un proceso específico. |
| `ps -o` | Personaliza las columnas de información de procesos. |
| `rm -i archivo` | Solicita confirmación antes de eliminar un archivo. |

Estos contenidos corresponden a aprendizaje complementario
surgido durante la resolución de incidencias.

## Aplicaciones profesionales

- Edición de scripts Bash.
- Edición de archivos de configuración.
- Administración de servidores Linux.
- Trabajo mediante conexiones SSH.
- Desarrollo Backend.
- Infraestructura Cloud.
- Automatización y DevOps.

## Material oficial

- [Vim](https://www.vim.org/)
- [Repositorio oficial de MoureDev](https://github.com/mouredev/hello-bash-shell)
- [Curso Bash desde Cero](https://campus.mouredev.pro/courses/bash-desde-cero)
- Archivo oficial: `24_VIM.md`.

## Estado de la clase

- Fecha de inicio: 07/12/2026.
- Fecha de finalización del contenido: 07/12/2026.
- Material oficial revisado.
- Clase audiovisual completada.
- Entorno de trabajo verificado.
- Prácticas realizadas.
- Incidencias resueltas.
- Evaluación formal: reservada para la clase de ejercicios.

**Estado: contenido finalizado.**
