# Contexto común del Proyecto Integrador

Última actualización: 5 de diciembre de 2026. Este archivo reúne las definiciones confirmadas por los estudiantes para que ambas cuentas de ChatGPT/Codex trabajen con el mismo estado del proyecto.

## Identificación

- Título: Arquitectura de control de granja hidropónica vertical modular para Smart City.
- Estudiantes: Facundo Matías Hernández e Isaac Rodrigo Rodriguez.
- Carrera: Ingeniería Electrónica, FCEFyN, Universidad Nacional de Córdoba.
- Director: Ing. Gabriel Gomez. Codirectores: Ing. Marcos Blasco e Ing. Mayco Nahuel Orellano.
- Guía: Manual de Estilo del Informe Final, versión 1.6, modificado en mayo de 2025. Copia incluida en `documentacion/`.
- Los diez objetivos de la SAT están transcritos en `capitulos/01-introduccion.tex`. El cumplimiento se documentará con evidencias; no se modifican para ajustarlos al avance actual.

## Configuración confirmada

Tres depósitos: uno principal, otro destinado a solución de corrección de pH y otro destinado a nutrientes. Hay tres HC-SR04, uno por depósito.

Un sensor resistivo en la parte superior del depósito principal está destinado exclusivamente a una alarma de nivel alto. No es el respaldo para estimar continuamente el volumen. No se le atribuye parada automática de bombas. No existe una bomba dedicada a reponer agua externa en el depósito principal.

Cuatro bombas peristálticas:

| Nombre funcional | Función |
| --- | --- |
| B-CULTIVO | Impulsar agua desde el depósito principal al caño superior donde se ubica el cultivo |
| B-PH | Transferir la solución de corrección de pH desde su depósito al principal |
| B-NUTRIENTES | Transferir nutrientes desde su depósito al principal |
| B-MEZCLA | Recircular el contenido del depósito principal para favorecer la mezcla |

Son nombres propuestos para el informe; la correspondencia con relés y GPIO todavía se debe registrar. Los modelos, alimentación y caudales de las bombas quedan por documentar.

Instrumentación adicional: DHT11, DS18B20, módulo PH-4502C, módulo TDS analógico, GY-49/MAX44009 y MH-Z19B. Para el sensor de luz se adopta el modelo mencionado en el firmware, por indicación expresa del usuario, y no el BH1750 de una tabla anterior. La plataforma principal de referencia es ESP32-S3. Los antecedentes incluyen ESP32-CAM.

## Estado actual

- Las bombas se controlan manualmente. La automatización se realizará posteriormente.
- HydroVision funciona dentro de la red local; todavía no tiene acceso desde redes externas ni integración Cloud acreditada.
- El último estado comunicado deja pendiente la calibración de pH y TDS. El relevamiento del 4 de diciembre encontró referencias eléctricas en seco y mojado del sensor resistivo, con una comprobación intermedia fallida como estimador lineal. Falta validar la alarma en el depósito y registrar la verificación de los demás canales. Ver [PENDIENTES.md](PENDIENTES.md).
- Los productos de corrección de pH y de nutrientes todavía no fueron seleccionados ni adquiridos.
- No hay datos aportados suficientes para afirmar precisión de medición, ahorro de agua o energía, regulación química o validación integral de cultivo.
- No se confirmó el alcance actual de los ensayos realizados en la huerta real, con o sin cultivo.
- El firmware de referencia conserva cinco canales ultrasónicos definidos, pero los sensores físicos declarados son tres.
- En la revisión 679baa5 de HydroVision, el firmware J17 Wi-Fi v3 solo adquiere el valor crudo del sensor resistivo en GPIO3. La web lo muestra como índice relativo entre las referencias en seco y mojado, aunque la comprobación a media inmersión rechazó esa conversión. La alarma de nivel alto no está implementada ni en el firmware ni en la web. La protección contra marcha en seco que proponía el borrador Word v1.1 no corresponde a un sensor montado en la parte superior del depósito y quedó descartada (revisión del 5 de diciembre de 2026).

## Decisiones de trabajo del 5 de diciembre de 2026

- Isaac decidió que la versión maestra del informe es el LaTeX de este repositorio. El borrador Word v1.1 queda congelado como antecedente y su contenido se integra aquí después de cotejarlo con los archivos originales.
- Reparto: Claude (Claude Code) prioriza los capítulos, redacta, integra las correcciones y compila. Codex revisa cada cambio contra la SAT, el manual, el código, las mediciones y las fotos, y deja cada observación con archivo, sección y evidencia. Facundo e Isaac confirman los datos del montaje y las decisiones de fondo.
- Mientras `codex/facundo-aportes-hydrovision` no esté integrada en `main`, las ramas de Claude parten de ella para conservar sus cambios, y sus pull requests se dirigen a esa rama. La integración en `main` sigue el flujo de `COLABORACION.md`.
- La revisión de Codex y las evidencias pedidas se intercambian en la carpeta `INTERCAMBIO_CLAUDE_CODEX` de la PC de Isaac. Las decisiones y los pendientes que afectan al informe se copian a este archivo y a `PENDIENTES.md`.

## Estado del informe

Versión intermedia del 5 de diciembre de 2026, rama `claude/integracion-v11`: integra los aportes de Facundo, el borrador Word v1.1 cotejado, el Capítulo 7 completo y las correcciones de la revisión 006 de Codex. Compila con XeLaTeX, Biber y MiKTeX 25.12 en Windows, con Times New Roman y Courier New incrustadas. El PDF tiene 69 páginas. El Capítulo 7 y el Anexo IV no tienen notas pendientes; el resto del informe conserva 56 notas «Por completar». No equivale a una entrega final.

La selección de tres asignaturas de los resúmenes es provisional. Faltan fuentes técnicas verificadas, calibraciones, pruebas, resultados, conclusiones y documentos de cátedra preparados para anexar. El registro de asistencia de IA debe mantenerse durante la redacción.

## Cómo actualizar este contexto

Registrar fecha, decisión del equipo y apartado afectado. Conservar la distinción entre función prevista, implementada y ensayada. El conocimiento de una cuenta de ChatGPT no sustituye la actualización de los archivos compartidos.
