# Clase 15 - Wildcards (comodines)

## Descripción

Los wildcards son caracteres especiales que permiten
seleccionar archivos mediante patrones, sin necesidad
de escribir sus nombres completos.

## Comodines

| Comodín | Descripción |
| --- | --- |
| `*` | Cero o más caracteres. |
| `?` | Exactamente un carácter. |

## Ejemplos

| Comando | Descripción |
| --- | --- |
| `ls *.md` | Lista archivos Markdown. |
| `ls *.txt` | Lista archivos de texto. |
| `ls 03*` | Lista elementos que comienzan por 03. |
| `ls 03*.txt` | Lista archivos que comienzan por 03 y terminan en .txt. |
| `ls ?????*` | Lista elementos con cinco o más caracteres. |
| `rm ?.txt` | Elimina archivos .txt con un único carácter antes de la extensión. |
| `rm a????` | Elimina archivos de cinco caracteres que comienzan por a. |

## Buenas prácticas

Antes de utilizar rm con comodines, comprobar los
elementos seleccionados utilizando ls con el mismo
patrón.

## Conceptos aprendidos

- Uso del asterisco y la interrogación.
- Selección de archivos mediante patrones.
- Combinación de comodines.
- Utilización de comodines con ls y rm.
- Precauciones ante operaciones destructivas.

## Material oficial

- 14_WILDCARDS.md
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

Clase finalizada el 02/12/2026.
