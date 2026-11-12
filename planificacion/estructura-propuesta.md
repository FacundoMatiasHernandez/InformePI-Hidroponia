# Organización del informe del Proyecto Integrador

Propuesta de trabajo del 12 de noviembre de 2026 para Facundo Matías Hernández e Isaac Rodrigo Rodriguez.

Título de referencia de la SAT: **Arquitectura de control de granja hidropónica vertical modular para Smart City**.

Esta propuesta organiza el informe según el Manual de Estilo versión 1.6, modificado en mayo de 2025, y la SAT compartida. La secuencia principal procede del manual; la cantidad y los títulos de los capítulos técnicos son una propuesta editorial que puede ajustarse sin alterar esa secuencia. No certifica el cumplimiento del borrador LaTeX existente ni acredita resultados experimentales.

## Documentos de referencia

- Manual: `documentacion/manual-estilo-PI-v1-6-2025.docx`.
- Instructivo, en la misma carpeta: exige respetar la secuencia y el contenido del modelo; aclara que los textos rojos indican qué debe contener cada parte.
- SAT: `SAT original conservada fuera del repositorio`, 12 páginas.
- Antecedentes de trabajo: chat «Buscar herramienta para informe», chat «Configurar ESP32 en Arduino», carpeta `informe-huerta-hidroponica` y contexto de traslado en `handoff_hidroponia`.

La SAT establece lo propuesto; los archivos y chats muestran antecedentes de implementación en momentos distintos. Para describir el prototipo final se necesitarán la versión vigente del hardware y software y sus pruebas. Una función presente en código o en un simulador no equivale a una función validada sobre la huerta.

## Secuencia del informe

### Páginas preliminares

Mantener este orden. Cada bloque comienza en hoja nueva según el modelo, salvo los elementos que integran la misma hoja de resumen.

1. **Portada.** Universidad, facultad, carrera, denominación del Proyecto Integrador, título en negrita, mayúsculas y entre comillas, estudiantes, director, codirectores, ciudad y mes/año. Debe ocupar una hoja; cuenta como página i, pero no muestra el número. No trasladar automáticamente DNI y datos de contacto desde la SAT: no aparecen como campos de la portada modelo.
2. **Reverso o contrapágina en blanco según la presentación impresa del modelo.** El manual identifica el reverso de tapa para la versión tipo libro. Resolver la disposición de las hojas en blanco al preparar la edición; no omitir las hojas institucionales que siguen.
3. **Hoja del Tribunal Evaluador.** Texto del modelo, nombres de estudiantes y espacios para nota, firmas y fecha. Conservar como formulario hasta que corresponda completarlo; no declarar una aprobación inexistente.
4. **Conformidad del director.** Declaración del modelo sobre finalización del trabajo y condiciones para tramitar la defensa; completar y firmar en la instancia correspondiente.
5. **Dedicatoria.** Breve y directa.
6. **Agradecimientos.** Breves y directos.
7. **Resumen y datos asociados en español.** Menos de 400 palabras, informativo, sin juicios de valor, interpretaciones ni críticas. El modelo pide todo en una hoja: resumen, área temática, asignaturas y cinco palabras clave o frases cortas en minúsculas, separadas por comas. Hasta dos áreas y dos o tres asignaturas ordenadas por incidencia. La SAT indica Industrial y Control, pero enumera cuatro asignaturas: habrá que seleccionar dos o tres para esta hoja con criterio académico.
8. **Abstract.** Traducción al inglés del resumen y sus campos: Thematic area, Subjects y Key Words.
9. **Resumo.** Traducción al portugués del resumen y sus campos: Área Temática, Assuntos y Palavras Chaves. El modelo lo incluye y no lo identifica como opcional.
10. **Índice.** Generado automáticamente.
11. **Lista de Tablas.** Generada automáticamente.
12. **Lista de Figuras.** Generada automáticamente.
13. **Lista de Símbolos y Convenciones.** Magnitudes, unidades, siglas y convenciones realmente utilizadas.

### Capítulo 1 Introducción

Comenzar con un párrafo que explique qué encontrará el lector. La introducción no debe adelantar resultados ni conclusiones. Incluir los títulos solicitados por el manual:

