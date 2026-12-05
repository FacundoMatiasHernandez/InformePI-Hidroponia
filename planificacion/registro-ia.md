# Registro de asistencia de inteligencia artificial

Fecha: 12 de noviembre de 2026. Herramienta: ChatGPT/Codex de OpenAI. No se consigna un identificador de modelo que los autores no hayan verificado.

Consultas del usuario que originaron esta intervención:

1. Organizar y redactar el informe de Proyecto Integrador en Ingeniería Electrónica sobre una huerta hidropónica, siguiendo el manual y la SAT, con un flujo de trabajo en LaTeX y colaboración remota.
2. Incorporar tres HC-SR04 para los depósitos principal, de solución de pH y de nutrientes; un sensor resistivo superior como alarma; cuatro bombas con funciones de cultivo, pH, nutrientes y mezcla; y los sensores de las imágenes.
3. Tomar el sensor de luz del firmware, registrar control manual con automatización futura, alarma sin parada de bombas, ausencia de calibración por espera del kit buffer y productos todavía no adquiridos.
4. «ok quiero que organicemos como si fuera el proyecto integradoe n latex, luego iremos y mejorando los distintos segmentos».

Apartados afectados: configuración y estructura LaTeX; Introducción y transcripción de objetivos de la SAT; resúmenes español, inglés y portugués; borradores descriptivos de arquitectura, hardware, firmware y supervisión; pautas de desarrollo para teoría, validación, modelo experimental, Resultados, Conclusiones y anexos; tablas de organización y diagrama funcional.

No se generaron mediciones ni se ejecutaron ensayos sobre el prototipo en esta intervención. Las notas visibles «Por completar» distinguen el material pendiente. Los autores deberán revisar los textos y actualizar este registro a medida que se modifiquen los apartados. La referencia correspondiente está incluida en `bibliografia/fuentes.bib`.

## Preparación del repositorio compartido

El 12 de noviembre de 2026 se utilizó asistencia de ChatGPT/Codex para preparar el repositorio privado y redactar AGENTS.md, CONTEXTO.md, README.md, COLABORACION.md, INICIO_COMPANERO.md, PENDIENTES.md y el script de compilación. Solicitud: preparar el repositorio para trabajar en conjunto desde cuentas diferentes. No se modificaron mediciones ni resultados del informe.

## Relevamiento de cierre

El 4 de diciembre de 2026 se utilizó ChatGPT/Codex para relevar la información, los ensayos y la redacción que faltan para finalizar el informe. Se comparó el borrador LaTeX con el manual, los objetivos de la SAT y los antecedentes técnicos y registros locales. Se preparó la matriz y el plan de ensayos de `PENDIENTES.md` y se precisó el estado del sensor resistivo en `CONTEXTO.md`. Las prioridades son una propuesta de planificación. Los ensayos y las mediciones citados corresponden a evidencia previa.

## Incorporación de aportes del borrador HydroVision

El 5 de diciembre de 2026 se utilizó ChatGPT/Codex para «fijate si nos sirve algo de lo que agrego y anexalo». Se contrastó la versión 1.1 en Word con la SAT, el informe LaTeX, el repositorio WebHidroponia y los registros locales. Se incorporaron aportes en los resúmenes, Introducción, Fundamentos, Hardware, Firmware, Supervisión IoT, Validación, Modelo experimental, Resultados y Conclusiones. Los anexos I, IV y V reúnen las vistas de la placa, el diagrama de HydroVision, una reproducción de interfaz, los registros de banco y el plan de ensayos. La propuesta de control se ajustó a la configuración confirmada por el equipo. Esta intervención no generó mediciones ni ejecutó ensayos.

El borrador Word declara apoyo de ChatGPT/Codex (30 de noviembre al 1 de diciembre de 2026) para organizar el informe y las evidencias, traducir resúmenes y preparar el diagrama, la composición de las capas de cobre y las reproducciones de interfaz. Declara también apoyo de Claude Code (desde el 3 de diciembre de 2026) para contrastar el borrador con la SAT y los registros, revisar la redacción y las tablas, redactar la propuesta de control, regenerar el gráfico resistivo y preparar las fotografías en escala de grises. El equipo aportó las fotografías de la placa y los registros técnicos. Las consultas declaradas fueron armar el informe a partir del avance del proyecto y revisar y completar el borrador con los registros. No se dispone de identificadores de modelo verificados para esas intervenciones.

## Integración de la versión 1.1 en la rama de aportes

El 5 de diciembre de 2026 se utilizó Claude (Claude Code, Anthropic) a pedido de Isaac R. Rodríguez para armar una versión intermedia entre la rama `codex/facundo-aportes-hydrovision` y el borrador 1.1 en Word. Consulta: «tenemos que hacer un intermedio entre lo de Facu y nosotros». Cambios: se reemplazaron las 29 citas al borrador 1.1 por sus fuentes de origen (bitácora de desarrollo, archivos de la PCB, documentación de HydroVision, firmware, hojas de datos); se agregaron referencias a Vought et al. (2024), la PPS y dos Proyectos Integradores previos; se corrigieron nombres y fecha de portada; se desarrolló en el Capítulo 6 la estrategia automática propuesta (modos, reglas por bomba y protecciones) adaptada a tres depósitos, al sensor resistivo como aviso superior y a la reposición manual; se incorporó a E-03 el ajuste de caudal \(V=q\,t+V_0\); se aplicaron los puntos C05, C06, C08, C11, C18/C19 y R005-2 del feedback 005 de Codex; y el objetivo 8 se consignó como no alcanzado en esta etapa. No se agregaron mediciones nuevas: los valores citados provienen de registros ya documentados.

## Capítulo 7 y Anexo IV

El 5 de diciembre de 2026 se utilizó Claude (Claude Code, Anthropic; modelo Claude Opus 5.5, identificador `claude-opus-5-5` según los metadatos de la sesión) a pedido de Isaac R. Rodríguez. Consulta: «Compará el LaTeX actual con el Word v1.1 y las revisiones de Codex. Elegí un capítulo que puedas cerrar con la evidencia disponible y avanzá con la redacción en el .tex correspondiente». Se comparó el informe con la versión 1.1 y las revisiones de Codex y se eligió el Capítulo 7 porque su evidencia está completa en el repositorio WebHidroponia. Cambios: en el Capítulo 7 se agregó la evolución del desarrollo con la Tabla de etapas verificadas en el historial Git; se completaron arquitectura, comunicación, histórico, interfaz, alertas, cámara, despliegue y configuración a partir del código de la revisión 679baa5; se reemplazaron las dos notas «Por completar» por la descripción del comportamiento implementado y sus límites; y se agregó la Tabla de variables de configuración. En el Anexo IV se agregaron rutas, un lote JSON de ejemplo con valores ficticios y los datos para reproducir la instalación. Se agregó la referencia `historial-webhidroponia`. No se ejecutaron ensayos ni se generaron mediciones: el capítulo describe código y registros existentes. El cotejo con los archivos de origen, con archivo y línea, se dejó para la revisión de Codex en la entrega 007 del intercambio.
