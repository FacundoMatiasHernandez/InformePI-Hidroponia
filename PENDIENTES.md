# Relevamiento para el cierre del Proyecto Integrador

**Revisión del 5 de diciembre de 2026.** El informe LaTeX incorporó la documentación de la PCB fabricada, el tablero local y los registros de banco disponibles. Restan los ensayos definitivos y las verificaciones detalladas en este relevamiento. Lo principal es documentar el montaje real, validar sensores y bombas, ensayar la huerta integrada y resolver los objetivos de la SAT sobre control automático, nube y uso de recursos. Los estados reflejan la evidencia disponible en ambos repositorios y los registros consultados. Para completar los anexos, recuperar el proyecto KiCad y su paquete de fabricación, el registro serie original del 16 de agosto, el archivo de la segunda ventana Wi-Fi del 11 de noviembre y la salida de las pruebas automáticas. Vincularlos con su revisión, fecha y condiciones antes de programar repeticiones.

## Diferencias localizadas al 5 de diciembre de 2026

Surgen de comparar este informe con el borrador Word v1.1, las revisiones de Codex y los archivos originales. Cada una indica quién la resuelve.

| Tema | Diferencia y evidencia | Resuelve |
| --- | --- | --- |
| Sensor resistivo | Montaje declarado: parte superior del depósito principal, solo alarma de nivel alto (este `CONTEXTO.md` y `planificacion/descripcion-del-sistema.md`). Ensayado: solo en banco, el 10/11; distingue seco de mojado y la conversión lineal fue rechazada. Implementado en 679baa5: lectura cruda en GPIO3 e índice relativo en la web, sin alarma. El Word v1.1 lo usaba como protección contra marcha en seco, lo que no corresponde a un sensor superior: quedó descartado. | Facundo e Isaac: confirmar altura de montaje y conexión a GPIO3 en la unidad actual. Implementar la alarma y ensayar E-02. |
| Ventana Wi-Fi del 11/11 | Resuelta el 5/12 según la revisión 006 de Codex (C21). El Anexo V, Resultados y la referencia `bitacora-hydrovision` usan la ventana de 20:22:58 a 20:24:16 que conserva `runtime-state.json` (SHA-256 `45a492d6…`). La ventana de 17:55:57 a 17:57:15 del resumen de Facundo solo se menciona, porque su archivo original no se localizó. | Facundo: si conserva el archivo de las 17:55 (computadora, fecha y huella), agregarlo; entonces se documentan ambas ventanas en renglones separados. |
| Hojas del tribunal y del director | `config/formato.tex:58–61` oculta la nota de reserva al desactivar el modo borrador, aunque el texto de ambas hojas es afirmativo (revisión 006 de Codex, C20). | Antes de la versión final: formalizar ambas hojas y cotejarlas con el Manual. Mientras tanto, compilar la copia de trabajo en modo borrador. |
| Unidad de PCB fotografiada | Las fotos F03 y F12 del Anexo I corresponden a la familia de la revisión del 21/09. No identifican la tanda de fabricación ni vinculan la unidad con las mediciones del 08/11 (H20b). | Facundo e Isaac: confirmar qué unidad se fotografió y cuál se midió. |
| Rangos de alarma de HydroVision | Los rangos que clasifican lecturas como críticas provienen del tablero de demostración de abril (`server.js`, igual que en 1aa4bb0). No son consignas del cultivo. | Equipo: reemplazarlos por rangos fundados al definir los criterios de E-04 o rotularlos como referencia. |
| Registro de larga duración | HydroVision guarda 40 muestras por canal, unos 80 s, y reemplaza el archivo en cada ingesta. E-05 y E-08 necesitan exportación o un registrador externo. | Desarrollo antes de E-05. |

## Evidencia que se puede recuperar

