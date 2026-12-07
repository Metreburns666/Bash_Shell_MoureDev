# Clase 31 - Máscara de permisos

## Descripción

La máscara de permisos determina qué permisos deben
eliminarse de los permisos iniciales solicitados al
crear nuevos archivos y directorios.

Actúa como un filtro de seguridad para evitar que
los elementos recién creados tengan permisos más
amplios de los necesarios.

## Comando umask

El comando umask (user file-creation mode mask)
permite consultar y modificar la máscara de permisos
activa.

### Consultar la máscara

```bash
umask
```

Ejemplo de salida:

```text
0022
```

### Modificar la máscara

Sintaxis:

```bash
umask [permisos_octal]
```

Ejemplo oficial:

```bash
umask 022
```

Establece la máscara de permisos en 0022.

## Permisos base predeterminados

| Elemento | Permisos octales | Modo simbólico |
| --- | --- | --- |
| Archivos | 666 | `rw-rw-rw-` |
| Directorios | 777 | `rwxrwxrwx` |

Los archivos comunes no reciben permisos de ejecución
por defecto por razones de seguridad.

Los directorios requieren permisos de ejecución para
permitir su recorrido y acceso.

Estos valores representan los permisos base habituales
solicitados durante la creación de archivos y directorios.

## Anatomía de la máscara

Ejemplo oficial:

```text
0022
```

| Posición | Valor | Descripción |
| --- | --- | --- |
| Notación octal | 0 | Cero inicial de la representación octal. |
| Propietario | 0 | No elimina permisos. |
| Grupo | 2 | Elimina permisos de escritura. |
| Otros | 2 | Elimina permisos de escritura. |

## Equivalencias octales

| Valor | Modo simbólico | Permisos bloqueados |
| --- | --- | --- |
| 0 | `---` | Ninguno. |
| 1 | `--x` | Ejecución. |
| 2 | `-w-` | Escritura. |
| 3 | `-wx` | Escritura y ejecución. |
| 4 | `r--` | Lectura. |
| 5 | `r-x` | Lectura y ejecución. |
| 6 | `rw-` | Lectura y escritura. |
| 7 | `rwx` | Lectura, escritura y ejecución. |

## Cálculo de permisos con máscara

El material oficial explica el cálculo mediante
una resta de los valores octales bloque a bloque.

### Directorios

```text
Permisos base: 777
Máscara:       022
Resultado:     755
```

Permisos resultantes:

```text
rwxr-xr-x
```

### Archivos

```text
Permisos base: 666
Máscara:       022
Resultado:     644
```

Permisos resultantes:

```text
rw-r--r--
```

### Resumen

| Elemento | Base | Máscara | Resultado | Modo simbólico |
| --- | --- | --- | --- | --- |
| Directorio | 777 | 022 | 755 | `rwxr-xr-x` |
| Archivo | 666 | 022 | 644 | `rw-r--r--` |

## Aclaración técnica complementaria

La máscara funciona mediante una operación de
enmascaramiento de bits y no mediante una resta
aritmética convencional.

La operación real es:

```text
permisos solicitados & ~umask
```

La máscara elimina permisos, pero nunca agrega
permisos que no fueron solicitados inicialmente.

Por ejemplo, para un archivo con permisos base 666
y una máscara 033:

- Resta aritmética: 633 (incorrecto).
- Enmascaramiento de bits: 644 (correcto).

La resta utilizada en el ejemplo oficial con la
máscara 022 coincide con el resultado real.

## Alcance de la máscara

- Afecta a los nuevos archivos y directorios.
- No modifica permisos de elementos existentes.
- Los cambios afectan a la sesión actual de la Shell.
- Los procesos hijos heredan la máscara de permisos.
- No modifica automáticamente otras sesiones.

## Persistencia de la máscara

Para establecer una máscara de forma persistente
en sesiones interactivas de Bash, puede incorporarse
el comando al archivo de configuración `~/.bashrc`.

Ejemplo:

```bash
umask 022
```

Esta configuración se aplicará cuando Bash cargue
dicho archivo.

Durante esta clase no se realizaron modificaciones
persistentes en los archivos de configuración.

## Diferencias entre chmod y umask

| Comando | Descripción |
| --- | --- |
| `chmod` | Modifica permisos de archivos y directorios existentes. |
| `umask` | Restringe los permisos iniciales de nuevos elementos. |

## Resumen de comandos

| Comando | Descripción |
| --- | --- |
| `umask` | Consulta la máscara de permisos actual. |
| `umask 022` | Establece la máscara en 0022. |
| `umask NNN` | Establece una máscara octal personalizada. |

## Aplicaciones profesionales

Contextualización complementaria al material oficial:

- Administración de servidores Linux.
- Control de permisos iniciales de aplicaciones Backend.
- Protección de archivos de configuración.
- Gestión de archivos generados por automatizaciones.
- Administración de entornos Cloud y DevOps.
- Aplicación del principio de mínimo privilegio.

## Material oficial

- Descripción de la clase en MoureDev Campus.
- Archivo `30_MASCARA_PERMISOS.md`.
- Clase 31 del curso Bash/Shell desde Cero.

## Resultados

- Comprensión del concepto de máscara de permisos.
- Comprensión del comando umask.
- Identificación de los permisos base habituales.
- Interpretación de la máscara octal 0022.
- Comprensión del cálculo de permisos resultantes.
- Diferenciación entre chmod y umask.
- Comprensión del alcance y persistencia de la máscara.
- Consolidación de los conocimientos de las clases
  28, 29 y 30.
- Formación teórica completada.
- Sin ejercicios complementarios.
- Los comandos se documentan como ejemplos estudiados.
- Sin ejecución práctica confirmada.
- Sin incidencias reportadas.

## Estado

- Fecha de inicio: 07/12/2026.
- Fecha de finalización: 07/12/2026.
- Estado: Completada.
