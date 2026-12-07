# Clase 28 - Tipos de permiso y usuarios

## Descripción

En Unix/Linux, los archivos y directorios cuentan con
un sistema de permisos que permite controlar quién
puede acceder a ellos y qué acciones puede realizar.

Los permisos se asignan según diferentes categorías
de usuarios.

## Tipos de permisos

| Permiso | Modo simbólico | Modo octal |
| --- | --- | --- |
| Lectura | `r` | `4` |
| Escritura | `w` | `2` |
| Ejecución | `x` | `1` |

Estos permisos pueden combinarse para controlar
el acceso a archivos y directorios.

## Tipos de usuarios

| Símbolo | Nombre | Descripción |
| --- | --- | --- |
| `u` | User | Usuario propietario. |
| `g` | Group | Grupo asociado al archivo. |
| `o` | Others | Otros usuarios del sistema. |
| `a` | All | Todas las categorías anteriores. |

## Visualización de permisos

| Comando | Descripción |
| --- | --- |
| `ls -l nombre_archivo` | Visualiza información detallada de un archivo, incluidos sus permisos. |
| `ls -ld nombre_directorio` | Visualiza información detallada del propio directorio, incluidos sus permisos. |

## Entorno de trabajo

- Windows 11.
- WSL 2 con Ubuntu.
- Bash.
- Warp.

## Práctica realizada

Se utilizaron archivos y directorios existentes
del repositorio mediante comandos de solo lectura.

### Visualización de permisos de un archivo

```bash
ls -l README.md
```

Resultado:

```text
-rw-r--r-- 1 metre metre 4717 Dec  7 15:15 README.md
```

### Visualización de permisos de un directorio

```bash
ls -ld Modulo_05_Editores_Basicos
```

Resultado:

```text
drwxr-xr-x 7 metre metre 4096 Dec  7 15:15 Modulo_05_Editores_Basicos
```

Ambos comandos se ejecutaron correctamente.

El usuario propietario y el grupo identificados
en ambos resultados fueron `metre`.

## Aplicaciones profesionales

Contenido complementario:

- Control de acceso a archivos de configuración.
- Protección de archivos de aplicaciones Backend.
- Administración de servidores Linux.
- Seguridad en entornos Cloud y DevOps.

## Seguridad de la práctica

- No se modificaron permisos.
- No se modificaron usuarios ni grupos.
- No se utilizaron privilegios de superusuario.
- No fue necesario crear archivos temporales.
- No se modificaron archivos durante la práctica.

## Material oficial

- Descripción de la clase en MoureDev Campus.
- Archivo `27_TIPOS_PERMISO_USUARIO.md`.
- Repositorio oficial: https://github.com/mouredev/hello-bash-shell

## Resultado

- Fecha de inicio: 07/12/2026.
- Fecha de finalización: 07/12/2026.
- Clase audiovisual: completada.
- Material oficial: revisado.
- Verificación práctica: 2/2 comandos correctos.
- Errores registrados: 0.
- Incidencias: ninguna.
- Estado: completada.
