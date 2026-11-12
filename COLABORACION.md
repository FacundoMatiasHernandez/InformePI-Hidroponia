# Trabajo entre las dos computadoras

Cada integrante utiliza su cuenta de GitHub y su cuenta de ChatGPT/Codex. Los archivos y decisiones compartidos viven en este repositorio. No hace falta compartir contraseñas ni trasladar los historiales completos de las conversaciones.

## Primera vez

Aceptar la invitación y clonar el repositorio desde GitHub Desktop o Git. Abrir la carpeta clonada en Codex. Para redactar, comenzar con el mensaje de `INICIO_COMPANERO.md`.

## Una rama por tarea

Antes de actualizar o cambiar de rama, revisar `git status`. Si existen cambios sin guardar, conservarlos antes de continuar; no descartarlos para obtener una copia limpia.

Desde `main` sin cambios locales pendientes:

```powershell
git switch main
git pull --ff-only origin main
git switch -c codex/isaac-hardware
```

El nombre es un ejemplo. Para otra tarea usar, por ejemplo, `codex/facundo-supervision`. No reutilizar una rama de una tarea ya integrada.

Pedir a Codex un cambio concreto: «Desarrollar la sección 5.3 con estos datos y actualizar el registro de IA». El asistente debe leer el contexto vigente y limitar el cambio al segmento indicado.

## Compartir el cambio

1. Revisar las diferencias y compilar el informe.
2. Revisar las páginas modificadas del PDF.
3. Agregar explícitamente los archivos cambiados, incluido el PDF actualizado, y crear un commit con un mensaje descriptivo. Evitar agregar archivos privados o salidas temporales.
4. Publicar la rama:

```powershell
git push -u origin codex/isaac-hardware
```

5. Abrir en GitHub una pull request dirigida a `main`. Explicar qué apartado cambió, qué evidencia se incorporó y si compiló.
6. Revisar el cambio entre ambos e integrarlo cuando esté listo. La rama `main` conserva el documento integrado.

GitHub Desktop permite hacer estos pasos desde su interfaz. Codex también puede ayudar con los comandos cuando se le solicite.

## Recibir lo que hizo el compañero

Después de que el cambio esté integrado, volver a `main` y actualizar:

```powershell
git switch main
git pull --ff-only origin main
```

Luego crear una rama nueva para la siguiente tarea. Si otra tarea sigue en una rama abierta, incorporar `origin/main` en esa rama y conciliar conflictos; no forzar el reemplazo de archivos del compañero.

## Reparto de trabajo

Trabajar preferentemente en capítulos diferentes. Para editar al mismo tiempo un archivo compartido como `config/formato.tex`, `main.tex` o la bibliografía, acordar quién lo modifica en esa tarea. Revisar de forma conjunta arquitectura, resultados y conclusiones para mantener coherencia.

## Contexto entre cuentas

Actualizar `CONTEXTO.md` cuando se confirme un cambio del prototipo y `PENDIENTES.md` cuando cambie el avance. Registrar la asistencia de IA. El otro ChatGPT podrá leer la misma información al actualizar su copia; no hay que confiar en que conozca este chat.

## Respaldos y versiones

Cada commit conserva una versión de los archivos compartidos. El PDF de `pdf/` debe corresponder a las fuentes que se están compartiendo. Para entregas identificadas pueden crearse etiquetas de versión, evitando renombrar muchas copias del mismo capítulo.

El contenido sigue siendo de sus autores. No se añadió una licencia pública de reutilización.
