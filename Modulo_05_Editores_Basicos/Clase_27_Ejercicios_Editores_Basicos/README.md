# Clase 27 - Ejercicios: Editores básicos

## Descripción

Resolución de los ejercicios oficiales del Módulo 5
del curso Bash/Shell desde Cero de MoureDev.

El objetivo es consolidar los conocimientos adquiridos
sobre los editores de texto Nano y Vim.

## Fecha

- Inicio: 07/12/2026.
- Finalización: 07/12/2026.
- Estado: Finalizada.

## Entorno de trabajo

- Windows 11.
- WSL 2 con Ubuntu.
- Bash.
- Warp.
- GNU Nano 8.7.1.
- Vim 9.1.

## Material oficial

- 26_EJERCICIOS_EDITORES_BASICOS.md.
- 26_CORRECCION_EJERCICIOS_EDITORES_BASICOS.md.
- exercises.pdf.

Las consignas del archivo Markdown coinciden con las
del PDF general de ejercicios del curso.

## Ejercicios de Nano

### Ejercicio 1

Crea un archivo llamado nota.txt y escribe tres líneas de texto.

Comandos utilizados:

```bash
nano nota.txt
cat nota.txt
```

Se creó el archivo, se escribieron tres líneas y se
verificó el contenido después de guardar.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 2

Abre nota.txt, añade una línea al final y guarda los cambios.

```bash
nano nota.txt
cat nota.txt
```

Se añadió una cuarta línea conservando el contenido anterior.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 3

Abre un archivo nuevo llamado recordatorio.txt,
escribe algo y sal sin guardar.

```bash
nano recordatorio.txt
ls
```

Se escribió contenido temporal y se salió sin guardar.

La ejecución de ls confirmó que el archivo no fue creado.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 4

Busca una palabra específica en un archivo existente.

```bash
nano nota.txt
```

Atajo utilizado:

- Ctrl + F: Where Is / búsqueda.

La versión instalada de Nano muestra Ctrl + F
como atajo de búsqueda, mientras que el material
oficial utiliza Ctrl + W.

La búsqueda se realizó correctamente.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 5

Corta una línea y pégala en otra parte.

```bash
nano nota.txt
cat nota.txt
```

Atajos utilizados:

- Ctrl + K: cortar.
- Ctrl + U: pegar.

Se desplazó una línea a otra posición y se verificó
el contenido después de guardar.

Se añadieron algunas líneas vacías durante la edición,
sin afectar el cumplimiento de la consigna.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

## Ejercicios de Vim

### Ejercicio 6

Crea apuntes.txt, entra en modo inserción y escribe una frase.

```bash
vim apuntes.txt
cat apuntes.txt
```

Se creó el archivo, se escribió una frase y se verificó
el contenido después de guardar.

La evidencia confirma el resultado, aunque no muestra
los atajos exactos utilizados dentro del editor.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 7

Mueve el cursor sin usar las flechas.

Resolución conceptual:

| Tecla | Movimiento |
| --- | --- |
| h | Izquierda. |
| j | Abajo. |
| k | Arriba. |
| l | Derecha. |

Estas teclas se utilizan desde el modo Normal.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 8

Borra una línea completa y deshaz el cambio.

Resolución conceptual:

- dd: elimina la línea completa.
- u: deshace el último cambio.

Ambos comandos se ejecutan desde el modo Normal.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 9

Copia una línea y pégala debajo.

Resolución conceptual:

- yy: copia la línea completa.
- p: pega la línea copiada debajo de la actual.

Ambos comandos se ejecutan desde el modo Normal.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

### Ejercicio 10

Guarda los cambios y sal.

Resolución conceptual:

1. Presionar Esc para regresar al modo Normal.
2. Escribir :wq.
3. Presionar Enter para ejecutar el comando.

Resultado: Correcto al primer intento.

Puntuación: 10/10.

## Evaluación de ejercicios

| Ejercicio | Editor | Modalidad | Puntuación |
| --- | --- | --- | --- |
| 1 | Nano | Práctica | 10/10 |
| 2 | Nano | Práctica | 10/10 |
| 3 | Nano | Práctica | 10/10 |
| 4 | Nano | Práctica | 10/10 |
| 5 | Nano | Práctica | 10/10 |
| 6 | Vim | Práctica | 10/10 |
| 7 | Vim | Conceptual | 10/10 |
| 8 | Vim | Conceptual | 10/10 |
| 9 | Vim | Conceptual | 10/10 |
| 10 | Vim | Conceptual | 10/10 |
| Total | | | 100/100 |

## Resultados

- Ejercicios resueltos: 10/10.
- Ejercicios con evidencia práctica: 6.
- Ejercicios evaluados conceptualmente: 4.
- Puntuación de la evaluación mixta: 100/100.
- Aciertos al primer intento: 10/10.
- Precisión al primer intento: 100%.
- Errores registrados: 0.
- Correcciones necesarias: 0.

Los ejercicios 7 a 10 fueron evaluados mediante
explicaciones conceptuales correctas, sin evidencia
visual de su ejecución práctica.

## Test oficial de conocimientos

Evaluación realizada en MoureDev Campus.

- Fecha: 07/12/2026.
- Preguntas: 10.
- Respuestas correctas: 10.
- Respuestas incorrectas: 0.
- Puntuación obtenida: 100%.
- Puntuación mínima requerida: 80%.
- Estado: Aprobado.

El resultado fue verificado mediante capturas
de pantalla del campus oficial.

## Observaciones

- Se utilizaron los editores instalados previamente.
- No fue necesario instalar Neovim ni Emacs.
- Los atajos de búsqueda pueden variar según
  la versión o configuración de Nano.
- Se aceptaron resoluciones técnicamente correctas
  equivalentes a las soluciones oficiales.
- No se modificaron archivos reales de configuración.

## Limpieza del entorno

Las prácticas se realizaron en el directorio temporal:

```text
Ejercicos_Basicos_Modulo_05/
```

El directorio y sus archivos fueron eliminados
al finalizar los ejercicios.

La limpieza se verificó mediante el listado del
repositorio y git status.

## Conclusión

Se consolidaron los conocimientos fundamentales
sobre la edición de archivos desde la terminal
utilizando Nano y Vim.

La evaluación mixta y el test oficial fueron
aprobados con la máxima puntuación.

Clase 27 finalizada.
