# Graciela — Mathematical Communication Engineering

Graciela es una Agent Skill para Codex que ayuda a redactar, adaptar, revisar y publicar documentos matemáticos. Conserva el significado de la fuente mientras adapta la explicación a públicos científicos, técnicos o ejecutivos.

Graciela es independiente y complementaria a la Skill Sotero: Graciela se ocupa de la comunicación y publicación; Sotero se ocupa de la formalización y verificación matemática con Lean. Una buena presentación no constituye una demostración formal.

## Capacidades

- Redacción y revisión de notación, supuestos, dominios, unidades y fórmulas.
- Adaptación editorial a los perfiles Scientific, Technical y Executive.
- Workflows para Markdown, DOCX, PDF, HTML autónomo y PowerPoint (PPTX).
- Control de calidad matemática, estructural y visual, con limitaciones y evidencia declaradas.
- Publicación de modelos y resultados de Sotero sin cambiar su estado de verificación.

Graciela coordina las herramientas disponibles en el entorno; no incluye conversores propios ni instala dependencias. La ruta concreta depende del formato solicitado. Consulta [preflight](graciela/references/preflight.md) y [workflows de formato](graciela/references/format-workflows.md) antes de exportar.

## Instalar en un proyecto Codex

1. Copia la carpeta [`graciela/`](graciela/) de este repositorio al proyecto donde quieras usar la Skill.
2. Déjala en esta ruta del proyecto destino: `.agents/skills/graciela/`.
3. Inicia o actualiza la sesión de Codex y pide una tarea matemática, escribe «usa a Graciela» o invócala como `$graciela`.

La definición principal está en [`graciela/SKILL.md`](graciela/SKILL.md). Las exportaciones requieren que el entorno tenga las herramientas compatibles con el formato y visor elegidos. Para PDF compuesto con LaTeX, instala Tectonic siguiendo el [preflight](graciela/references/preflight.md) y usa la ruta Markdown → `.tex` → PDF de los [workflows](graciela/references/format-workflows.md). Tectonic descarga los paquetes LaTeX que falten en la primera compilación. Las recetas describen alternativas; no todas las herramientas son necesarias para todos los formatos.

## Validación

El alcance validado del piloto comprende Windows y macOS para las rutas y versiones especificadas. Consulta el [registro de QA](docs/pilot/QA.md) y el [plan de implementación](docs/MCE_Implementation_Plan_v0.1.md).

## Estructura del repositorio

- [`graciela/`](graciela/) — paquete instalable de la Skill, referencias y plantillas.
- [`docs/`](docs/) — especificación, diseño, plan de implementación y evidencia del piloto.
- [`docs/pilot/`](docs/pilot/) — fuentes, exportaciones de referencia y registro de QA e integración con Sotero.

## Licencia

Este proyecto se distribuye bajo la [licencia MIT](LICENSE).