| Evidencia | Qué aporta y qué falta verificar |
| --- | --- |
| [HydroVision y firmware J17 Wi-Fi v3](https://github.com/FacundoMatiasHernandez/WebHidroponia/commit/679baa5719f7903a5f9bbd4d4c99cfec0d6cb409) | Arquitectura ESP32-S3, Wi-Fi/HTTP, Node.js e interfaz de operación. La publicación reportó 136 pruebas de software aprobadas en un clon limpio. Hay confirmaciones de órdenes y estados eléctricos de salidas, incluso una verificación de cuatro salidas apagadas. Para acreditar bombeo hacen falta observación física y caudal medido. Confirmar qué revisión opera hoy en la huerta. |
| Historial local del 11/11, `data/runtime-state.json` de WebHidroponia | Contiene ambiente, temperatura de agua, luz, CO₂ y dos canales ultrasónicos con valores válidos en los 40 reportes del tramo guardado. El tercer canal registró 32 valores numéricos y ocho inválidos, con distancias de 139,8 a 353 cm. El pH figura con error, y el TDS y la EC estimada corresponden a una entrada saturada. Usar el registro como evidencia de telemetría parcial, identificando configuración y fecha. |
| Referencias locales del resistivo y [documentación Wi-Fi](https://github.com/FacundoMatiasHernandez/WebHidroponia/blob/679baa5/app/docs/esp32-wifi-control.md) | Hay referencias eléctricas en seco y mojado, con una comprobación intermedia fallida para la escala lineal. Sirven como antecedente para validar el aviso por contacto a una altura definida. La escala relativa de respuesta eléctrica no acredita altura ni volumen. Falta registrar la activación y el restablecimiento de la alarma en el depósito. |
| [Ensayos de visión](https://github.com/FacundoMatiasHernandez/WebHidroponia/blob/679baa5/app/docs/plant-vision-validation.md) | Hay capturas exploratorias de una planta y ensayos de patrones artificiales en tablet. También hubo una verificación posterior con la cámara desconectada. Recuperar capturas y condiciones identificadas para describir el método. Verificar la cámara en el montaje final y reportar los ensayos de tablet como simulación. |
| SAT firmada, informe de avance de junio–julio y borrador LaTeX | Definen alcance, objetivos y formato. Hay una copia del informe junio–julio y un borrador de julio. Confirmar cuáles se enviaron y si existen otros meses, cambios de alcance o una prórroga vigente. |

## Datos que hay que levantar

| Tema | Qué reunir | Dónde va |
| --- | --- | --- |
| Montaje e hidráulica | Fotos generales y de detalle. Medidas de estructura, caños y depósitos, capacidad útil, ubicación de sensores, recorrido hacia el cultivo, retorno y mezcla. Confirmar técnica hidropónica, especie, etapa y condiciones si hubo cultivo. | Capítulos 4, 5 y 9. Anexo I. |
| Inventario, alimentación y costos | Modelo, cantidad y ubicación de ESP32, cámara, sensores, bombas, relés o drivers, fuentes y protecciones. Tensiones y corrientes reales, esquema, lista de materiales y costos fechados. | Capítulo 5. Anexos I, II y VI. |
| Mapa físico de sensores y bombas | Vincular cada HC-SR04 con depósito, GPIO y canal de HydroVision. Vincular cada bomba con su función, relé, GPIO y polaridad. J17 v3 documenta GPIO39, 40, 47 y 41 con polaridades activas baja, baja, alta y baja. Confirmar la correspondencia física. El firmware define cinco canales ultrasónicos y el equipo declaró tres sensores. | Capítulos 5 a 7. Anexo I. |
| Versiones y configuración | Identificar firmware cargado, revisión del servidor, ubicación y frecuencia por variable, formato y unidades de datos, reglas de alarmas e históricos. Guardar configuraciones de referencia sin credenciales. | Capítulos 6, 7 y 9. Anexos III y IV. |
| Criterios y química | Confirmar si se reparó la pista o pad del canal de pH, si llegó el kit buffer y si se adquirieron corrector y nutrientes. Definir variables a medir, estimar y regular, consignas, tolerancias y criterios de aceptación según el cultivo y las fuentes. Confirmar si hay sensor de flujo y cómo se documentará EC. | Capítulos 3, 4, 6 y 8. |

## Ensayos a realizar o recuperar

**P1** documenta el prototipo actual. **P2** requiere decisiones de alcance o desarrollo adicional. **P3** cubre funciones complementarias si forman parte del informe. Los IDs E-01 a E-06 retoman el [plan inicial](capitulos/08-validacion.tex). E-07 a E-12 amplían el relevamiento.

| ID / prioridad | Qué probar | Evidencia para cerrar |
| --- | --- | --- |
| E-01 / P1 | Los **tres HC-SR04**, uno por depósito, en varios niveles conocidos y con lecturas repetidas. Incluir circulación, pérdida de eco o interferencia relevante. | Tabla con distancia y nivel de referencia, error, dispersión y lecturas inválidas. Documentar la geometría antes de convertir a volumen. |
| E-02 / P1 | **Alarma de nivel alto** al subir y bajar el agua cerca del sensor resistivo. Repetir y observar salpicaduras y recuperación. | Altura o condición de disparo, señal cruda, demora, registro de aviso y restablecimiento. El alcance definido por el equipo es de alarma. |
| E-03 / P1 | **Cuatro bombas**, una por vez con agua y altura de trabajo real. Medir volumen por pulso y caudal repetido. Ensayar parada individual y general, enclavamiento, pérdida de enlace y reinicio. Probar continuo si la bomba admite ese régimen. | Video o registro de respuesta física por bomba, caudal y dispersión, tiempos de parada y estado en la web. Contrastar el tiempo de corte observado con lo previsto en el firmware. |
| E-04 / P1 | Comprobar señal de **pH** tras revisar la conexión. Calibrar con buffers adecuados y verificar con una referencia independiente. Caracterizar **TDS** con patrón o instrumento apropiado y cotejar **EC** con un conductímetro en el rango de interés. | Datos crudos, ajuste, referencia, temperatura, repeticiones y error. Si EC se deriva de TDS, documentar fórmula, factor y rango verificado. |
| E-05 / P1 | Telemetría e histórico de **HydroVision local** durante una corrida y ante una caída controlada de enlace o servidor. Verificar órdenes y avisos. | Serie con fecha, versión, muestras recibidas y esperadas, cortes y tiempos de recuperación. Exportar o registrar datos antes de que se pierdan del historial reciente. |
| E-07 / P1 | Verificar temperatura y humedad ambiente, temperatura de agua, luz y CO₂ contra referencias disponibles. | Lecturas emparejadas y condiciones, modelo y especificaciones del instrumento, desviación y límites. Si falta una referencia adecuada, registrar el ensayo como funcional. |
| E-08 / P1 | Corrida de la **huerta integrada con agua**, desde arranque hasta parada, con retorno, mezcla, nivel, fugas o desborde y telemetría. Incorporar una corrida con cultivo si se incluye desempeño de cultivo en el alcance. | Bitácora con configuración, duración, condiciones, incidencias, reposición y lecturas. Fotos o video. Dejar explícito si hubo cultivo. |
| E-06 / P2 | **Modo automático** según variables y consignas acordadas. Comprobar respuesta ante perturbación, estabilidad y reacción a pérdida de enlace o lecturas inválidas. Validar sensores y caudales antes de habilitar dosificación. | Serie temporal de consigna, lectura, orden y respuesta, con error, tiempo de estabilización y límites del control. Distinguir variables reguladas y monitoreadas. |
| E-09 / P2 | **Flujo de agua**. Confirmar si incluirán medición continua conforme al objetivo general. Si se instala un instrumento, cotejarlo con un método de referencia. | Esquema, rango y errores del instrumento o alcance acordado con el director. Medir litros por tiempo en banco caracteriza el caudal de la bomba. |
| E-10 / P2 | **Supervisión Cloud** con datos actuales e históricos y prueba desde una red externa. Verificar recuperación ante cortes. | Servicio y arquitectura, acceso externo fechado, registros de adquisición y recuperación del histórico. |
| E-11 / P2 | **Agua y energía**. Medir agua repuesta o consumida, horas de operación y energía del conjunto con una referencia de comparación y condiciones registradas. | Litros y Wh o kWh por período, método, condiciones y límites de comparación. Si solo hay línea de base, indicar qué mejora quedó sin cuantificar. |
| E-12 / P3 | **ESP32-CAM y visión**, si se incluye. Verificar imagen y video en la huerta. Si se evalúa detección, usar imágenes independientes de las utilizadas para ajustar el algoritmo, con referencia anotada. | Fotos, condiciones, versión, detecciones y casos de error o descarte. Identificar por separado la evidencia de tablet y de cultivo real. |

Guardar por ensayo la fecha y hora, responsables, versión del montaje, condición inicial, instrumento, repeticiones, criterio de aceptación, datos crudos, resultado y limitaciones. Una cabecera para los registros puede ser la siguiente.

```text
ensayo,fecha_hora,montaje_version,variable,condicion,referencia,lectura,unidad,repeticion,criterio,resultado,archivo_evidencia,observaciones
```

## Cumplimiento de la SAT

| Objetivo | Estado con la evidencia revisada y qué falta |
| --- | --- |
| 1. Estado del arte | Pendiente de redacción. Comparar trabajos y tecnologías con fuentes técnicas y antecedentes institucionales consultados. |
| 2. Requerimientos, modularidad y costo | Parcial. Completar aceptación, dimensiones, capacidad, inventario, costos y condiciones de ampliación. |
| 3. Caracterizar variables críticas | Parcial. Verificar nivel, temperatura, humedad, pH y EC. El objetivo general también menciona flujo. |
| 4. Arquitectura con ESP32 | Implementación respaldada por código y telemetría. Falta documentar versión, selección y diagramas del montaje definitivo. |
| 5. Adquisición con sensores | Parcial. Hay ingesta funcional. Verificar todos los canales instalados, en particular pH y el tercer ultrasónico. Cuantificar precisión donde haya referencia. |
| 6. Control automático | Pendiente. Hay accionamiento manual. Falta implementar y validar la regulación contemplada en el alcance acordado. |
| 7. Uso de agua y energía | Pendiente de evaluación. Definir la estrategia, su comparación y las mediciones. |
| 8. Supervisión Cloud | No alcanzado en esta etapa, como figura en Resultados. Hay supervisión local. Falta integrar y probar desde fuera de la red el acceso a datos actuales e históricos. |
| 9. Desempeño, conexión y precisión | Parcial. Hay pruebas de software y telemetría breve. Faltan ensayos físicos integrados, recuperación y precisión del control. |
| 10. Impacto potencial y aplicación Smart City | Pendiente de análisis. Fundamentar costo, superficie, consumo, replicabilidad y contexto de uso con datos y fuentes. |

Revisar con el director el alcance de automatización, Cloud, flujo y comparación de recursos. Cualquier cambio con respecto a la SAT debe quedar documentado y, cuando corresponda, acordado con la cátedra.

## Redacción, anexos y entrega

| Apartado | Trabajo de cierre |
| --- | --- |
| Preliminares e Introducción | Confirmar fecha, datos institucionales y dos o tres asignaturas en orden de incidencia. Completar dedicatoria, agradecimientos, motivación, relevancia, antecedentes y metodología efectiva. Actualizar el resumen con los resultados y alinear inglés y portugués. Revisar palabras clave, listas y siglas. |
| Marco Teórico | Desarrollar estado del arte y fundamentos de hidroponía, instrumentación, control e IoT con fuentes verificadas. Revisar antecedentes académicos de la SAT. El manual limita el Marco Teórico al 30% de las páginas de Marco Metodológico, Resultados y Conclusiones sumados. |
| Marco Metodológico | Completar los capítulos 4–9 con el montaje y su selección, esquemas, firmware, software, procedimientos realizados y manual del modelo experimental. Incorporar fotos, diagramas y tablas con fuente. Identificar diferencias entre propuesta y montaje. |
| Resultados y Conclusiones | Presentar resultados con tablas y gráficos e incorporar matriz de los diez objetivos. Redactar conclusiones, limitaciones y aporte a partir de la evidencia. Mantener ambos apartados independientes. |
| Bibliografía, referencias y anexos técnicos | Completar libros con ISBN cuando corresponda y demás referencias por separado, con numeración corrida. Registrar usos de IA y consultas. Añadir esquemas, planos, fichas, código o versión, API, registros de pruebas y costos. |
| Anexo de cátedra | Incorporar SAT aprobada y todos los informes mensuales efectivamente entregados, en orden cronológico, en copias sin datos personales ni firmas según el manual. |
| Cierre formal | Confirmar fecha de aprobación, plazo y eventuales prórrogas o instrucciones posteriores. Coordinar con el director la conformidad y la revisión de formato. Verificar firmas, PDF A4 en grises, paginación, índice, resumen de menos de 400 palabras, nombre reglamentario y máximo de 10 MB. La planilla de tareas y el manual difieren sobre impresión. Confirmar la modalidad con la cátedra. |

## Orden de trabajo propuesto

1. Confirmar qué se hizo desde noviembre, recuperar registros y levantar el montaje definitivo. Acordar con el director el alcance de automatización, Cloud, flujo y evaluación de recursos.
2. Priorizar los ensayos de banco con agua. Empezar por pH, ultrasonido, alarma y caudal de las cuatro bombas, con registro simultáneo de HydroVision.
3. Redactar arquitectura, hardware, software y teoría con lo ya documentado mientras se ejecutan calibraciones y pruebas. Completar las funciones pendientes y correr el montaje integrado.
4. Cerrar Resultados y Conclusiones, después los tres resúmenes, los anexos y la revisión de entrega.

Para actualizar el estado con los autores, preguntar primero si se reparó y calibró pH, qué pruebas de sensores y bombas ya hicieron con agua, si la huerta completa circuló y si hubo cultivo, y qué avances hay en automatización o nube.

Fuentes de trabajo. [Manual de estilo v1.6](documentacion/manual-estilo-PI-v1-6-2025.docx), [objetivos de la SAT](capitulos/01-introduccion.tex), [plan de validación](capitulos/08-validacion.tex), [revisión de HydroVision de noviembre](https://github.com/FacundoMatiasHernandez/WebHidroponia/commit/679baa5719f7903a5f9bbd4d4c99cfec0d6cb409), registros locales de telemetría y nivel, chat «Configurar ESP32 en Arduino» y «Tilde de Tareas para Estudiantes» del compilado de la cátedra.
