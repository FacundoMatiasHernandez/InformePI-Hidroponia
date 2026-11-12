# Descripción de referencia del sistema hidropónico

Actualización del 12 de noviembre de 2026 a partir de la descripción de los estudiantes, las dos imágenes de componentes y una consulta de la documentación y el firmware locales. Documento de planificación: no certifica instalación, calibración ni resultados de pruebas.

## Alcance confirmado por el usuario

HydroVision funciona dentro de la red local. El acceso desde fuera de esa red y la integración Cloud permanecen pendientes; no deben presentarse como funciones ya implementadas y validadas.

El sistema utiliza tres sensores ultrasónicos HC-SR04 para supervisar tres depósitos: uno principal y dos destinados a las soluciones de pH y nutrientes. Esta cantidad prevalece sobre las cantidades de compra mostradas en las imágenes o los canales reservados en versiones anteriores del código.

El depósito principal contiene el agua que se bombea hacia el caño superior donde se ubica el cultivo. Dispone además de una bomba dedicada a recircular su contenido para favorecer la mezcla. No se confirmó todavía la geometría completa del circuito hidráulico ni cómo retorna el agua del caño al depósito, por lo que no se asigna una técnica hidropónica específica.

Un sensor resistivo está ubicado en la parte superior del depósito principal y está destinado exclusivamente a generar una alarma por nivel alto. El usuario aclara que no hay una bomba dedicada a reponer agua desde una fuente externa en ese depósito; las bombas de aporte de pH y nutrientes tienen funciones distintas. No se atribuye a esta alarma una parada o inhibición automática de bombas ni una medición continua del volumen. Su ensayo funcional queda por documentar.

El usuario identifica las cuatro bombas como peristálticas. Sus modelos, tensiones, caudales y correspondencia con las salidas eléctricas quedan pendientes de documentar.

Las bombas se controlan actualmente de forma manual. La automatización se realizará en una etapa posterior; todavía no se acredita regulación automática ni dosificación autónoma.

Los sensores aún no fueron calibrados. El equipo espera un kit de soluciones buffer para la calibración de pH. La calibración de TDS y los restantes procedimientos de verificación quedan por documentar por separado. Las lecturas actuales no se presentarán como mediciones con precisión validada.

Los productos para corregir el pH y aportar nutrientes todavía no se adquirieron ni seleccionaron. Los depósitos auxiliares y sus bombas se describen por su función prevista, sin atribuirles una composición, concentración o ensayo químico ya realizado.

## Depósitos y medición de nivel

Los identificadores siguientes son descriptivos propuestos para el informe; no equivalen a nombres de canales o pines existentes en el firmware.

| Depósito | Contenido o función | Medición confirmada |
| --- | --- | --- |
| Principal | Agua o solución del sistema de cultivo; recepción de los aportes de dosificación | Un HC-SR04 para nivel general y un sensor resistivo superior para alarma por nivel alto |
| Solución de pH | Destinado a la solución de corrección de pH; producto aún no seleccionado ni adquirido | Un HC-SR04 para supervisar su nivel |
| Solución de nutrientes | Destinado a la solución de nutrientes; producto aún no seleccionado ni adquirido | Un HC-SR04 para supervisar su nivel |

## Bombas y recorridos funcionales

Los identificadores propuestos no asignan números de relé ni GPIO.

| Identificador propuesto | Función indicada por el usuario | Recorrido descrito |
| --- | --- | --- |
| B-CULTIVO | Alimentación de agua al cultivo | Depósito principal hacia el caño superior que contiene el cultivo |
| B-PH | Aporte de solución para corrección de pH | Depósito de solución de pH hacia el depósito principal |
| B-NUTRIENTES | Aporte de nutrientes | Depósito de nutrientes hacia el depósito principal |
| B-MEZCLA | Recirculación para favorecer la mezcla | Recirculación del contenido del depósito principal; conexiones exactas por documentar |

El usuario confirma que el accionamiento actual es manual y que se automatizará posteriormente. Las funciones de B-PH y B-NUTRIENTES describen el destino de esas bombas; no acreditan dosificación con productos, dado que estos todavía no se adquirieron. Quedan por definir las reglas de automatización, dosificación y mezcla, y por verificar las reglas de simultaneidad de la instalación vigente.