- **1.1 Antecedentes breves del problema.** Agricultura urbana, hidroponía y antecedentes institucionales relevantes; reservar la comparación extensa para el capítulo 2.
- **1.2 Relevancia de trabajo.** Interés para Ingeniería Electrónica, uso de recursos y aplicaciones domésticas o comunitarias.
- **1.3 Motivación para la elección del tema.** Razones del equipo y marco institucional, con hechos confirmados.
- **1.4 Formulación del problema.** Qué variables se necesitan observar o regular y qué problema de integración resuelve la arquitectura.
- **1.5 Objetivo General y Objetivos Específicos.** Mantener la trazabilidad con los diez objetivos específicos de la SAT. Diferenciar los objetivos aprobados de cualquier ajuste posterior documentado.
- **1.6 Metodología utilizada para lograr los objetivos propuestos.** Síntesis del proceso de relevamiento, diseño, construcción, integración y validación; el detalle irá en el Marco Metodológico.
- **1.7 Orientación al lector de la organización del texto.** Breve recorrido por las partes y los capítulos.

### Parte I Marco Teórico

Desarrollo conceptual propio apoyado en fuentes, sin copiar compilaciones extensas. No anticipar ni remitir al Marco Metodológico; el manual sí permite remitir a anexos. En esta propuesta, el estado del arte forma parte del Marco Teórico y cuenta para su límite de extensión.

**Capítulo 2 Estado del arte y antecedentes**

- 2.1 Hidroponía urbana, agricultura vertical y Smart City.
- 2.2 Soluciones de monitoreo y control en agricultura inteligente.
- 2.3 Arquitecturas IoT y alternativas tecnológicas reportadas en la literatura.
- 2.4 Antecedentes académicos e institucionales vinculados con el tema.
- 2.5 Comparación de antecedentes y necesidades identificadas.

Usar el trabajo de PPS y los PI mencionados en la SAT como antecedentes, tras consultar sus fuentes. La SAT marca «continuidad de PPS: no»: describir la relación como antecedente, no como continuidad formal acreditada.

**Capítulo 3 Fundamentos de instrumentación control y comunicaciones**

- 3.1 Principios del sistema hidropónico y variables relevantes.
- 3.2 Medición de temperatura, humedad, nivel, flujo, pH y conductividad eléctrica; CO₂ si forma parte del alcance finalmente documentado.
- 3.3 Acondicionamiento de señales, adquisición y calibración; error, precisión e incertidumbre según corresponda.
- 3.4 Sistemas embebidos, conversión analógica/digital e interfaces.
- 3.5 Fundamentos de control, actuación, alarmas y tratamiento de fallos.
- 3.6 Comunicación inalámbrica, intercambio de datos, supervisión y registro histórico.

Incluir solamente teoría que ayude a comprender las decisiones y evaluaciones del proyecto. La selección de componentes concretos, sus pines y las decisiones adoptadas pertenecen a la Parte II.

### Parte II Marco Metodológico

Aquí se documenta qué se hizo, cómo se hizo y con qué se hizo. Los capítulos continúan la numeración del Marco Teórico. Cada capítulo comienza con un párrafo de orientación.

**Capítulo 4 Requerimientos y arquitectura del sistema**

- 4.1 Alcance del prototipo y contexto de uso.
- 4.2 Requerimientos funcionales y técnicos con identificadores verificables.
- 4.3 Variables, rangos y criterios de aceptación con sus fuentes.
- 4.4 Alternativas consideradas y justificación de la selección.
- 4.5 Arquitectura general y diagramas de bloques.
- 4.6 Distribución de funciones entre microcontrolador, servidor e interfaz; flujos de datos y órdenes.
- 4.7 Modularidad, escalabilidad, restricciones y tratamiento de fallos.

**Capítulo 5 Diseño y construcción del hardware y de la unidad hidropónica**

- 5.1 Estructura física, módulos y circuito hidráulico en la medida de la participación del equipo.
- 5.2 Selección del microcontrolador y componentes.
- 5.3 Sensores, interfaces y acondicionamiento.
- 5.4 Alimentación, consumo previsto y protecciones eléctricas.
- 5.5 Actuadores y etapas de potencia.
- 5.6 Esquemáticos, placa de interconexión o PCB y conectores según lo efectivamente construido.
- 5.7 Integración mecánica, montaje y lista de materiales con costos fechados.

