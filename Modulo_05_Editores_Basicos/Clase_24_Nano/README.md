# Clase 24 - Nano

## Descripción

GNU Nano es un editor de texto para terminal,
caracterizado por su simplicidad y facilidad de uso.

Permite crear, leer y modificar archivos directamente
desde la terminal sin utilizar una interfaz gráfica.

## Entorno de trabajo

- Windows 11.
- WSL 2 con Ubuntu.
- Bash.
- Warp.
- GNU Nano 8.7.1.
- Soporte UTF-8 habilitado.

Nano ya estaba instalado, por lo que no fue necesario
realizar ninguna instalación adicional.

## Comandos básicos

| Comando | Descripción |
| --- | --- |
| `nano archivo.txt` | Abre un archivo o permite crear uno nuevo. |
| `nano --version` | Consulta la versión instalada. |

Un archivo nuevo se escribe en disco al guardar los cambios.

## Atajos del material oficial

| Atajo | Descripción |
| --- | --- |
| Ctrl + O | Guardar cambios y confirmar con Enter. |
| Ctrl + X | Salir del editor. |
| Ctrl + G | Consultar la ayuda. |
| Ctrl + W | Buscar texto según el material oficial. |
| Ctrl + K | Cortar una línea. |
| Ctrl + U | Pegar el contenido cortado. |
| Flechas | Desplazarse por el texto. |

## Atajos observados en GNU Nano 8.7.1

En nuestro entorno, la interfaz muestra los siguientes
atajos adicionales o diferentes del material oficial.

| Atajo | Descripción |
| --- | --- |
| Ctrl + F | Buscar texto hacia adelante. |
| Ctrl + B | Buscar texto hacia atrás. |
| Ctrl + R | Leer e insertar otro archivo. |
| Ctrl + \ | Reemplazar texto. |
| Ctrl + T | Ejecutar un comando. |
| Ctrl + J | Justificar texto. |
| Ctrl + C | Consultar la posición del cursor. |
| Ctrl + / | Ir a una línea específica. |
| Alt + U | Deshacer. |
| Alt + E | Rehacer. |
| Alt + A | Marcar texto. |
| Alt + 6 | Copiar texto. |
| Alt + ] | Ir al delimitador correspondiente. |
| Alt + B | Buscar la coincidencia anterior. |
| Alt + F | Buscar la coincidencia siguiente. |

## Interpretación de los símbolos

- `^` representa la tecla Ctrl.
- `M-` representa la tecla Meta, habitualmente Alt.

Los atajos disponibles pueden variar según la versión
y la configuración del editor.

## Prácticas realizadas

- Verificación de la versión instalada.
- Creación de un archivo de texto.
- Escritura y navegación dentro del editor.
- Guardado y salida.
- Reapertura y modificación del archivo.
- Búsqueda de texto.
- Corte, copia y pegado.
- Consulta de la ayuda integrada.

### Integración con comandos anteriores

```bash
nano archivo.txt
wc archivo.txt
grep "amo" archivo.txt
cat archivo.txt
nano --version
```

Se combinaron las funciones de edición de Nano con
los comandos de lectura, búsqueda y recuento
aprendidos en módulos anteriores.

## Incidencias y soluciones

### Acceso a la ayuda integrada

El atajo Ctrl + G no funcionó en nuestro entorno.

Se verificó correctamente la siguiente alternativa:

```text
Esc → Esc → G
```

La causa del inconveniente no fue confirmada.

Como alternativas complementarias para consultar
documentación desde la terminal se mencionaron:

```bash
nano --help
man nano
```

### Acceso a la página oficial

Se experimentaron problemas de acceso a la página
oficial de Nano.

No se confirmó si el inconveniente estaba relacionado
con el proveedor de Internet.

La ayuda integrada permitió continuar con la práctica.

## Aprendizaje complementario de Git

Durante las prácticas se produjeron dos modificaciones
accidentales en el entorno del repositorio.

### Modificación accidental del README principal

Se eliminó una línea vacía del README principal.

Se inspeccionaron las diferencias antes de restaurarlo:

```bash
git diff README.md
git restore README.md
git status
```

### Incorporación accidental de un archivo al staging

Se añadió accidentalmente el archivo de prácticas
al Staging Area.

Se retiró del staging sin eliminar su contenido:

```bash
git restore --staged archivo.txt
git status
```

### Resumen de comandos complementarios

| Comando | Descripción |
| --- | --- |
| `git diff archivo` | Consulta cambios locales no preparados. |
| `git restore archivo` | Restaura el archivo desde el staging. |
| `git restore --staged archivo` | Retira cambios del staging restaurando el índice desde HEAD por defecto. |
| `git status` | Consulta el estado del repositorio. |

Antes de utilizar git restore es importante verificar
los cambios, ya que puede descartar modificaciones locales.

Ambas incidencias fueron resueltas correctamente.

## Buenas prácticas

- Realizar ejercicios fuera del repositorio.
- Utilizar el directorio personal ~/Practicas_Bash.
- Evitar modificar archivos reales de configuración.
- Verificar los cambios antes de restaurar archivos.
- Comprobar el estado del repositorio después de las prácticas.
- No publicar archivos temporales ni información personal.

## Aplicaciones profesionales

- Edición de archivos de configuración en Linux.
- Administración de servidores remotos.
- Configuración de aplicaciones Backend.
- Edición de scripts Bash.
- Administración de infraestructura Cloud.
- Automatización y tareas de DevOps.

## Evaluación práctica

- Actividades completadas: 8/8.
- Progreso práctico: 100 %.
- Evaluación guiada basada en prácticas informadas
  y capturas del entorno de trabajo.
- No corresponde a un examen oficial de MoureDev.

## Material oficial

- Archivo: 23_NANO.md.
- Curso: Bash/Shell desde cero de MoureDev.
- Repositorio: https://github.com/mouredev/hello-bash-shell
- Página oficial de Nano: https://www.nano-editor.org/

## Estado

- Inicio: 04/12/2026.
- Finalización académica: 07/12/2026.
- Estado: Finalizada.
