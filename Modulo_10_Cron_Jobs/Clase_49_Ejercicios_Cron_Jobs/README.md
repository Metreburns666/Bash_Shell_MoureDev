# Clase 49 — Ejercicios: Cron Jobs

## Información general

- Módulo: 10 — Cron Jobs.
- Fecha de finalización: 09/12/2026.
- Estado: Completada.
- Ejercicios oficiales: 10/10 completados.
- Test oficial: 10/10 (100%).

## Objetivos

- Consolidar el uso de Cron y crontab.
- Interpretar expresiones de programación temporal.
- Automatizar tareas mediante scripts Bash.
- Programar copias de seguridad y mantenimiento.
- Gestionar archivos de registro.
- Redirigir la salida estándar y los errores.
- Consultar registros del sistema.

## Ejercicios resueltos

| Ejercicio | Script de referencia | Expresión cron |
|---|---|---|
| 1 — Registrar fecha y hora | [fecha_hora.sh](Scripts/fecha_hora.sh) | `* * * * *` |
| 2 — Mensaje periódico | [hola_cron.sh](Scripts/hola_cron.sh) | `*/5 * * * *` |
| 3 — Backup diario | [backup_diario.sh](Scripts/backup_diario.sh) | `0 2 * * *` |
| 4 — Limpieza de logs | [limpiar_logs.sh](Scripts/limpiar_logs.sh) | `0 0 * * 0` |
| 5 — Horario laboral | [horario_laboral.sh](Scripts/horario_laboral.sh) | `0 9-17 * * *` |
| 6 — Recordatorios | [practicar.sh](Scripts/practicar.sh) | `0 8 * * 1,3,5` |
| 7 — Salida y errores | [fecha_hora_logs.sh](Scripts/fecha_hora_logs.sh) | `* * * * *` |
| 8 — Monitoreo del sistema | [sistema_ok.sh](Scripts/sistema_ok.sh) | `*/10 * * * *` |
| 9 — Reporte mensual | [reporte_mensual.sh](Scripts/reporte_mensual.sh) | `0 0 1 * *` |
| 10 — Verificación de Cron | [probar_cron.sh](Scripts/probar_cron.sh) | `*/5 * * * *` |

## Conceptos consolidados

- Sintaxis de cinco campos de crontab.
- Comodines, intervalos, rangos y listas.
- Automatización diaria, semanal y mensual.
- Uso de date, tar, find, uptime, free y awk.
- Redirección mediante >> y 2>&1.
- Consulta de registros mediante journalctl.
- Permisos de ejecución mediante chmod.

## Comandos de referencia

```bash
crontab -e
crontab -l
systemctl status cron
journalctl -u cron.service
bash -n script.sh
```

## Procedencia de las soluciones

Los diez scripts son adaptaciones del material oficial de correcciones de MoureDev.
Se conservan como referencia educativa y no se contabilizan como scripts personales.

En backup_diario.sh se corrigió la comprobación del resultado de tar mediante una condición directa.

## Validación técnica

- Scripts de referencia incorporados: 10.
- Validaciones de sintaxis mediante bash -n: 10/10.
- Permisos de ejecución: 755.
- No se ejecutaron los scripts durante su incorporación al repositorio.
- No se instalaron nuevas tareas en crontab durante la documentación.

## Advertencias

Los scripts de backup y limpieza contienen operaciones de eliminación de archivos.
Se deben revisar sus rutas y efectos antes de ejecutarlos.
La validación sintáctica no garantiza su funcionamiento en todos los entornos.

## Resultado final

- Ejercicios oficiales: Completados según confirmación del estudiante.
- Test oficial: Aprobado (100%).
- Clase 49: Finalizada.
- Módulo 10: Finalizado.
