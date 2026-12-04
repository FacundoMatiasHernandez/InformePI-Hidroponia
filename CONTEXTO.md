# Contexto común del Proyecto Integrador

Última actualización: 12 de noviembre de 2026. Este archivo reúne las definiciones confirmadas por los estudiantes para que ambas cuentas de ChatGPT/Codex trabajen con el mismo estado del proyecto.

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

## Estado del informe

Versión 0.1: estructura completa por segmentos, contenido inicial y notas «Por completar». El PDF revisado tiene 53 páginas, mayormente destinadas a la estructura y al trabajo pendiente. No equivale a una entrega final.

La selección de tres asignaturas de los resúmenes es provisional. Faltan fuentes técnicas verificadas, calibraciones, pruebas, resultados, conclusiones y documentos de cátedra preparados para anexar. El registro de asistencia de IA debe mantenerse durante la redacción.

## Cómo actualizar este contexto

Registrar fecha, decisión del equipo y apartado afectado. Conservar la distinción entre función prevista, implementada y ensayada. El conocimiento de una cuenta de ChatGPT no sustituye la actualización de los archivos compartidos.
