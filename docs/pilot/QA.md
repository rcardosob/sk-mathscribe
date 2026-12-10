# Verificación del MVP de Graciela

Piloto del 2026-12-09 en Windows x64, compilación 26300. La [fuente canónica](modelo.md), las tres versiones editables y las exportaciones se conservan junto al [índice del piloto](README.md).

## Fidelidad y presentación

Los tres perfiles conservan íntegro el anexo matemático de la fuente. El científico explica la cota del puntaje, el técnico expone el contrato de cálculo y el ejecutivo abre con los resultados y su sensibilidad a los pesos. Revisé la matriz, la integral, los límites de suma, la fracción, los índices, los exponentes y el bloque multilínea en los formatos generados. La corrida de integración del 2026-12-10 incorpora los resultados formales descritos en el registro de [integración con Sotero](sotero-integration.md).

| Perfil | Markdown en Edge | Word | PDF |
|---|---|---|---|
| Científico | 19 fórmulas en MathML, 6 referencias válidas | 19 ecuaciones nativas, 5 en bloque, 6 referencias válidas | 2 páginas, 6 destinos internos válidos |
| Técnico | 19 fórmulas en MathML, 5 referencias válidas | 19 ecuaciones nativas, 5 en bloque, 5 referencias válidas | 2 páginas, 5 destinos internos válidos |
| Ejecutivo | 19 fórmulas en MathML, 3 referencias válidas | 19 ecuaciones nativas, 5 en bloque, 3 referencias válidas | 2 páginas, 3 destinos internos válidos |

- **Markdown.** Pandoc 2.12 consumió la fuente `markdown+tex_math_dollars` y generó una vista previa HTML con MathML. Revisé las vistas completas en Edge 158.0.4370.61. Cada enlace interno resolvió a un identificador de la misma página y las fórmulas se mostraron sin delimitadores visibles.
- **Word.** Pandoc 2.12 usó el escritor DOCX. La inspección de `word/document.xml` confirmó las mismas estructuras OMML en los tres perfiles, incluidos dos arreglos de dos filas y dos columnas para la matriz y el bloque alineado. Probé el cambio entre vista lineal y profesional de una ecuación nativa por archivo en Word 16.0.20625.20174.
- **PDF.** Word 16.0.20625.20174 usó `ExportAsFixedFormat` con salida PDF desde cada DOCX. Revisé las seis páginas renderizadas y comprobé los destinos internos y las cajas de texto. Cambria Math, Cambria y Calibri aparecen en los PDF. Los resultados de ambas filas se leen completos, con `0.76` y `0.72`.

## Ampliación a HTML en Windows

Pandoc 2.12 produjo los tres informes desde las mismas fuentes con la plantilla de Graciela y MathML integrado. En Edge 158 se abrió cada archivo desde disco con HTTP y HTTPS bloqueados. Cada informe conserva 19 fórmulas, cinco en bloque. Las 19 anotaciones TeX coincidieron con la fuente al normalizar los espacios. Los enlaces internos resolvieron sus destinos en los tres perfiles (6, 5 y 3 respectivamente).

El árbol de accesibilidad de cada documento expuso una región principal, siete encabezados y 19 expresiones MathML. Se verificó la disposición con anchos de 1100 y 375 píxeles CSS, y con el contenido ampliado al 200 % a 1100 píxeles. Las páginas y las fórmulas cabían en el ancho disponible. La inspección visual de los tres informes cubrió fracciones, sumatorias, matriz, integral y bloque alineado. La prueba de accesibilidad cubre la estructura expuesta por Edge. El uso con lector de pantalla queda sin evaluar.

## Ampliación a PowerPoint en Windows

Pandoc 2.12 generó tres presentaciones con ocho diapositivas cada una. Para reproducir la división, parte del Markdown de cada perfil e inserta un encabezado de nivel dos antes del segundo párrafo introductorio. Usa «Evidencia del ejemplo», «Comprobación del cálculo» o «Condiciones para la decisión» según el perfil. Exporta con la receta PPTX de Graciela. La primera exportación con ambos párrafos en una diapositiva recortaba texto.

PowerPoint 16.0.20625.20174 renderizó las 24 diapositivas finales. La revisión visual confirmó la lectura completa de las introducciones, condiciones y resultados. En cada archivo las 19 estructuras OMML coincidieron con las del DOCX de referencia. Los 6, 5 y 3 enlaces de los perfiles científico, técnico y ejecutivo apuntan a la diapositiva de la ecuación indicada. En una copia temporal de cada archivo se cambió el primer peso de 0.6 a 0.5 dentro de PowerPoint. Tras guardar, la inspección del archivo confirmó el valor modificado dentro de la ecuación nativa. Las presentaciones entregadas conservan los pesos originales.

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

SHA-256 del texto en UTF-8 con saltos LF. Cada fila identifica la fuente editable usada para generar los entregables del mismo perfil: en el MVP fueron DOCX y PDF; tras la ampliación y la corrida final con evidencia Sotero son DOCX, PDF, HTML y PPTX (12 exportaciones regeneradas desde estas mismas fuentes).

| Archivo | SHA-256 |
|---|---|
| `modelo.md` | `7cdcdae7af75c5b25d3904b196ffbb4398f50de3fd13191c4a84a19b180338eb` |
| `scientific.md` | `3b89456dcf01a3b3b1583e5452c21f876d9a4266b144fd66d9affa840158dd97` |
| `technical.md` | `689e98cdcac90f58fd3c298644a591ba8d9fd801e17a07f525cd2593c779eca9` |
| `executive.md` | `97fb4225cafbd9f7d85713f5ad5b60fa1f71d94e189a5ba8e2050fdfe2b338f0` |

El cierre cubre las rutas observadas en Windows. El renderizador de GitHub, los motores PDF de LaTeX y las exportaciones en macOS y Linux quedan pendientes de pruebas específicas.

## Corrida de publicación con evidencia Sotero

El 2026-12-10 regeneré los DOCX, PDF, HTML y PPTX de los perfiles científico, técnico y ejecutivo desde sus fuentes Markdown actualizadas. La inspección del texto extraído confirmó que los doce archivos conservan O-01, O-02, O-03, sus resultados y condiciones. Cada DOCX conserva 19 estructuras OMML. Cada PPTX conserva 19 ecuaciones Office nativas. Word produjo los tres PDF, de dos páginas cada uno.

Los HTML regenerados contienen 19 fórmulas MathML y el enlace al registro de evidencia, además de sus enlaces internos. La ejecución automatizada repetida en Edge se detuvo porque el validador esperaba solo enlaces internos. El usuario completó y aprobó la inspección visual de los nueve archivos HTML, PDF y PPTX regenerados. Con esa revisión, la presentación de la integración queda validada en los formatos probados.

T4.1 y T4.2 quedan cerradas en Windows. La validación macOS/Linux sigue diferida según el plan.