**Capítulo 6 Firmware y estrategias de control**

- 6.1 Organización del firmware y secuencia de ejecución.
- 6.2 Muestreo, conversión, filtrado y calibración.
- 6.3 Estados del sistema y modos de operación disponibles.
- 6.4 Algoritmos de control y reglas de actuación; parámetros y justificación.
- 6.5 Estrategias para el uso de agua y energía y cómo se evaluarán.
- 6.6 Comunicaciones, reconexión y sincronización de órdenes.
- 6.7 Alarmas, interbloqueos y respuesta ante fallos.

**Capítulo 7 Plataforma de supervisión y comunicación IoT**

- 7.1 Arquitectura de software de HydroVision.
- 7.2 Comunicación con el microcontrolador y modelo de datos.
- 7.3 Registro histórico y consulta de mediciones.
- 7.4 Interfaz de supervisión, visualización, alertas y funciones de control realmente disponibles.
- 7.5 Integración de cámara y sus limitaciones.
- 7.6 Despliegue y acceso remoto: distinguir acceso en la red local, acceso por Internet y servicios Cloud.
- 7.7 Configuración, autenticación y manejo de credenciales, sin publicar secretos.

La cámara queda inicialmente como sección de este capítulo; se puede separar si su desarrollo justifica un capítulo propio. La SAT exige integración Cloud: disponer de una web local no basta para acreditar ese objetivo.

**Capítulo 8 Integración y procedimiento de validación**

- 8.1 Integración de subsistemas y versión del prototipo ensayado.
- 8.2 Plan de ensayos y relación entre objetivos, requerimientos y pruebas.
- 8.3 Instrumental, condiciones y procedimientos de medición.
- 8.4 Pruebas de sensores y calibración.
- 8.5 Pruebas de actuadores, control y fallos.
- 8.6 Pruebas de conectividad, supervisión, histórico y cámara.
- 8.7 Ensayos en la unidad hidropónica y evaluación del uso de recursos.
- 8.8 Tratamiento de datos, repetibilidad, errores e incertidumbre cuando corresponda.

Este capítulo explica los procedimientos. Los resultados globales y su interpretación se reúnen en los apartados posteriores. Identificar por separado pruebas de simulación, de banco y en la huerta real.

**Capítulo 9 Descripción del modelo experimental**

Es el último capítulo del Marco Metodológico, siguiendo el modelo de la cátedra.

- 9.1 Prototipo terminado e identificación de su configuración.
- 9.2 Funcionalidades disponibles y límites operativos.
- 9.3 Instalación, puesta en marcha y parada.
- 9.4 Manual de instrucciones y operación de la interfaz.
- 9.5 Mediciones disponibles, verificación de funcionamiento y mantenimiento.

Describir el equipo en su estado final. No repetir toda la historia del diseño ni presentar funcionalidades pendientes como terminadas.

### Parte III Resultados y Conclusiones

**Resultados**, como apartado individual sin número de capítulo y en hoja nueva.

- Síntesis de resultados apoyada en las pruebas documentadas.
- Desempeño de adquisición, actuación y control.
- Estabilidad de las comunicaciones y de la supervisión.
- Integración y funcionamiento de la unidad hidropónica.
- Costos, modularidad y posibilidades de réplica, con evidencia proporcional a cada afirmación.
- Evaluación de agua, energía e impacto potencial: distinguir mediciones propias, estimaciones y antecedentes bibliográficos.
- Matriz de cumplimiento de objetivos y requerimientos, indicando también cumplimientos parciales y pendientes.

**Conclusiones**, como apartado individual sin número de capítulo y en hoja nueva.

- Resultados obtenidos en relación con la SAT.
- Conclusión general.
- Aporte a la Ingeniería Electrónica o al campo de aplicación.
- Alcances, limitaciones, recomendaciones y continuidad posible.

Las conclusiones responden al problema y a los objetivos; no son un resumen del índice ni del proceso de trabajo.

### Fuentes y anexos

Después de Conclusiones, mantener este orden:

