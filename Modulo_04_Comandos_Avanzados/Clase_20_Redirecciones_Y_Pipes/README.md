# Clase 20 - Redirecciones y pipes

## Descripción

Las redirecciones y los pipes permiten controlar
el flujo de entrada y salida de los comandos en Bash.

## Redirecciones

| Operador | Descripción |
| --- | --- |
| `>` | Redirige la salida estándar y sobrescribe el archivo. |
| `>>` | Redirige la salida estándar y añade contenido al final. |
| `<` | Utiliza un archivo como entrada estándar. |
| `2>` | Redirige la salida de error estándar a un archivo. |

## Ejemplos oficiales

```bash
echo "texto" > archivo.txt
echo "texto" >> archivo.txt
sort < archivo.txt
```

## Pipes

El operador `|` conecta la salida estándar de un comando
con la entrada estándar del siguiente.

### Ejemplo oficial

```bash
cat nombre_archivo | grep "texto a buscar" | wc -w
```

Permite leer un archivo, filtrar las líneas que contienen
un texto y contar las palabras de las líneas resultantes.

## Ejemplos complementarios

```bash
ls /directorio_inexistente 2> errores.txt
ls | wc -l
cat servidor.log | grep "ERROR" | wc -l
```

## Precauciones

- `>` sobrescribe el contenido existente.
- `>>` conserva el contenido anterior.
- `2>` sobrescribe el archivo de errores si ya existe.
- `|` conecta la salida estándar con la entrada estándar.

## Aplicaciones profesionales

- Análisis y filtrado de logs.
- Procesamiento de información.
- Generación de reportes.
- Automatización de tareas.
- Administración de sistemas Linux.

## Material oficial

- 19_REDIRECCIONES_PIPES.md
- Descripción de la clase en MoureDev Campus.
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

Clase finalizada el 03/12/2026.
