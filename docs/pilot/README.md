# Piloto de Graciela

El [modelo de referencia](modelo.md) es un promedio ponderado con dos escenarios sintéticos. Cada versión cambia la presentación inicial y conserva el mismo anexo matemático y el estado de la evidencia.

| Perfil | Markdown | Word | PDF | HTML | PowerPoint |
|---|---|---|---|---|---|
| Científico | [Fuente](scientific.md) | [DOCX](scientific.docx) | [PDF](scientific.pdf) | [HTML](scientific.html) | [PPTX](scientific.pptx) |
| Técnico | [Fuente](technical.md) | [DOCX](technical.docx) | [PDF](technical.pdf) | [HTML](technical.html) | [PPTX](technical.pptx) |
| Ejecutivo | [Fuente](executive.md) | [DOCX](executive.docx) | [PDF](executive.pdf) | [HTML](executive.html) | [PPTX](executive.pptx) |

El portátil Windows del piloto produjo cada DOCX con Pandoc 2.12. Word 16.0.20625.20174 exportó el PDF desde ese DOCX. El visor elegido para Markdown fue una vista previa local generada por Pandoc con MathML para Edge. Las [rutas de exportación](../../graciela/references/format-workflows.md) describen cómo repetir el flujo.

La [evidencia de QA](QA.md) documenta la fidelidad, la presentación, la edición de ecuaciones en Word y las pruebas de activación.

Para usar el paquete en otro proyecto, coloca la carpeta [graciela](../../graciela/) en `.agents/skills/` de ese proyecto. En una sesión de Codex CLI de ese proyecto puedes seleccionar `$graciela`, escribir «usa a Graciela» o pedir una tarea de escritura matemática por su objetivo. [Guía de descubrimiento de Skills en Codex](https://learn.chatgpt.com/docs/build-skills#where-codex-loads-local-skills)

La [integración con Sotero](sotero-integration.md) documenta la verificación Lean de las propiedades generales y los dos escenarios exactos. El [paquete Lean del piloto](lean/WeightedIndex/Scenarios.lean) enlaza sus declaraciones y auditoría.