1. **Bibliografía.** Solamente libros físicos o electrónicos con ISBN.
2. **Referencias.** Artículos, sitios web, hojas de datos, apuntes, documentación técnica y demás fuentes que no sean libros. Numeración continua desde Bibliografía. Incorporar la identificación de las partes realizadas con asistencia de IA y qué se preguntó para obtenerlas, conforme al manual.
3. **Anexos técnicos**, numerados con romanos y cada uno en hoja nueva. Propuesta inicial: Anexo I, esquemáticos y planos; Anexo II, componentes y hojas de datos pertinentes; Anexo III, firmware y algoritmos complementarios; Anexo IV, API, despliegue y configuración; Anexo V, protocolos y registros completos de ensayos; Anexo VI, costos y cálculos complementarios. Unificar o reducir según el material real. Evitar duplicar el manual de operación del capítulo 9. Para código extenso, el manual prevé un archivo complementario; acordar el soporte de entrega actual con la cátedra.
4. **Anexo del Proyecto Integrador.** Primero la SAT aprobada y luego los informes de avance mensuales entregados, ordenados por fecha. El manual exige retirar datos personales y firmas en estas copias anexadas. Conservar los originales firmados por separado; la firma requerida para la entrega del informe final es una exigencia distinta.

## Correspondencia con los objetivos específicos de la SAT

La siguiente tabla resume los objetivos; el capítulo 1 conservará su formulación aprobada.

| Objetivo | Desarrollo previsto | Evidencia que habrá que reunir |
| --- | --- | --- |
| 1 Estado del arte de hidroponía urbana e IoT | Capítulo 2 | Fuentes consultadas y comparación de antecedentes |
| 2 Requerimientos de una huerta vertical modular escalable y de bajo costo | Capítulos 4 y 5 | Especificaciones, justificación, modularidad y costos fechados |
| 3 Caracterización de variables críticas | Capítulos 3, 4, 5 y 8 | Rangos, criterios de selección y caracterización de cada variable |
| 4 Arquitectura basada en ESP32 | Capítulos 4, 5 y 6 | Diagramas, selección y configuración del sistema embebido |
| 5 Adquisición de datos con sensores compatibles | Capítulos 5, 6 y 8 | Circuitos, calibraciones y registros de pruebas |
| 6 Lógica de control automático | Capítulos 6 y 8 | Algoritmos, parámetros y respuesta experimental |
| 7 Estrategias de uso eficiente de agua y energía | Capítulos 6 y 8; Resultados | Estrategias implementadas y evaluación con referencia de comparación explícita |
| 8 Plataforma Cloud y supervisión con histórico | Capítulo 7 y pruebas del 8 | Despliegue, acceso remoto, registros y recuperación del histórico |
| 9 Evaluación funcional y operativa | Capítulos 8 y 9; Resultados | Procedimientos, datos, estabilidad y precisión del control |
| 10 Impacto potencial y aplicabilidad Smart City | Resultados y Conclusiones | Análisis fundamentado de aplicabilidad y límites de las estimaciones |

La SAT menciona flujo en el objetivo general y pH y conductividad en los específicos; el anexo presenta CO₂ como opcional. Confirmar el tratamiento final de cada variable. No omitir una exigencia de la SAT porque un borrador anterior no la haya implementado, ni afirmar que una variable está regulada cuando solamente está monitoreada.

## Requisitos de formato y entrega

- A4; texto Arial 11 o Times New Roman 11.
- Márgenes: izquierdo 3 cm; superior, inferior y derecho 2,5 cm. El archivo Word tiene configuraciones internas que no coinciden completamente con esa instrucción: adoptar como referencia el requisito escrito del manual.
- Interlineado 1,5 en el cuerpo; notas y citas textuales a espacio simple.
- Bibliografía y referencias: espacio simple dentro de cada entrada y 1,5 entre párrafos.
- Capítulos: negrita, 14 puntos; secciones: negrita, 12; subsecciones: normal, 12; cuerpo: normal, 11.
- El manual pide tres espacios después de títulos y entre texto e imágenes/tablas. Traducirlo a una separación tipográfica uniforme y revisar visualmente su correspondencia con el modelo, sin introducir líneas vacías a mano.
- Informe completo en escala de grises; preparar doble faz cuando corresponda imprimir. Algunos diagramas pueden ir apaisados.
- Numeración romana en preliminares. La portada cuenta como i y no muestra número. Numeración arábiga desde el capítulo 1 y capítulos consecutivos a través de las partes.
- Todas las tablas y figuras deben incluir identificación de fuente; citar la referencia cuando sea externa. Mantener además llamadas claras desde el texto y referencias cruzadas automáticas.
- Cada capítulo comienza con un párrafo que describa su contenido.
- Extensión del Marco Teórico: **MT ≤ 0,30 × (MM + Resultados + Conclusiones)**, medida en hojas de esas partes. No equivale al 30 % del informe completo. Ejemplo: con 60 hojas entre MM, Resultados y Conclusiones, el MT admite hasta 18.
- Entrega final en PDF con firmas del director y estudiantes y peso máximo de 10 MB. Nombre indicado: `Informe PI Hernandez-Rodriguez versión x-x.pdf`, ajustando apellidos y versión definitiva.
- La impresión es optativa según este manual, que indica consultar por cambios.

