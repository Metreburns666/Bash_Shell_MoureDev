# Clase 22 - Ejercicios: Comandos avanzados

## Descripción

Resolución de los diez ejercicios oficiales del Módulo 4,
aplicando los conocimientos adquiridos durante las clases
18, 19, 20 y 21.

- Fecha: 03/12/2026.
- Estado: Finalizada.
- Ejercicios resueltos: 10/10.
- Calificación práctica: 100/100.
- Test oficial: 10/10 (100%).

## Entorno de prácticas

Las actividades se realizaron utilizando un directorio
independiente del repositorio:

`~/Practicas_Bash/Modulo_04`

Se utilizaron los archivos temporales `practica.txt`
y `Salida.txt`.

## Ejercicio 1 - Lectura completa

Muestra todo el contenido de un archivo.

```bash
cat practica.txt
```

Resultado: Correcto. 10/10.

## Ejercicio 2 - Lectura paginada

Muestra el contenido paginado de un archivo.

```bash
less practica.txt
```

Resultado: Correcto. 10/10.

## Ejercicio 3 - Primeras líneas

Muestra las 15 primeras líneas de un archivo.

```bash
head -n 15 practica.txt
```

Resultado: Correcto. 10/10.

## Ejercicio 4 - Últimas líneas

Muestra las 15 últimas líneas de un archivo.

```bash
tail -n 15 practica.txt
```

Resultado: Correcto. 10/10.

## Ejercicio 5 - Búsqueda

Busca una palabra en un archivo.

```bash
grep "25" practica.txt
```

Se utilizó un patrón numérico porque el archivo de
prácticas contenía números del 1 al 30.

Resultado: Correcto. 10/10.

## Ejercicio 6 - Recuento de líneas

Cuenta las líneas de un archivo.

```bash
wc -l practica.txt
```

Resultado esperado: 30 líneas.

Resultado: Correcto. 10/10.

## Ejercicio 7 - Redirección de salida

Redirige una salida y guárdala en un archivo.

```bash
echo "Te amo muy mucho " >> Salida.txt
cat Salida.txt
```

Se utilizó el operador >>, que crea el archivo si no
existe y añade contenido sin sobrescribirlo.

Resultado: Correcto. 10/10.

## Ejercicio 8 - Añadir contenido

Añade una nueva salida al archivo anterior.

```bash
echo "mi amorcito" >> Salida.txt
cat Salida.txt
```

Se verificó que el contenido anterior se conservó.

Resultado: Correcto. 10/10.

## Ejercicio 9 - Encadenamiento de comandos

Encadena 3 comandos.

### Primer intento

```bash
cat Salida.txt | grep "amorcito" | wc Salida.txt
```

El comando wc leyó directamente el archivo original
en lugar de procesar la salida de grep.

### Segundo intento

```bash
cat Salida.txt | grep "amorcito" | wc -l Salida.txt
```

Se añadió correctamente la opción -l, pero se mantuvo
el archivo como argumento de wc.

### Solución definitiva

```bash
cat Salida.txt | grep "amorcito" | wc -l
```

Resultado verificado:

```text
1
```

Concepto reforzado: los comandos pueden recibir datos
mediante la entrada estándar a través de pipes, sin
necesidad de especificar nuevamente el archivo.

Resultado: Correcto al tercer intento, con orientación.
10/10.

## Ejercicio 10 - Variables locales

Crea una variable local y muéstrala.

```bash
apellido="Metrebian"
echo $apellido
```

Resultado verificado:

```text
Metrebian
```

Resultado: Correcto. 10/10.

## Evaluación práctica

| Ejercicio | Puntuación |
| --- | ---: |
| 01 - Lectura completa | 10/10 |
| 02 - Lectura paginada | 10/10 |
| 03 - Primeras líneas | 10/10 |
| 04 - Últimas líneas | 10/10 |
| 05 - Búsqueda | 10/10 |
| 06 - Recuento | 10/10 |
| 07 - Redirección | 10/10 |
| 08 - Añadir contenido | 10/10 |
| 09 - Pipes | 10/10 |
| 10 - Variables locales | 10/10 |
| **Total** | **100/100** |

- Ejercicios resueltos al primer intento: 9/10.
- Ejercicios resueltos tras correcciones: 10/10.
- Precisión al primer intento: 90%.
- Ejercicios 1 a 6 evaluados mediante respuestas escritas.
- Ejercicios 7 a 10 verificados mediante capturas de Warp.
- La calificación final contempla las correcciones realizadas.

## Test oficial

- Resultado: 10/10.
- Calificación: 100%.
- Estado: Aprobado.
- Resultado informado por el estudiante.

## Limpieza del entorno

Una vez finalizadas las actividades, se eliminaron los
archivos temporales y el directorio del módulo.

```bash
cd ~/Practicas_Bash/Modulo_04
rm -i practica.txt Salida.txt
cd ~/Practicas_Bash
rmdir Modulo_04
```

Se conservó el directorio Practicas_Bash para futuros
módulos.

## Material oficial

- 21_EJERCICIOS_COMANDOS_AVANZADOS.md
- 21_CORRECCION_EJERCICIOS_COMANDOS_AVANZADOS.md
- PDF de enunciados generales, página 3.
- Curso Bash/Shell desde Cero - MoureDev.
