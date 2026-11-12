# Informe del Proyecto Integrador de Ingeniería Electrónica

Arquitectura de control de granja hidropónica vertical modular para Smart City. Facundo Matías Hernández e Isaac Rodrigo Rodriguez, FCEFyN, Universidad Nacional de Córdoba.

Repositorio privado del informe en LaTeX. **Esta es la versión compartida vigente.** Cada integrante trabaja desde su computadora y su propia cuenta de ChatGPT/Codex, usando los mismos archivos de contexto.

## Leer el informe

[Abrir o descargar el PDF actual](pdf/Informe_PI_Hernandez-Rodriguez.pdf).

La versión inicial 0.1 contiene la estructura completa y notas visibles «Por completar». No es una entrega final. El documento principal es `main.tex`.

## Empezar a trabajar

1. Aceptar la invitación al repositorio desde la cuenta personal de GitHub.
2. Clonarlo con GitHub Desktop o con Git:

```powershell
git clone https://github.com/FacundoMatiasHernandez/InformePI-Hidroponia.git
cd InformePI-Hidroponia
```

3. Abrir **esa carpeta** como proyecto local en Codex. Cada integrante inicia sesión con su propia cuenta.
4. Pedir al asistente que lea `AGENTS.md`, `CONTEXTO.md`, `COLABORACION.md` y `PENDIENTES.md` antes de editar.
5. Trabajar en una rama por tarea y compartir los cambios mediante una solicitud de cambios o pull request (PR). Ver [el procedimiento completo](COLABORACION.md).

Si se usa ChatGPT web, adjuntar los archivos de contexto y el capítulo actualizado. Una conversación por sí sola no sincroniza los archivos del repositorio.

## Organización

| Ruta | Contenido |
| --- | --- |
| `main.tex` | Orden del documento completo |
| `config/` | Datos institucionales y formato |
| `preliminares/` | Portada, formularios institucionales y resúmenes |
| `capitulos/` | Capítulos 1 a 9 |
| `cierre/` | Resultados y Conclusiones sin número de capítulo |
| `bibliografia/fuentes.bib` | Bibliografía y referencias |
| `anexos/` | Anexos técnicos y de cátedra |
| `documentacion/` | Manual de estilo y guía de fuentes |
| `planificacion/` | Estructura, decisiones previas y registro de IA |
| `pdf/` | PDF compilado para lectura conjunta |
| `scripts/` | Compilación local |

Los borradores antiguos, las credenciales de HydroVision y los documentos originales firmados no forman parte de este repositorio.

## Compilar

Requiere XeLaTeX, Biber, latexmk, Times New Roman y Arial. En Windows puede usarse MiKTeX o TeX Live; latexmk requiere Perl. La instalación se realiza en cada computadora. El informe conserva las fuentes exigidas por el manual; no se incluyen archivos tipográficos en el repositorio.

En PowerShell, desde el repositorio:

```powershell
./scripts/compilar.ps1
```

El script compila en `build/` y actualiza `pdf/Informe_PI_Hernandez-Rodriguez.pdf` solamente si la compilación termina correctamente. Revisar las páginas afectadas antes de compartir el PDF.

Con herramientas instaladas en otro sistema:

```text
latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir=build main.tex
```

VS Code con LaTeX Workshop tiene una receta XeLaTeX incluida. La compilación directa de esa receta genera su PDF local; el script PowerShell actualiza además el PDF compartido.

## Overleaf

Se puede importar una copia de las fuentes en Overleaf y seleccionar XeLaTeX. En este flujo **GitHub sigue siendo la versión vigente**. Overleaf no está conectado automáticamente; no editar dos versiones por separado. Incorporar explícitamente cualquier cambio realizado allí mediante el procedimiento de colaboración.

## Entrega final

Completar segmentos, fuentes, calibraciones, ensayos y resultados. Revisar el manual, confirmar asignaturas y fecha, preparar anexos sin datos personales y completar firmas cuando corresponda. Resolver las notas antes de ocultarlas con `\borradorfalse`. Verificar la proporción de Marco Teórico y el peso máximo de 10 MB. Mantener el registro de IA.