## Implementación propuesta en LaTeX y trabajo remoto

**Overleaf como documento compartido principal entre los estudiantes**, con invitación al compañero y revisión por secciones. Permite colaboración en tiempo real. Usar XeLaTeX y `fontspec` para seleccionar una de las fuentes requeridas, preferentemente Times New Roman. La configuración de fuente por sí sola no garantiza el formato completo: también deben fijarse títulos, márgenes, interlineado, numeración y bibliografía.

Mantener un archivo `.tex` por capítulo o bloque y una biblioteca `.bib` común, con `main.tex` como ensamblador. Separar Bibliografía y Referencias mediante clasificación explícita de entradas y numeración continua. Anexos con romanos y Resultados/Conclusiones sin número de capítulo, aunque aparezcan en el índice.

Estructura de carpetas a adoptar al reorganizar el documento:

```text
main.tex
config/             formato y datos institucionales
preliminares/       portada, hojas institucionales y resúmenes
capitulos/          introducción, marco teórico y marco metodológico
cierre/             resultados y conclusiones
anexos/             anexos técnicos y anexo de la cátedra
figuras/            imágenes y diagramas preparados en grises
bibliografia/       archivo de fuentes
planificacion/      índice propuesto, pendientes y registro de asistencia de IA
```

Elegir una única versión compartida vigente. Si se prepara un cambio local, intercambiar un paquete identificado por versión o archivos concretos y evitar la edición simultánea de esos mismos archivos hasta incorporarlo. Descargar respaldos periódicos del proyecto. Git puede añadirse al flujo si ambos lo manejan; no es imprescindible para empezar ni debe asumirse que la sincronización con Overleaf está configurada.

Distribución inicial orientativa, a confirmar por ambos: Hernández puede coordinar el capítulo de plataforma y comunicaciones; Rodriguez, hardware y montaje. Los dos deben revisar objetivos, arquitectura, control, pruebas, resultados y conclusiones. Esta distribución parte de lo expresado en antecedentes del chat y no reemplaza la autoría y revisión conjunta.

Documentación oficial consultada el 12 de noviembre de 2026:

- Colaboración: https://docs.overleaf.com/collaborating/collaborating-in-overleaf
- Invitaciones: https://docs.overleaf.com/collaborating/sharing-a-project
- XeLaTeX y fuentes: https://www.overleaf.com/learn/latex/XeLaTeX

## Diferencias detectadas en la base existente

La carpeta `informe-huerta-hidroponica` contenía una base previa. Tras la solicitud del usuario de organizar el documento en LaTeX, se creó la versión 0.1 en `main.tex`, con un PDF de revisión y archivos separados por segmento. La siguiente tabla conserva el diagnóstico que motivó la reorganización; los cambios y el destino del material anterior se registran en [Migración LaTeX](migracion-latex.md).

