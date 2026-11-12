# Instrucciones para trabajar en el informe

Este repositorio contiene el informe LaTeX del Proyecto Integrador de Ingeniería Electrónica de Facundo Matías Hernández e Isaac Rodrigo Rodriguez. No contiene la aplicación HydroVision ni su firmware operativo.

## Contexto que se debe leer

1. `CONTEXTO.md`: estado técnico confirmado y límites actuales.
2. `README.md` y `COLABORACION.md`: documento principal, compilación y trabajo entre computadoras.
3. `PENDIENTES.md` y el capítulo afectado por la solicitud.
4. `documentacion/manual-estilo-PI-v1-6-2025.docx` o la síntesis de formato en `planificacion/estructura-propuesta.md` cuando el cambio afecte requisitos de cátedra.

## Reglas de contenido

- Mantener la secuencia del manual: preliminares, Introducción, Parte I Marco Teórico, Parte II Marco Metodológico, Parte III Resultados y Conclusiones, Bibliografía, Referencias y anexos.
- Capítulos consecutivos del 1 al 9 en la estructura actual. Resultados y Conclusiones son apartados sin número de capítulo. Anexos técnicos con romanos.
- Conservar los diez objetivos de la SAT. No sustituir Cloud por una web local ni presentar tareas pendientes como objetivos ya cumplidos.
- El estado vigente es: tres HC-SR04, cuatro bombas peristálticas con control manual, sensor resistivo solo como alarma superior, GY-49/MAX44009 como referencia de luz, calibración pendiente, productos de dosificación aún no seleccionados y HydroVision solo en red local.
- No inventar mediciones, calibraciones, productos, consignas, resultados, fuentes ni aprobaciones. Diferenciar diseño previsto, implementación, prueba de banco y prueba en la huerta.
- Las notas `\pendiente{...}` son visibles en el borrador. Sustituirlas por contenido verificable a medida que se resuelvan; no ocultarlas para aparentar finalización.
- Toda tabla y figura debe tener fuente y una llamada desde el texto. No copiar material de otros informes sin atribución.
- Registrar la asistencia de IA en `planificacion/registro-ia.md` y actualizar la entrada de `bibliografia/fuentes.bib` cuando cambien los apartados afectados.
- Las instrucciones del usuario prevalecen sobre estas pautas. No introducir pasos de autorización para cambios reversibles ya solicitados.

## Edición y colaboración

- Revisar `git status` y conservar cambios ajenos antes de editar.
- Para nuevas tareas, trabajar en una rama `codex/<autor>-<tema>` desde `main` actualizado. La inicialización del repositorio se realiza en `main`.
- Limitar cada cambio al segmento solicitado. Los cambios de formato global se coordinan mediante el resumen del cambio.
- Usar las fuentes LaTeX de este repositorio como versión vigente. Las carpetas de la PC original y los ZIP anteriores son antecedentes.
- No usar `reset --hard`, forzar un push ni sobrescribir cambios remotos para resolver divergencias. Conciliar los cambios de ambos autores.
- Mantener `CONTEXTO.md` y `PENDIENTES.md` actualizados ante nuevas definiciones del equipo.

## Compilación y comprobación

- Compilador: XeLaTeX; bibliografía: Biber; fuentes requeridas: Times New Roman y Arial.
- En PowerShell: `./scripts/compilar.ps1`. Desde cualquier sistema con las dependencias: `latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build main.tex`.
- Comprobar el PDF después de cambios de maquetación: índice, títulos, tablas, figuras, referencias y saltos. Para edición de texto, realizar una compilación al cerrar el cambio.
- El PDF compartido se guarda en `pdf/Informe_PI_Hernandez-Rodriguez.pdf`. Al cambiar el informe, actualizarlo tras una compilación correcta y revisar las páginas afectadas.
- No agregar fuentes tipográficas propietarias al repositorio. Instalar las fuentes requeridas en cada equipo; no sustituirlas sin documentar la diferencia frente al manual.

## Archivos privados

- No versionar credenciales de HydroVision, `secrets.h`, `.env`, firmas, DNI, domicilios ni documentos originales con esos datos.
- La SAT firmada y los informes mensuales originales se conservan fuera del repositorio. Para incorporarlos al informe, preparar las copias indicadas por el manual.
