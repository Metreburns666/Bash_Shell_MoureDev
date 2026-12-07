# Clase 32 - Superusuario

## Descripción

En los sistemas Unix y Linux, el superusuario,
conocido como root, es una cuenta especial que
dispone de privilegios administrativos sobre
el sistema.

A diferencia de un usuario convencional, puede
realizar operaciones que normalmente requieren
permisos especiales.

## Capacidades del superusuario

- Instalar y desinstalar software a nivel de sistema.
- Modificar archivos críticos de configuración.
- Gestionar y detener servicios.
- Acceder a archivos y directorios protegidos.
- Gestionar usuarios y sus permisos.

## Comando sudo

El comando sudo (substitute user do) permite
ejecutar comandos con los privilegios de otro
usuario, normalmente root, siempre que el
usuario esté autorizado.

### Sintaxis

```bash
sudo comando
```

Por motivos de seguridad, es preferible trabajar
con un usuario convencional y utilizar sudo
únicamente cuando resulte necesario.

## Comandos estudiados

| Comando | Descripción |
| --- | --- |
| `sudo comando` | Ejecuta un comando con los privilegios de otro usuario, normalmente root. |

## Ejemplo del material oficial

El material oficial presenta el siguiente ejemplo
de eliminación de un directorio protegido:

```bash
sudo rm -rf [directorio_protegido]
```

> [!CAUTION]
> Este comando puede eliminar archivos y directorios
> de forma recursiva y forzada con privilegios elevados.
> Se incluye exclusivamente como referencia teórica.
> No se ejecutó como parte de esta clase.

### Anatomía del ejemplo

| Elemento | Descripción |
| --- | --- |
| `sudo` | Ejecuta el comando con privilegios elevados en este contexto. |
| `rm` | Elimina archivos o directorios. |
| `-r` | Realiza una eliminación recursiva. |
| `-f` | Fuerza la eliminación sin solicitar confirmación. |
| `[directorio_protegido]` | Marcador que representa el directorio de destino. |

## Diferencias entre usuario normal, root y sudo

| Concepto | Descripción |
| --- | --- |
| Usuario normal | Cuenta con permisos limitados según la configuración del sistema. |
| root | Cuenta de superusuario con amplios privilegios administrativos. |
| sudo | Herramienta que permite ejecutar comandos con los privilegios de otro usuario. |

## Aclaraciones técnicas complementarias

- sudo normalmente solicita la contraseña del usuario
  que ejecuta el comando, no la contraseña de root.
- El comportamiento de autenticación depende de la
  política de seguridad configurada.
- sudo no convierte permanentemente al usuario
  en superusuario.
- Los privilegios de root pueden estar limitados
  por determinados mecanismos de seguridad.

## Buenas prácticas de seguridad

- Aplicar el principio de mínimo privilegio.
- Utilizar sudo únicamente cuando sea necesario.
- Comprender el alcance de un comando antes de ejecutarlo.
- Evitar operaciones destructivas innecesarias.
- No modificar archivos críticos sin autorización.
- No trabajar habitualmente como root.

## Relación con las clases anteriores

Esta clase complementa los conocimientos adquiridos
sobre usuarios, propietarios, grupos y permisos.

Mientras que chmod permite modificar permisos,
chown permite modificar la propiedad y umask
establece una máscara para los permisos iniciales,
sudo permite ejecutar operaciones con los
privilegios de otro usuario.

## Aplicaciones profesionales

| Área | Aplicación |
| --- | --- |
| Backend | Administración de servidores y servicios. |
| Linux | Instalación de software y mantenimiento. |
| Cloud | Administración de instancias y máquinas virtuales. |
| DevOps | Configuración de infraestructura y despliegues. |
| Seguridad | Aplicación del principio de mínimo privilegio. |

## Entorno de trabajo

- Windows 11.
- WSL 2 con Ubuntu.
- Bash.
- Warp.
- Visual Studio Code.

## Resultados de la clase

- Concepto de superusuario comprendido.
- Diferencias entre usuarios normales y root estudiadas.
- Comando sudo estudiado.
- Riesgos asociados a los privilegios elevados comprendidos.
- Material oficial revisado.
- Formación teórica completada.
- Sin ejercicios complementarios.
- Sin ejecución práctica de comandos privilegiados confirmada.
- Sin modificaciones del sistema confirmadas.
- Sin incidencias reportadas.

## Material oficial

- Descripción de la clase en MoureDev Campus.
- Archivo 31_SUPERUSUARIO.md del repositorio oficial.

## Estado

- Fecha de inicio: 07/12/2026.
- Fecha de finalización: 07/12/2026.
- Estado: Completada.
