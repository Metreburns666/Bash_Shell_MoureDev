# Clase 33 - Ejercicios: Administración del sistema

## Descripción

Resolución de los ejercicios oficiales del Módulo 6
del curso de Bash/Shell desde Cero de MoureDev.

El objetivo es consolidar los conocimientos sobre
permisos, propietarios, máscaras de permisos y
privilegios administrativos en Unix/Linux.

## Entorno de trabajo

- Windows 11.
- WSL con Ubuntu.
- Bash.
- Warp.
- Usuario: metre.

## Ejercicio 1 - Creación y visualización de permisos

Crear un archivo y visualizar sus permisos.

### Solución

```bash
touch archivo.txt
ls -ld archivo.txt
```

### Resultado

```text
-rw-r--r-- 1 metre metre 0 Dec 7 19:34 archivo.txt
```

Permisos resultantes: 644.

Puntuación: 10/10.

## Ejercicio 2 - Permiso de ejecución en modo simbólico

Otorgar permisos de ejecución únicamente al propietario.

### Solución

```bash
chmod u+x archivo.txt
ls -ld archivo.txt
```

### Resultado

```text
-rwxr--r-- 1 metre metre 0 Dec 7 19:34 archivo.txt
```

Permisos resultantes: 744.

Puntuación: 10/10.

## Ejercicio 3 - Modificación de permisos en modo octal

Cambiar los permisos del archivo a 644.

### Solución

```bash
chmod 644 archivo.txt
ls -ld archivo.txt
```

### Resultado

```text
-rw-r--r-- 1 metre metre 0 Dec 7 19:34 archivo.txt
```

Puntuación: 10/10.

## Ejercicio 4 - Eliminación de permisos del grupo

Eliminar todos los permisos correspondientes al grupo.

### Solución

```bash
chmod 604 archivo.txt
ls -ld archivo.txt
```

### Resultado

```text
-rw----r-- 1 metre metre 0 Dec 7 19:34 archivo.txt
```

Permisos resultantes: 604.

Puntuación: 10/10.

## Ejercicio 5 - Ejecución exclusiva del propietario

Permitir que únicamente el propietario pueda ejecutar
el archivo, conservando los demás permisos existentes.

### Solución

```bash
chmod u+x archivo.txt
ls -ld archivo.txt
```

### Resultado

```text
-rwx---r-- 1 metre metre 0 Dec 7 19:34 archivo.txt
```

Permisos resultantes: 704.

Se optó por conservar los permisos de lectura y
escritura existentes, ya que la consigna únicamente
establecía restricciones sobre la ejecución.

Puntuación: 10/10.

## Ejercicio 6 - Creación de un directorio privado

Crear un directorio al que únicamente pueda acceder
su propietario mediante los permisos ordinarios.

### Solución

```bash
umask 0077
mkdir ./carpeta_para_borrar
umask 0022
ls -ld carpeta_para_borrar
```

### Resultado

```text
drwx------ 2 metre metre 4096 Dec 7 19:50 carpeta_para_borrar
```

Permisos resultantes: 700.

Se utilizó umask como alternativa a chmod y mkdir -m.

La máscara quedó establecida nuevamente en 0022.

Como buena práctica, se recomienda consultar y guardar
la máscara original antes de modificarla.

Puntuación: 10/10.

## Ejercicio 7 - Modificación del propietario

Cambiar el propietario de un archivo a otro usuario
existente en el sistema.

### Consulta de usuarios

```bash
awk -F: '$3 >= 1000 {print $1}' /etc/passwd
```

### Resultado

```text
nobody
metre
```

### Solución

```bash
sudo chown nobody archivo.txt
ls -l archivo.txt
```

### Resultado

```text
-rwx---r-- 1 nobody metre 0 Dec 7 19:34 archivo.txt
```

El propietario cambió de metre a nobody.

El grupo y los permisos permanecieron sin modificaciones.

### Observaciones