## Instrumentación identificada

Las imágenes son una lista de componentes y contienen cantidades de compra, conexiones ilustrativas y estados que podrían corresponder a una etapa anterior. No son un esquema eléctrico definitivo ni una prueba de validación. Se toma como fuente principal la aclaración actual del usuario para las cantidades y funciones expresamente descritas.

| Componente | Cantidad o situación conocida | Función a documentar |
| --- | --- | --- |
| HC-SR04 | Tres unidades confirmadas por el usuario | Nivel del depósito principal y de los dos depósitos auxiliares |
| Sensor de agua resistivo con salida analógica | Función y ubicación confirmadas por el usuario | Detección de nivel alto y emisión de alerta |
| DHT11 | Identificado en la imagen; cantidad instalada no precisada | Temperatura y humedad del ambiente, coherente con los campos del firmware |
| DS18B20 con sonda | Identificado en la imagen; firmware lo utiliza en el campo de temperatura de agua | Temperatura del agua; ubicación física y cantidad por confirmar |
| Módulo analógico TDS, rotulado también «EC» en la tabla | Identificado en la imagen y en el código local; calibración pendiente | Documentar la magnitud adquirida, unidades, calibración y cualquier conversión utilizada para mostrar EC |
| PH-4502C con electrodo | Identificado en la imagen; código local contempla una entrada de pH en ESP32; calibración pendiente por espera del kit buffer | Medición de pH; ubicación y resultados de calibración por documentar |
| GY-49/MAX44009 | Adoptado como referencia por indicación del usuario, siguiendo el firmware | Medición de iluminación; cantidad instalada y pruebas por documentar |
| MH-Z19B | Identificado en la imagen; firmware utiliza comunicación con un MH-Z19 | Monitoreo de CO₂; ubicación y pruebas por documentar |

La imagen muestra ejemplos de conexionado con Arduino. Eso no acredita que se utilice un Arduino adicional en el prototipo. El código local consultado define adquisición de pH en ESP32-S3; confirmar el esquema físico antes de incluirlo como definitivo.

## Contraste con la implementación local

Archivos consultados, sin modificarlos:

- `Repositorio de la aplicación WebHidroponia (separado de este informe): firmware/tesis_huerta_j17_wifi_v3/README.md`.
- `Repositorio de la aplicación WebHidroponia (separado de este informe): firmware/tesis_huerta_j17_wifi_v3/sensores_j17.h`.

Hallazgos para conciliar con la configuración física:

1. La documentación identifica una plataforma ESP32-S3 y cuatro salidas para bombas. No se asignan aquí esas salidas a las funciones hidráulicas porque falta confirmar la correspondencia.
2. El firmware conserva definiciones y almacenamiento para cinco canales ultrasónicos. El usuario confirma tres sensores físicos: los canales reservados no deben contarse como sensores instalados.
3. La imagen identifica el sensor de luz como GY-302/BH1750, mientras el firmware describe el lector como GY-49/MAX44009. El usuario indicó tomar el modelo del firmware: se adopta GY-49/MAX44009 para el informe. La tabla de la imagen queda como antecedente desactualizado en ese punto.
4. El README describe accionamiento por pulsos de 1 a 10 segundos o continuo, enclavamiento de una sola bomba a la vez y ausencia de dosificación automática. El usuario confirma el control manual actual y la automatización futura. Los detalles de esa versión no demuestran por sí solos qué firmware está cargado ni qué ensayos físicos se realizaron.
5. El código incluye lecturas de pH y TDS. El usuario confirma que todavía no se calibraron los sensores y que se espera un kit buffer. No existe evidencia aportada de precisión validada ni de regulación automática de esas variables.
6. El usuario confirma que el sensor resistivo se destina solo a una alarma. Falta verificar su correspondencia con las condiciones y alertas implementadas en la aplicación vigente y documentar su prueba.

## Incorporación a los capítulos del informe

