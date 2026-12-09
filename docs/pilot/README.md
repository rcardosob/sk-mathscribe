# Piloto de Graciela

El [modelo de referencia](modelo.md) es un promedio ponderado con dos escenarios sintéticos. Cada versión cambia la presentación inicial y conserva el mismo anexo matemático y el estado de la evidencia.

| Perfil | Markdown | Word | PDF |
|---|---|---|---|
| Científico | [Fuente](scientific.md) | [DOCX](scientific.docx) | [PDF](scientific.pdf) |
| Técnico | [Fuente](technical.md) | [DOCX](technical.docx) | [PDF](technical.pdf) |
| Ejecutivo | [Fuente](executive.md) | [DOCX](executive.docx) | [PDF](executive.pdf) |

El portátil Windows del piloto produjo cada DOCX con Pandoc 2.12. Word 16.0.20625.20174 exportó el PDF desde ese DOCX. El visor elegido para Markdown fue una vista previa local generada por Pandoc con MathML para Edge. Las [rutas de exportación](../../graciela/references/format-workflows.md) describen cómo repetir el flujo.

T2.3 comprobó que las tres fuentes conservan el anexo, cada DOCX y su vista previa contienen 19 fórmulas, y cada PDF contiene dos páginas. Los resultados de QA se registran en T2.4.
