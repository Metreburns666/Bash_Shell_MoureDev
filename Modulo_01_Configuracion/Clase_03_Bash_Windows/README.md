# Clase 03 — Bash en Windows

## Descripción

Instalación y configuración de Bash en Windows mediante Windows Subsystem for Linux (WSL), utilizando Ubuntu como distribución de Linux.

## Contenido de la clase

### WSL (Windows Subsystem for Linux)

Herramienta de Microsoft que permite ejecutar un entorno Linux directamente desde Windows, sin necesidad de configurar manualmente una máquina virtual tradicional ni utilizar arranque dual.

### Ubuntu

Distribución de Linux utilizada como entorno de trabajo para ejecutar Bash y herramientas de desarrollo.

## Instalación

Desde PowerShell con permisos de administrador:

```powershell
wsl --install
```

Este comando permite instalar WSL y los componentes necesarios para utilizar Linux desde Windows.

### Verificación de la instalación

```powershell
wsl --status
wsl --list --verbose
```

### Acceso al entorno Linux

```powershell
wsl
```

### Verificación de Bash

Desde Ubuntu:

```bash
bash --version
echo $SHELL
```

## Actividades realizadas

- Instalación de WSL.
- Habilitación de VirtualMachinePlatform.
- Reinicio del sistema operativo.
- Instalación y configuración de Ubuntu.
- Creación del usuario de Linux.
- Verificación del funcionamiento de Bash.

## Ventajas de utilizar WSL

- Acceso a herramientas nativas de Linux.
- Integración entre Windows y Linux.
- Ejecución de scripts Bash.
- Instalación de paquetes mediante APT.
- Preparación de entornos de desarrollo Backend.
- Familiarización con entornos de servidores Linux.

## Resultado

Entorno Linux instalado y configurado correctamente en Windows 11, permitiendo continuar el curso utilizando Bash.

## Estado de la clase

**Estado:** Completada.

**Fecha de finalización:** 30/11/2026.