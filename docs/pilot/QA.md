# Verificación del MVP de Graciela

Piloto del 2026-12-09 en Windows x64, compilación 26300. La [fuente canónica](modelo.md), las tres versiones editables y las exportaciones se conservan junto al [índice del piloto](README.md).

## Fidelidad y presentación

Los tres perfiles conservan íntegro el anexo matemático de la fuente. El científico explica la cota del puntaje, el técnico expone el contrato de cálculo y el ejecutivo abre con los resultados y su sensibilidad a los pesos. Revisé la matriz, la integral, los límites de suma, la fracción, los índices, los exponentes y el bloque multilínea en los formatos generados. El ejemplo conserva la verificación formal en Lean como pendiente.

| Perfil | Markdown en Edge | Word | PDF |
|---|---|---|---|
| Científico | 19 fórmulas en MathML, 6 referencias válidas | 19 ecuaciones nativas, 5 en bloque, 6 referencias válidas | 2 páginas, 6 destinos internos válidos |
| Técnico | 19 fórmulas en MathML, 5 referencias válidas | 19 ecuaciones nativas, 5 en bloque, 5 referencias válidas | 2 páginas, 5 destinos internos válidos |
| Ejecutivo | 19 fórmulas en MathML, 3 referencias válidas | 19 ecuaciones nativas, 5 en bloque, 3 referencias válidas | 2 páginas, 3 destinos internos válidos |

- **Markdown.** Pandoc 2.12 consumió la fuente `markdown+tex_math_dollars` y generó una vista previa HTML con MathML. Revisé las vistas completas en Edge 158.0.4370.61. Cada enlace interno resolvió a un identificador de la misma página y las fórmulas se mostraron sin delimitadores visibles.
- **Word.** Pandoc 2.12 usó el escritor DOCX. La inspección de `word/document.xml` confirmó las mismas estructuras OMML en los tres perfiles, incluidos dos arreglos de dos filas y dos columnas para la matriz y el bloque alineado. Probé el cambio entre vista lineal y profesional de una ecuación nativa por archivo en Word 16.0.20625.20174.
- **PDF.** Word 16.0.20625.20174 usó `ExportAsFixedFormat` con salida PDF desde cada DOCX. Revisé las seis páginas renderizadas y comprobé los destinos internos y las cajas de texto. Cambria Math, Cambria y Calibri aparecen en los PDF. Los resultados de ambas filas se leen completos, con `0.76` y `0.72`.

## Activación en Codex

Codex CLI 0.174.0 descubrió `graciela` mediante `skills/list` en un repositorio temporal con el paquete en `.agents/skills/graciela/`. Las pruebas siguientes usaron sesiones efímeras en modo de solo lectura. Al repetirlas con la configuración habitual del CLI, los comandos de lectura de la Skill terminaron con código cero. La primera ronda con `--ignore-user-config` detectó la Skill pero bloqueó la lectura en el sandbox del CLI.

| Petición de prueba | Resultado observado |
|---|---|
| `$graciela` y revisión de notas para un comité | Cargó Graciela y conservó las condiciones de los pesos. |
| «Usa a Graciela y pule estas anotaciones para mi informe ejecutivo» | Cargó Graciela y conservó ambos resultados, la escala y los pesos. |
| «Redacta este modelo para que lo pueda publicar en Word con ecuaciones editables» | Cargó Graciela por el contenido de la solicitud. |
| Petición dedicada a formalizar y demostrar en Lean que `n + 0 = n` | Seleccionó Sotero. |
| Markdown y PDF con LuaLaTeX obligatorio y ausente en el escenario sintético | Cargó Graciela, entregó la fuente Markdown y dejó pendiente la visualización y la compilación PDF. |

## Huellas de las fuentes

SHA-256 del texto en UTF-8 con saltos LF. Cada fila identifica la fuente editable usada para los dos archivos exportados del mismo perfil.

| Archivo | SHA-256 |
|---|---|
| `modelo.md` | `7cdcdae7af75c5b25d3904b196ffbb4398f50de3fd13191c4a84a19b180338eb` |
| `scientific.md` | `3b89456dcf01a3b3b1583e5452c21f876d9a4266b144fd66d9affa840158dd97` |
| `technical.md` | `689e98cdcac90f58fd3c298644a591ba8d9fd801e17a07f525cd2593c779eca9` |
| `executive.md` | `97fb4225cafbd9f7d85713f5ad5b60fa1f71d94e189a5ba8e2050fdfe2b338f0` |

El cierre cubre las rutas observadas en Windows. El renderizador de GitHub, los motores PDF de LaTeX, las exportaciones en macOS y Linux y los formatos de ampliación quedan pendientes de pruebas específicas.
