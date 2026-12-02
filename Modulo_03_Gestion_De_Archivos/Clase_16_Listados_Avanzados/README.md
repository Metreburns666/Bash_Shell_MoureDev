# Clase 16 - Listados avanzados

## Descripción

Los comandos de listado avanzado permiten visualizar
la estructura de archivos y directorios y realizar
búsquedas mediante diferentes criterios.

## Instalación de tree en Ubuntu

```bash
sudo apt install tree
tree --version
```

Versión verificada en nuestro entorno: 2.3.1.

## Comando tree

| Comando | Descripción |
| --- | --- |
| `tree` | Muestra el árbol de archivos y directorios. |
| `tree -a` | Incluye archivos y directorios ocultos. |

## Comando find

| Comando | Descripción |
| --- | --- |
| `find . -name "nombre"` | Busca por nombre desde el directorio actual. |
| `find dir -name "*.log"` | Busca elementos que coincidan con el patrón dentro del directorio indicado. |

## Comandos complementarios

| Comando | Descripción |
| --- | --- |
| `tree --version` | Consulta la versión instalada. |
| `tree -L 2` | Limita el árbol a dos niveles. |
| `tree -I "node_modules"` | Excluye elementos que coincidan con el patrón. |

## Práctica

Se instaló tree en Ubuntu mediante WSL y se
visualizó la estructura del repositorio personal.

Resultado del listado:

- 19 directorios.
- 22 archivos.

También se estudiaron ejemplos de búsqueda
mediante find.

## Conceptos aprendidos

- Visualización jerárquica de directorios.
- Visualización de archivos ocultos.
- Búsqueda de archivos y directorios.
- Búsqueda mediante patrones y comodines.

## Material oficial

- 15_LISTADOS_AVANZADOS.md
- Curso Bash/Shell desde Cero - MoureDev.

## Estado

Clase finalizada el 02/12/2026.
