# Clase 46 — Manejo básico de errores

## Información de la clase

- Curso: Bash/Shell, Terminal y Línea de Comandos desde Cero.
- Profesor: Brais Moure (MoureDev).
- Módulo: 9 — Lógica.
- Fecha: 09/12/2026.
- Estado: Completada.
- Evaluación práctica personal: 100/100.

## Descripción

El manejo básico de errores en Bash permite controlar el
comportamiento de los scripts cuando se producen fallos
durante su ejecución.

Entre los posibles errores se encuentran los comandos que
no se ejecutan correctamente, los archivos inexistentes
y las variables no definidas.

## Objetivos

- Comprender los códigos de salida de los comandos.
- Detectar errores mediante la variable especial $?.
- Controlar errores utilizando estructuras condicionales.
- Utilizar el operador OR para gestionar fallos.
- Utilizar el operador AND para encadenar acciones exitosas.
- Aplicar estos conceptos mediante un script personal.

## Contenido oficial

### 1. Códigos de salida

Los comandos ejecutados en Bash devuelven un código de
salida que representa el resultado de su ejecución.

| Código | Significado |
|---|---|
| 0 | Ejecución exitosa. |
| Distinto de 0 | Ejecución no exitosa. |

La variable especial `$?` permite consultar el código
de salida del último comando ejecutado.

```bash
echo $?
```

Es importante consultar esta variable inmediatamente
después del comando cuyo resultado se desea comprobar.

### 2. Manejo de errores mediante condicionales

Ejemplo estudiado en el material oficial:

```bash
#!/bin/bash

cp file.txt ../Course

if [ $? -ne 0 ]; then
    echo "Error al copiar el archivo"
fi
```

Funcionamiento:

1. Se intenta copiar el archivo.
2. Se consulta el código de salida del comando cp.
3. El operador -ne comprueba si el código es distinto de cero.
4. Si la copia falla, se muestra un mensaje de error.
5. El script continúa su ejecución.

### 3. Operador OR

El operador `||` ejecuta el segundo comando únicamente
cuando el primero devuelve un código distinto de cero.

```bash
cp file.txt ../Course || echo "Otra vez se ha producido el error"
```

Permite realizar comprobaciones de errores mediante
una sintaxis más compacta.

### 4. Operador AND

El operador `&&` ejecuta el segundo comando únicamente
cuando el primero devuelve un código de salida igual a cero.

```bash
cp script.sh ../Course && echo "No se ha producido un error"
```

Permite encadenar acciones que dependen del éxito de
un comando anterior.

### 5. Comparación entre AND y OR

| Operador | Primer comando exitoso | Primer comando fallido |
|---|---|---|
| OR | Omite el segundo comando. | Ejecuta el segundo comando. |
| AND | Ejecuta el segundo comando. | Omite el segundo comando. |

## Práctica personal

Se desarrolló el script:

[errors_script.sh](../../Scripts/errors_script.sh)

El ejemplo oficial fue adaptado a la estructura del
repositorio personal.

### Directorio de trabajo

```text
/home/metre/Development/Bash_Shell_MoureDev/Scripts
```

### Código desarrollado

```bash
#!/bin/bash
cp file.txt ../Modulo_09_Logica
if [ $? -ne 0 ]; then
    echo "Error al copiar el archivo"
fi

cp file.txt ../Modulo_09_Logica || echo "Otra vez se produjo este error"
#cp script.sh ../Modulo_09_Logica && echo "No se ha producido un error"
```

### Ejecución

```bash
./errors_script.sh
```

### Resultado real obtenido

```text
cp: cannot stat 'file.txt': No such file or directory
Error al copiar el archivo
cp: cannot stat 'file.txt': No such file or directory
Otra vez se produjo este error
```

### Análisis de los resultados

El archivo file.txt no existe en el directorio de trabajo,
por lo que los dos intentos de copia producen errores.

El primer fallo es detectado mediante la estructura if
y la comparación del código de salida.

El segundo fallo es controlado mediante el operador OR.

Ambos mecanismos funcionan correctamente.

### Instrucción comentada

La última instrucción utiliza el operador AND:

```bash
#cp script.sh ../Modulo_09_Logica && echo "No se ha producido un error"
```

Se conservó comentada intencionalmente para evitar
volver a copiar el archivo script.sh al módulo.

La instrucción forma parte del contenido estudiado,
aunque no se ejecuta en el resultado documentado.

## Validaciones realizadas

### Validación de sintaxis

```bash
bash -n Scripts/errors_script.sh
```

Resultado: sintaxis correcta.

### Validación de permisos

```bash
stat -c '%a %n' Scripts/errors_script.sh
```

Resultado real:

```text
755 Scripts/errors_script.sh
```

## Contenido complementario

### Comparación con Python

En Bash, los errores de los comandos se controlan
principalmente mediante códigos de salida.

En Python, es habitual utilizar excepciones.

Ejemplo en Bash:

```bash
cp file.txt ../Course || echo "Error al copiar el archivo"
```

Ejemplo equivalente para este caso en Python:

```python
import shutil

try:
    shutil.copy("file.txt", "../Course")
except OSError:
    print("Error al copiar el archivo")
```

Ambos ejemplos permiten reaccionar ante un fallo,
aunque los mecanismos utilizados son diferentes.

### Consideraciones importantes

- Las rutas relativas dependen del directorio de ejecución.
- El comando cp puede sobrescribir archivos existentes.
- Mostrar un mensaje de error no detiene necesariamente el script.
- El código de salida puede cambiar al ejecutar otro comando.
- Un código distinto de cero no siempre representa un fallo
  inesperado; su significado depende del comando utilizado.

## Resumen de comandos y expresiones

| Expresión | Descripción |
|---|---|
| `echo $?` | Consulta el último código de salida. |
| `[ $? -ne 0 ]` | Comprueba una ejecución no exitosa. |
| `[ $? -eq 0 ]` | Comprueba una ejecución exitosa. |
| `comando1 \|\| comando2` | Ejecuta el segundo comando ante un fallo. |
| `comando1 && comando2` | Ejecuta el segundo comando ante un éxito. |
| `bash -n archivo.sh` | Valida la sintaxis sin ejecutar el script. |

## Evaluación práctica personal

| Criterio | Puntuación |
|---|---|
| Sintaxis y estructura del script | 20/20 |
| Control de códigos de salida | 20/20 |
| Manejo de errores mediante condicionales | 20/20 |
| Utilización del operador OR | 20/20 |
| Implementación del operador AND y adaptación de rutas | 20/20 |
| Total | 100/100 |

La evaluación corresponde a la revisión personal del
código y los resultados compartidos.

El operador AND fue evaluado mediante la revisión
de su implementación, no mediante una ejecución
exitosa acreditada en la salida documentada.

No corresponde a una evaluación oficial del campus.

## Conocimientos adquiridos

- Interpretación de códigos de salida.
- Control de errores mediante estructuras condicionales.
- Ejecución alternativa mediante el operador OR.
- Encadenamiento de comandos mediante el operador AND.
- Adaptación de scripts al entorno de trabajo.
- Interpretación de mensajes de error de la terminal.

## Recursos oficiales

- Curso Bash/Shell desde Cero de MoureDev.
- Archivo teórico: 45_MANEJO_ERRORES.md.
- Script oficial: errors_script.sh.
- [Repositorio oficial](https://github.com/mouredev/hello-bash-shell).

## Conclusión

La clase permitió incorporar mecanismos básicos de
control de errores en scripts Bash, aprovechando los
conocimientos adquiridos sobre condicionales, operadores
y códigos de salida.

Clase completada el 09/12/2026.
