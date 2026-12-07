# Clase 30 - Modificación de permisos

## Descripción

La modificación de permisos permite cambiar los derechos
de acceso de archivos y directorios en sistemas Unix/Linux.

Estos permisos determinan quién puede leer, escribir
o ejecutar un archivo.

El comando principal para esta tarea es `chmod`.

## Comando chmod

El comando chmod (change mode) permite modificar
los permisos mediante dos métodos:

- Modo simbólico.
- Modo octal.

## Modo simbólico

Utiliza letras y operadores para agregar, eliminar
o establecer permisos.

### Sintaxis

```bash
chmod [tipo_usuario][operador][permiso] archivo
```

### Categorías de usuarios

| Símbolo | Descripción |
| --- | --- |
| `u` | Usuario propietario. |
| `g` | Grupo. |
| `o` | Otros usuarios. |
| `a` | Todos los usuarios. |

### Operadores

| Operador | Descripción |
| --- | --- |
| `+` | Agrega permisos. |
| `-` | Elimina permisos. |
| `=` | Establece exactamente los permisos indicados. |

### Tipos de permisos

| Símbolo | Permiso | Valor octal |
| --- | --- | --- |
| `r` | Lectura | 4 |
| `w` | Escritura | 2 |
| `x` | Ejecución | 1 |

### Ejemplos oficiales

```bash
chmod u+x archivo.txt
chmod u-x archivo.txt
```

- `chmod u+x`: otorga permisos de ejecución al propietario.
- `chmod u-x`: elimina permisos de ejecución al propietario.

Los demás permisos permanecen sin modificaciones.

## Modo octal

Utiliza valores numéricos para establecer los permisos
del propietario, grupo y otros usuarios.

### Sintaxis

```bash
chmod [permisos_octal] archivo
```

### Equivalencias

| Valor octal | Modo simbólico | Permisos |
| --- | --- | --- |
| 0 | `---` | Ninguno. |
| 1 | `--x` | Ejecución. |
| 2 | `-w-` | Escritura. |
| 3 | `-wx` | Escritura y ejecución. |
| 4 | `r--` | Lectura. |
| 5 | `r-x` | Lectura y ejecución. |
| 6 | `rw-` | Lectura y escritura. |
| 7 | `rwx` | Lectura, escritura y ejecución. |

### Ejemplos oficiales

```bash
chmod 753 archivo.txt
chmod 642 archivo.txt
```

| Permiso octal | Propietario | Grupo | Otros |
| --- | --- | --- | --- |
| 753 | `rwx` | `r-x` | `-wx` |
| 642 | `rw-` | `r--` | `-w-` |

## Diferencias entre ambos métodos

- El modo simbólico permite realizar cambios incrementales
  sobre permisos específicos.
- El modo octal permite establecer simultáneamente los
  permisos básicos de las tres categorías de usuarios.
- Ambos métodos permiten administrar los permisos
  de archivos y directorios.

## Cambiar propietario y grupo

El material oficial también introduce el comando `chown`
(change owner).

Permite modificar el propietario y el grupo asociados
a un archivo o directorio.

### Cambiar propietario

```bash
chown usuario archivo.txt
```

### Cambiar propietario y grupo

```bash
chown usuario:grupo archivo.txt
```

La ejecución efectiva de estos cambios depende de los
privilegios del usuario.

## Resumen de comandos

| Comando | Descripción |
| --- | --- |
| `chmod u+x archivo` | Agrega ejecución al propietario. |
| `chmod u-x archivo` | Elimina ejecución al propietario. |
| `chmod 753 archivo` | Establece permisos octales 753. |
| `chmod 642 archivo` | Establece permisos octales 642. |
| `chown usuario archivo` | Cambia el propietario. |
| `chown usuario:grupo archivo` | Cambia propietario y grupo. |

## Aplicaciones profesionales

Contextualización complementaria al material oficial:

- Administración de servidores Linux.
- Gestión de permisos de aplicaciones Backend.
- Protección de archivos de configuración.
- Configuración de permisos de ejecución de scripts.
- Administración de entornos Cloud y DevOps.

## Material oficial

- Descripción de la clase en MoureDev Campus.
- Archivo `29_MODIFICACION_PERMISOS.md`.
- Clase 30 del curso Bash/Shell desde Cero.

## Resultados

- Comprensión de la modificación de permisos.
- Comprensión del comando chmod.
- Identificación de categorías de usuarios y operadores.
- Comprensión del modo simbólico y octal.
- Revisión del comando chown incluido en el material oficial.
- Consolidación de los conocimientos de las clases 28 y 29.
- Formación teórica completada.
- Sin ejercicios complementarios.
- Los comandos se documentan como ejemplos estudiados.

## Estado

- Fecha de inicio: 07/12/2026.
- Fecha de finalización: 07/12/2026.
- Estado: Completada.