- nobody es una cuenta especial con privilegios reducidos.
- El filtrado por UID no identifica exclusivamente
  usuarios humanos.
- awk se utilizó como herramienta complementaria.
- La modificación del propietario requirió sudo.

Puntuación: 10/10.

## Ejercicio 8 - Interpretación de la máscara de permisos

Consultar la máscara actual y determinar los permisos
por defecto de las nuevas creaciones.

### Solución

```bash
umask
```

### Resultado

```text
0022
```

| Elemento | Permisos base | Máscara | Resultado |
| --- | --- | --- | --- |
| Archivo | 666 | 022 | 644 |
| Directorio | 777 | 022 | 755 |

Representaciones simbólicas:

- Archivos: rw-r--r--
- Directorios: rwxr-xr-x

La máscara elimina bits de permisos de los permisos
solicitados durante la creación de nuevos elementos.

Los permisos indicados corresponden a los modos
base habituales de creación.

Puntuación: 10/10.

## Ejercicio 9 - Modificación de la máscara

Modificar la máscara, crear un archivo y consultar
sus permisos resultantes.

### Validación

La competencia se validó mediante la práctica
realizada en el ejercicio 6, donde se modificó
la máscara a 0077 y se creó un directorio privado.

No se realizó una creación adicional de un archivo
con la máscara modificada.

Se aceptó la práctica anterior como evidencia
del conocimiento adquirido sobre umask.

Puntuación: 10/10.

## Ejercicio 10 - Superusuario

Ejecutar un comando con privilegios de superusuario.

### Validación

La consigna se cumplió durante el ejercicio 7:

```bash
sudo chown nobody archivo.txt
```

La salida de la terminal confirmó que la modificación
del propietario se realizó correctamente.

No fue necesario repetir la ejecución de sudo.

Puntuación: 10/10.

## Comandos utilizados

| Comando | Descripción |
| --- | --- |
| `touch` | Crear archivos vacíos o actualizar sus marcas temporales. |
| `ls` | Listar archivos y directorios. |
| `ls -l` | Consultar información y permisos. |
| `ls -ld` | Consultar información del elemento indicado. |
| `chmod` | Modificar permisos. |
| `chown` | Modificar propietarios. |
| `mkdir` | Crear directorios. |
| `umask` | Consultar o modificar la máscara de permisos. |
| `sudo` | Ejecutar comandos con privilegios elevados. |
| `awk` | Procesar y filtrar texto. |

awk corresponde a una aplicación complementaria
utilizada durante la resolución del ejercicio 7.

## Evaluación práctica

| Ejercicio | Puntuación |
| --- | --- |
| 1 | 10/10 |
| 2 | 10/10 |
| 3 | 10/10 |
| 4 | 10/10 |
| 5 | 10/10 |
| 6 | 10/10 |
| 7 | 10/10 |
| 8 | 10/10 |
| 9 | 10/10 |
| 10 | 10/10 |
| **Total** | **100/100** |

Evaluación práctica personal basada en los ejercicios
oficiales de MoureDev.

Los ejercicios 9 y 10 fueron validados mediante
competencias demostradas en ejercicios anteriores.

## Test oficial de conocimientos

- Preguntas: 10.
- Respuestas correctas: 10.
- Respuestas incorrectas: 0.
- Puntuación mínima requerida: 80 %.
- Puntuación obtenida: 100 %.
- Resultado: aprobado.
- Fecha: 07/12/2026.

## Conclusión

Se consolidaron los conocimientos sobre permisos
simbólicos y octales, propietarios, grupos,
máscaras de permisos y privilegios administrativos.

Se completó satisfactoriamente la evaluación práctica
y se aprobó el test oficial de conocimientos.

## Estado

- Clase completada.
- Evaluación práctica: 100/100.
- Test oficial: 10/10 (100 %).
- Módulo 6: finalizado académicamente.
- Fecha de finalización: 07/12/2026.
