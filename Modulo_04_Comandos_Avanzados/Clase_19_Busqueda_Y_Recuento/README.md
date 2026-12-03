# Clase 19 - Búsqueda y recuento

## Descripción

Los comandos grep y wc permiten buscar patrones de texto
y obtener información sobre el contenido de archivos.

## Comando grep (Búsqueda)

Global Regular Expression Print.

| Comando | Descripción |
| --- | --- |
| `grep "texto" archivo` | Busca líneas que contienen el patrón. |
| `grep -i "texto" archivo` | Ignora mayúsculas y minúsculas. |
| `grep -v "texto" archivo` | Muestra líneas que no coinciden. |
| `grep -r "texto" directorio` | Busca recursivamente en directorios. |
| `grep -n "texto" archivo` | Muestra el número de línea. |

## Comando wc (Recuento)

Word Count.

| Comando | Descripción |
| --- | --- |
| `wc archivo` | Cuenta líneas, palabras y bytes. |
| `wc -l archivo` | Cuenta líneas. |
| `wc -w archivo` | Cuenta palabras. |
| `wc -c archivo` | Cuenta bytes. |
| `wc -lw archivo` | Cuenta líneas y palabras. |

## Contenido complementario

| Comando | Descripción |
| --- | --- |
| `wc -m archivo` | Cuenta caracteres. |

Los bytes y los caracteres no necesariamente coinciden,
especialmente cuando se utiliza la codificación UTF-8.

## Ejemplos de aplicación

```bash
grep -i "error" servidor.log
grep -n "Python" archivo.txt
grep -r "Python" .
wc archivo.txt
wc -lw archivo.txt
```

## Conceptos aprendidos

- Búsqueda de patrones dentro de archivos.
- Búsqueda recursiva en directorios.
- Búsqueda independiente de mayúsculas y minúsculas.
- Inversión de búsquedas.
- Identificación de números de línea.
- Recuento de líneas, palabras y bytes.
- Combinación de opciones.
- Diferencia entre bytes y caracteres.

## Aplicaciones profesionales

- Análisis de logs.
- Búsqueda de errores en aplicaciones.
- Inspección de archivos de configuración.
- Análisis de archivos de texto.
- Administración de sistemas Linux.

## Material oficial

- 18_BUSQUEDA_RECUENTO.md
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

Clase finalizada el 03/12/2026.
