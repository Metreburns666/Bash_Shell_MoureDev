# Clase 29 - Anatomía de los permisos

## Descripción

La anatomía de los permisos en Unix/Linux permite
interpretar los derechos de acceso asociados a
archivos y directorios.

Esta información determina qué acciones puede realizar
el propietario, el grupo y otros usuarios.

## Modo simbólico

Los permisos se representan mediante una cadena
de 10 caracteres.

```bash
-rwxrwxrwx
```

Esta cadena se divide en cuatro bloques:

```text
[-][rwx][rwx][rwx]
```

| Bloque | Posiciones | Descripción |
| --- | --- | --- |
| `-` | 1 | Tipo de archivo. |
| `rwx` | 2, 3 y 4 | Permisos del propietario. |
| `rwx` | 5, 6 y 7 | Permisos del grupo. |
| `rwx` | 8, 9 y 10 | Permisos de otros usuarios. |

Cada bloque de permisos conserva el mismo orden:

- `r`: lectura.
- `w`: escritura.
- `x`: ejecución.
- `-`: ausencia del permiso correspondiente.

## Ejemplos de interpretación

| Representación | Descripción |
| --- | --- |
| `rwx` | Lectura, escritura y ejecución. |
| `rw-` | Lectura y escritura. |
| `r-x` | Lectura y ejecución. |
| `r--` | Únicamente lectura. |
| `---` | Ningún permiso. |

## Modo octal

El modo octal representa los permisos mediante
tres dígitos, correspondientes al propietario,
al grupo y a otros usuarios.

Cada dígito se obtiene sumando los valores de
los permisos concedidos.

- Lectura: 4.
- Escritura: 2.
- Ejecución: 1.

| Octal | Simbólico | Cálculo | Permisos |
| --- | --- | --- | --- |
| 7 | `rwx` | 4 + 2 + 1 | Lectura, escritura y ejecución. |
| 6 | `rw-` | 4 + 2 | Lectura y escritura. |
| 5 | `r-x` | 4 + 1 | Lectura y ejecución. |
| 4 | `r--` | 4 | Lectura. |
| 3 | `-wx` | 2 + 1 | Escritura y ejecución. |
| 2 | `-w-` | 2 | Escritura. |
| 1 | `--x` | 1 | Ejecución. |
| 0 | `---` | 0 | Ningún permiso. |

El valor 0 se incorpora como aclaración complementaria
al material oficial.

## Ejemplos de representación octal

### Permisos 777

```text
rwxrwxrwx
```

- Propietario: lectura, escritura y ejecución.
- Grupo: lectura, escritura y ejecución.
- Otros: lectura, escritura y ejecución.

### Permisos 764

```text
rwxrw-r--
```

- Propietario: lectura, escritura y ejecución.
- Grupo: lectura y escritura.
- Otros: únicamente lectura.

## Tipos de archivos

El primer carácter de la representación simbólica
identifica el tipo de archivo.

| Carácter | Tipo |
| --- | --- |
| `-` | Archivo regular. |
| `d` | Directorio. |
| `l` | Enlace simbólico. |
| `b` | Dispositivo de bloque. |
| `c` | Dispositivo de carácter. |
| `s` | Socket. |
| `p` | Pipe. |

## Relación con la clase anterior

Los comandos estudiados anteriormente permiten
visualizar e interpretar los permisos.

```bash
ls -l README.md
ls -ld Modulo_05_Editores_Basicos
```

Se recuperaron como referencia los resultados
verificados durante la Clase 28.

### Archivo regular

```text
-rw-r--r--
```

- Tipo: archivo regular.
- Propietario: lectura y escritura.
- Grupo: lectura.
- Otros: lectura.
- Representación octal: 644.

### Directorio

```text
drwxr-xr-x
```

- Tipo: directorio.
- Propietario: lectura, escritura y ejecución.
- Grupo: lectura y ejecución.
- Otros: lectura y ejecución.
- Representación octal: 755.

## Aplicaciones profesionales

- Interpretación de permisos en servidores Linux.
- Identificación de permisos de archivos de configuración.
- Diagnóstico inicial de problemas de acceso.
- Administración de aplicaciones Backend.
- Gestión de entornos Cloud y DevOps.

## Material oficial

- Descripción de la clase en MoureDev Campus.
- Archivo oficial: `28_ANATOMIA_PERMISOS.md`.
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell).
- [Curso oficial](https://campus.mouredev.pro/courses/bash-desde-cero).

## Registro de aprendizaje

- Fecha de inicio: 07/12/2026.
- Fecha de finalización: 07/12/2026.
- Material oficial revisado.
- Contenido teórico completado.
- No se realizaron ejercicios adicionales.
- No se crearon archivos temporales de práctica.
- No se modificaron permisos, usuarios ni grupos.
- No se utilizaron privilegios de superusuario.
- Incidencias técnicas: ninguna.
- Estado: completada.