| Elemento actual | Ajuste necesario para seguir el manual |
| --- | --- |
| `report` de 12 puntos, `lmodern`, `oneside` | Texto de 11 puntos en fuente admitida; preparar la disposición requerida para doble faz |
| Márgenes superior e inferior de 2,8 cm | Fijarlos en 2,5 cm |
| Portada fuera de la cuenta y reinicio romano posterior | Contar portada como i sin imprimir su número |
| Resumen, área temática y abstract separados | Consolidar la hoja española según el modelo y añadir Resumo con sus campos |
| Hoja del tribunal sin una hoja separada de conformidad del director | Añadir la conformidad con el texto institucional |
| Capítulos técnicos sin separación explícita de partes | Incorporar Parte I, Parte II y Parte III |
| Introducción con otros títulos | Incorporar los siete títulos pedidos por el manual |
| Pruebas y conclusiones como capítulos numerados | Mantener procedimientos en MM y separar Resultados y Conclusiones sin número |
| Falta de un último capítulo dedicado al modelo experimental | Incorporar descripción final, funcionamiento e instrucciones |
| Una sola bibliografía | Separar libros con ISBN de las demás referencias con numeración continua |
| Anexos técnicos mediante letras | Numerar los anexos con romanos |
| Ausencia de anexo de cátedra en el ensamblado | Añadir SAT e informes mensuales preparados según el manual |
| Enlaces azules y material gráfico potencialmente en color | Preparar la salida íntegramente en grises |
| Texto técnico de etapas anteriores | Contrastar componentes, pines, funciones, ensayos y versiones con el estado definitivo |

## Orden recomendado para redactar

1. Congelar una descripción del prototipo vigente y reunir esquemas, versiones de software, fotos, calibraciones y registros de pruebas.
2. Redactar primero el Marco Metodológico, comenzando por requerimientos, arquitectura y desarrollo real. El manual recomienda comenzar por MM, Resultados y Conclusiones para dimensionar luego la teoría.
3. Elaborar procedimientos y tablas de evidencia; completar Resultados a medida que existan datos, sin inventar mediciones.
4. Redactar las conclusiones sobre los objetivos efectivamente evaluados.
5. Ajustar el Marco Teórico a los conceptos necesarios y al límite de extensión.
6. Revisar Introducción, redactar el resumen final y traducirlo al inglés y portugués.
7. Completar hojas institucionales, fuentes y anexos; verificar visualmente el PDF y las condiciones de entrega.

## Información necesaria para continuar

La información disponible alcanza para esta segmentación. Las aclaraciones posteriores del usuario quedaron organizadas en [Descripción de referencia del sistema](descripcion-del-sistema.md): tres HC-SR04, sensor resistivo exclusivamente como alarma superior, cuatro bombas de accionamiento manual, sensor de luz GY-49/MAX44009 siguiendo el firmware y HydroVision limitado a la red local. La calibración, la selección y adquisición de productos de pH y nutrientes y la automatización permanecen pendientes. Ese documento distingue lo confirmado de los aspectos todavía pendientes de pruebas o aclaración.

Para avanzar con la redacción técnica hacen falta:

- Completar el hardware definitivo ya descrito: alimentación, esquema y pinout vigentes, recorrido hidráulico y modelos de bombas. Para la luz se adopta GY-49/MAX44009, según la indicación del usuario de tomar el firmware como referencia.
- Estado de cada función y ensayo: implementado, probado en banco, probado en la huerta o pendiente; fechas y evidencias disponibles.
- Alcance vigente frente a la SAT: especialmente pH, conductividad, flujo, CO₂, ahorro de recursos y Cloud; cualquier modificación formalmente acordada.
- Ubicación del código que se considere versión de referencia y registros de mediciones, sin incluir secretos en el informe.
- Confirmación de que el manual de mayo de 2025 sigue siendo la guía aplicable o de cualquier instrucción posterior de la cátedra.
- Decisión práctica sobre el espacio compartido y las dos o tres asignaturas que figurarán en los resúmenes.

## Registro inicial de asistencia de inteligencia artificial

El 12 de noviembre de 2026 se utilizó ChatGPT/Codex como asistencia para leer y comparar el manual, la SAT y antecedentes del proyecto, y proponer la segmentación del informe y un flujo de trabajo en LaTeX. Solicitud del usuario: organizar los apartados del informe final respetando la guía de la cátedra y facilitar el trabajo remoto entre dos estudiantes. Esta intervención no produjo resultados experimentales ni redactó como definitivas las secciones técnicas. Si se incorpora esta organización o redacción al informe, registrar la intervención en Referencias con la herramienta y el modelo efectivamente identificados, fecha, apartados afectados y consulta realizada; no copiar como propia la identificación del modelo que aparece solamente como ejemplo en el manual.
