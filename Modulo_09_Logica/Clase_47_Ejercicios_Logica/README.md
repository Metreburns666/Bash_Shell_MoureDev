# Clase 47 — Ejercicios: Lógica

## Información general

- Instructor: Brais Moure (MoureDev).
- Módulo: 9 — Lógica.
- Fecha: 09/12/2026.
- Estado: Completada.

## Descripción

Resoluciones de referencia de los diez ejercicios oficiales.
Integración de condicionales, bucles, funciones y manejo de errores.

## Resoluciones

### Ejercicio 1 — Positivo, negativo o cero

**Enunciado resumido:** Solicitar un número y determinar si es positivo, negativo o cero mediante if, elif y else.

**Explicación:** Comparaciones numéricas con -gt y -lt.

[Ver script](Scripts/ejercicio1_script.sh)

```bash
#!/bin/bash
# Ejercicio 1 — Positivo, negativo o cero

read -p "Pasame un número por favor: " num

if [ "$num" -gt 0 ]; then
    echo "El número $num es positivo"
elif [ "$num" -lt 0 ]; then
    echo "El número $num es negativo"
else
    echo "El número es igual a cero"
fi
```

### Ejercicio 2 — Comparación de números

**Enunciado resumido:** Solicitar dos números y determinar cuál es mayor o si son iguales.

**Explicación:** Comparación de variables mediante condicionales.

[Ver script](Scripts/ejercicio2_script.sh)

```bash
#!/bin/bash
# Ejercicio 2 — Comparar dos números

read -p "Introduce el primer número: " num1
read -p "Introduce el segundo número: " num2

if [ "$num1" -gt "$num2" ]; then
    echo "$num1 es mayor que $num2"
elif [ "$num1" -lt "$num2" ]; then
    echo "$num2 es mayor que $num1"
else
    echo "Los números son iguales"
fi
```

### Ejercicio 3 — Menú de opciones

**Enunciado resumido:** Crear un menú con tres opciones y ejecutar la opción seleccionada.

**Explicación:** Estructura case, patrones y opción por defecto.

[Ver script](Scripts/ejercicio3_script.sh)

```bash
#!/bin/bash
# Ejercicio 3 — Menú de opciones

echo "=== MENÚ PRINCIPAL ==="
echo "1. Mostrar fecha y hora"
echo "2. Listar archivos"
echo "3. Mostrar información del usuario"

read -p "Selecciona una opción: " opcion

case "$opcion" in
    1)
        date
        ;;
    2)
        ls -lh
        ;;
    3)
        echo "Usuario: $USER"
        echo "Home: $HOME"
        echo "Shell: $SHELL"
        ;;
    *)
        echo "Opción inválida"
        ;;
esac
```

### Ejercicio 4 — Bucle for

**Enunciado resumido:** Mostrar los números del 1 al 10 mediante un bucle for.

**Explicación:** Iteración mediante expansión de llaves.

[Ver script](Scripts/ejercicio4_script.sh)

```bash
#!/bin/bash
# Ejercicio 4 — Bucle for

for i in {1..10}; do
    echo "$i"
done
```

### Ejercicio 5 — Contador de números

**Enunciado resumido:** Solicitar números hasta introducir cero y mostrar la cantidad ingresada.

**Explicación:** Bucle while, contador y break. El cero no se contabiliza.

[Ver script](Scripts/ejercicio5_script.sh)

```bash
#!/bin/bash
# Ejercicio 5 — Contador de números

contador=0

while true; do
    read -p "Introduce un número: " num || break

    if [ "$num" -eq 0 ]; then
        break
    fi

    ((contador++))
done

echo "Introdujiste $contador números en total"
```

### Ejercicio 6 — Control de iteraciones

**Enunciado resumido:** Mostrar los números del 1 al 10, omitiendo el 5 y deteniéndose en el 8.

**Explicación:** Control de iteraciones mediante continue y break.

[Ver script](Scripts/ejercicio6_script.sh)

```bash
#!/bin/bash
# Ejercicio 6 — Break y continue

for i in {1..10}; do

    if [ "$i" -eq 5 ]; then
        continue
    fi

    echo "$i"

    if [ "$i" -eq 8 ]; then
        break
    fi
done
```

### Ejercicio 7 — Función saludar

**Enunciado resumido:** Crear una función saludar que reciba un nombre como argumento.

**Explicación:** Funciones, parámetros posicionales y variables locales.

[Ver script](Scripts/ejercicio7_script.sh)

```bash
#!/bin/bash
# Ejercicio 7 — Función saludar

saludar() {
    local nombre="$1"
    echo "Hola $nombre, bienvenido al script."
}

read -p "Introduce tu nombre: " nombre

saludar "$nombre"
```

### Ejercicio 8 — Función de suma

**Enunciado resumido:** Crear una función que sume dos números y devuelva el resultado usando return.

**Explicación:** La solución de referencia utiliza echo y sustitución de comandos debido a las limitaciones de return.

[Ver script](Scripts/ejercicio8_script.sh)

```bash
#!/bin/bash
# Ejercicio 8 — Función de suma
# return devuelve códigos de estado entre 0 y 255.
# Se utiliza echo para devolver el resultado aritmético.

sumar() {
    local num1=$1
    local num2=$2
    local suma=$((num1 + num2))

    echo "$suma"
}

read -p "Introduce el primer número: " a
read -p "Introduce el segundo número: " b

resultado=$(sumar "$a" "$b")

echo "El resultado es: $resultado"
```

### Ejercicio 9 — Manejo de errores

**Enunciado resumido:** Intentar copiar un archivo inexistente y controlar el error mediante $? o el operador OR.

**Explicación:** Comprobación del código de salida de cp.

[Ver script](Scripts/ejercicio9_script.sh)

```bash
#!/bin/bash
# Ejercicio 9 — Manejo de errores

# Evitar sobrescribir archivos existentes.
cp -n archivo_inexistente.txt destino.txt

if [ "$?" -ne 0 ]; then
    echo "Error: No se pudo copiar el archivo"
else
    echo "El comando finalizó sin error"
fi
```

### Ejercicio 10 — Listado de scripts

**Enunciado resumido:** Crear un script con autor, fecha y descripción que liste los archivos .sh del directorio actual.

**Explicación:** Comentarios, bucle for, wildcards y comprobación mediante -f.

[Ver script](Scripts/ejercicio10_script.sh)

```bash
#!/bin/bash

# Autor: Lucas Metrebian
# Fecha: 09/12/2026
# Descripción: Lista los archivos .sh del directorio actual.

echo "Scripts encontrados en el directorio actual:"

for archivo in *.sh; do
    if [ -f "$archivo" ]; then
        echo "$archivo"
    fi
done
```

## Aclaraciones técnicas

- return devuelve códigos de estado entre 0 y 255.
- El ejercicio 8 utiliza echo y sustitución de comandos.
- El ejercicio 5 no contabiliza el cero de salida.
- El ejercicio 9 debe ejecutarse en un directorio de pruebas.
- Los ejercicios numéricos presuponen entradas enteras válidas.

## Evaluación práctica

- Ejercicios completados: 10/10 según confirmación del estudiante.
- Calificación práctica numérica: No disponible.
- Scripts de referencia: 10.
- Sintaxis Bash: 10/10 correctos.
- Permisos: 755.
- Pruebas funcionales de estas implementaciones: No verificadas.

## Test oficial

- Respuestas correctas: 10/10.
- Calificación: 100%.
- Mínimo de aprobación: 80%.
- Estado: Aprobado.

## Cierre del módulo

- Clases completadas: 5/5.
- Progreso: 100%.
- Estado: Finalizado.