- **Capítulo 4 Requerimientos y arquitectura:** tres depósitos, supervisión de nivel, cuatro funciones de bombeo, alerta de nivel alto y acceso actual por red local. Separar requisitos alcanzados y pendientes.
- **Capítulo 5 Hardware:** ubicación de cada sensor, recorridos hidráulicos, bombas, alimentación, interfaces y esquema vigente. Presentar las cuatro funciones con nombres inequívocos y su correspondencia con las salidas reales.
- **Capítulo 6 Firmware y control:** documentar el accionamiento manual actual, la alarma de nivel alto y los mecanismos realmente comprobados. Separar explícitamente la automatización futura y los procedimientos de dosificación pendientes.
- **Capítulo 7 Supervisión e IoT:** visualización local, datos, órdenes, alertas e histórico comprobados. Acceso externo y Cloud como pendientes hasta demostrar su funcionamiento.
- **Capítulo 8 Validación:** separar pruebas de banco, pruebas en la huerta y pruebas de control; incluir el contraste de la alarma con una condición real de nivel alto y la evaluación de los sistemas de dosificación, cuando existan.
- **Capítulo 9 Modelo experimental:** describir la configuración finalmente ensamblada y sus instrucciones reales de operación.
- **Resultados y Conclusiones:** no atribuir ahorro de agua o energía, precisión de dosificación o corrección automática del pH sin datos que lo sostengan.

## Estado actual y trabajo pendiente

| Aspecto | Estado confirmado | Pendiente |
| --- | --- | --- |
| Sensor de luz de referencia | GY-49/MAX44009, siguiendo el firmware por indicación del usuario | Registrar cantidad instalada y pruebas |
| Bombas | Accionamiento manual | Diseñar, implementar y validar automatización |
| Sensor resistivo superior | Función de alarma únicamente | Documentar implementación y ensayo de activación |
| Calibración | Sensores todavía sin calibrar; kit buffer en espera | Ejecutar y registrar calibraciones y verificaciones pertinentes |
| Solución de pH y nutrientes | Productos todavía no seleccionados ni adquiridos | Selección, documentación y ensayos posteriores |
| HydroVision fuera de la red local | Todavía no disponible | Despliegue y validación del acceso externo |
| Validación del sistema completo | No precisada en esta actualización | Distinguir pruebas de banco y pruebas en la huerta, con registros |

La aclaración sobre calibración no responde todavía si se realizaron ensayos integrales en la huerta. Mantener ese punto abierto sin asumir que hubo o no hubo cultivo. Las consignas y reglas de dosificación se definirán posteriormente con el diseño y sus fuentes, sin inventarlas al redactar.

Para completar después el capítulo de hardware se necesitarán modelos y alimentación de las bombas, esquema/pinout definitivo, disposición de los sensores, dimensiones de depósitos y cañería y recorrido de retorno. No son necesarios para mantener la segmentación ya propuesta.

## Borrador de descripción general para desarrollar en el informe

El prototipo se organiza alrededor de un depósito principal y dos depósitos auxiliares destinados a las soluciones de corrección de pH y de nutrientes. Tres sensores ultrasónicos HC-SR04 permiten supervisar el nivel de los depósitos. Un sensor resistivo situado en la parte superior del depósito principal está destinado a generar una alarma por nivel alto. El sistema incorpora cuatro bombas peristálticas con funciones de alimentación del cultivo, aporte de solución de pH, aporte de nutrientes y recirculación del contenido del depósito principal. La instrumentación contempla, además, sensores de temperatura y humedad ambiente, temperatura del agua, pH, TDS, iluminación y CO₂. En la etapa actual, las bombas se accionan manualmente y HydroVision permite la supervisión dentro de la red local. La calibración de los sensores, la selección de los productos de dosificación, la automatización del proceso y el acceso desde redes externas forman parte del trabajo pendiente.

## Procedencia y asistencia de IA

Fuentes de esta actualización: descripción del usuario del 12 de noviembre de 2026; imágenes `codex-clipboard-9427cc74-abb3-4ef1-8448-69334fadbefa.png` y `codex-clipboard-ec86630a-4c2b-4157-b250-572bbb439204.png`; archivos locales citados arriba. Se utilizó asistencia de ChatGPT/Codex para organizar esa información y detectar diferencias entre la descripción física y la documentación del software. Consulta del usuario: aclarar la composición del sistema e indicar qué información adicional se necesita. Este contenido debe revisarse por los estudiantes antes de incorporarlo al informe y registrarse en la declaración de asistencia de IA que exige el manual.
