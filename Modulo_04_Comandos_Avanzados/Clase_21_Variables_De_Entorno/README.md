# Clase 21 - Variables de entorno

## Descripción

Las variables de entorno permiten almacenar información
mediante pares de nombre y valor, accesibles desde la
Shell y los procesos que heredan su entorno.

## Variables locales de Shell

Existen en la sesión actual de Bash.

```bash
nombre_variable="Hola mundo"
echo $nombre_variable
```

## Variables de entorno existentes

| Comando | Descripción |
| --- | --- |
| `echo $HOME` | Muestra el directorio personal del usuario. |
| `echo $PATH` | Muestra las rutas de búsqueda de ejecutables. |

## Creación de variables de entorno

El comando export permite que una variable esté
disponible para los procesos hijos de la Shell.

```bash
export NOMBRE_VARIABLE="Hola mundo"
echo $NOMBRE_VARIABLE
```

## Variables de entorno permanentes

Para conservar una variable entre sesiones, se puede
añadir su exportación al archivo de configuración
correspondiente de la Shell.

Archivos mencionados en el material oficial:

- `~/.bash_profile`
- `~/.bash_login`
- `~/.profile`
- `~/.bashrc`

Ejemplo de una línea de configuración:

```bash
export NOMBRE_VARIABLE="Hola mundo"
```

## Resumen de comandos

| Comando | Descripción |
| --- | --- |
| `variable="valor"` | Define una variable de Shell. |
| `echo $variable` | Muestra el valor de una variable. |
| `echo $HOME` | Consulta el directorio personal. |
| `echo $PATH` | Consulta las rutas de ejecutables. |
| `export VARIABLE="valor"` | Define y exporta una variable. |

## Aclaraciones complementarias

- Exportar una variable no garantiza su persistencia.
- Los procesos hijos heredan las variables exportadas.
- Las variables exportadas no son globales para todo el sistema.
- La persistencia depende del archivo de configuración cargado.
- En Bash interactivo sobre Ubuntu es habitual utilizar `~/.bashrc`.

## Aplicaciones profesionales

- Configuración de aplicaciones Backend.
- Configuración de bases de datos.
- Separación de entornos de desarrollo y producción.
- Configuración de servicios Cloud y DevOps.
- Gestión de parámetros externos al código fuente.

Las credenciales reales no deben publicarse en GitHub.

## Material oficial

- 20_VARIABLES_ENTORNO.md
- Descripción de la clase en MoureDev Campus.
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

- Clase finalizada: 03/12/2026.
- Material oficial revisado.
- Conceptos comprendidos.
- Sin ejercicios adicionales.
