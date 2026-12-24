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

### Ruta adicional con Tectonic

En Windows x64 generé una segunda serie de PDF directamente desde las fuentes Markdown. Pandoc 2.12 produjo los `.tex` y Tectonic 0.17.0 los compuso con XeTeX. El ejecutable local de Tectonic ocupa 51,538,432 bytes. La primera compilación descargó el bundle LaTeX y los paquetes necesarios; las tres posteriores reutilizaron la caché. Se usó margen de 0.75 pulgadas para mantener cada perfil en una página. Revisé visualmente las tres páginas y confirmé fórmulas, resultados `0.76` y `0.72`, acentos y ausencia de recortes.

| Perfil | Fuente TeX | PDF LaTeX |
|---|---|---|
| Científico | [`scientific-tectonic.tex`](scientific-tectonic.tex) | [`scientific-tectonic.pdf`](scientific-tectonic.pdf), 1 página |
| Técnico | [`technical-tectonic.tex`](technical-tectonic.tex) | [`technical-tectonic.pdf`](technical-tectonic.pdf), 1 página |
| Ejecutivo | [`executive-tectonic.tex`](executive-tectonic.tex) | [`executive-tectonic.pdf`](executive-tectonic.pdf), 1 página |

La consola mostró un aviso de Fontconfig sin configuración predeterminada en este entorno Windows; no impidió la compilación ni la inspección de los PDF. Esta prueba cubre la fuente y las fórmulas del piloto. Cada publicación nueva aún debe revisarse con su plantilla y sus requisitos tipográficos propios.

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

SHA-256 del texto en UTF-8 con saltos LF. El piloto inicial generó DOCX y PDF. La corrida con evidencia de Sotero regeneró DOCX, PDF, HTML y PPTX a partir de las fuentes actualizadas.

| Archivo | Piloto inicial (`46aa9d1`) | Fuente con evidencia Sotero (`457ab5f`, usada también en macOS) |
|---|---|---|
| `modelo.md` | `7cdcdae7af75c5b25d3904b196ffbb4398f50de3fd13191c4a84a19b180338eb` | `cc02b897186a765b39a7deb5e62374088a65c55e431f9a21fe043e9208507ecd` |
| `scientific.md` | `3b89456dcf01a3b3b1583e5452c21f876d9a4266b144fd66d9affa840158dd97` | `3756ba7d4376272ab759dcac3279405c06a72b98f7a2fddb128a3e54c8892b16` |
| `technical.md` | `689e98cdcac90f58fd3c298644a591ba8d9fd801e17a07f525cd2593c779eca9` | `212294aa6fda2788c3aaab1f371fb173e21c909965338af249faf9f0adbd98f4` |
| `executive.md` | `97fb4225cafbd9f7d85713f5ad5b60fa1f71d94e189a5ba8e2050fdfe2b338f0` | `c615258e53daddb9a0615ef805000aa3ae1c54a671c4aa5acd936df11a4e66ac` |

El renderizador de GitHub y los motores PDF de LaTeX requieren pruebas específicas.

## Corrida de publicación con evidencia Sotero

El 2026-12-10 regeneré los DOCX, PDF, HTML y PPTX de los perfiles científico, técnico y ejecutivo desde sus fuentes Markdown actualizadas. La inspección del texto extraído confirmó que los doce archivos conservan O-01, O-02, O-03, sus resultados y condiciones. Cada DOCX conserva 19 estructuras OMML. Cada PPTX conserva 19 ecuaciones Office nativas. Word produjo los tres PDF, de dos páginas cada uno.

Los HTML regenerados contienen 19 fórmulas MathML y el enlace al registro de evidencia, además de sus enlaces internos. La ejecución automatizada repetida en Edge se detuvo porque el validador esperaba solo enlaces internos. El usuario completó y aprobó la inspección visual de los nueve archivos HTML, PDF y PPTX regenerados. Con esa revisión, la presentación de la integración queda validada en los formatos probados.

T4.1 y T4.2 quedan cerradas en Windows.

## Corrida de Graciela en macOS

Corrida del 2026-12-10 sobre el commit `4e6d0bb`, en macOS Ventura 13.7.8 (22H730), Intel x86_64 y zsh. Herramientas observadas: Codex CLI 0.175.0, Pandoc 2.12, Chrome 158.0.8127.108, Word 16.56 y PowerPoint 16.56. Los archivos de la corrida son copias temporales. La evidencia Lean se leyó del registro previo de Sotero.

### Activación y fidelidad

Copié solo el paquete Graciela a `.agents/skills/graciela/` de un repositorio temporal y añadí las fuentes Markdown y el registro de evidencia como material de entrada. En `codex app-server`, `skills/list` devolvió la ruta de Graciela y no listó a Sotero. Las tres sesiones de `codex exec --ephemeral --sandbox read-only --json` leyeron `SKILL.md` con código cero y entregaron contenido matemático en Markdown.

| Solicitud | Resultado |
|---|---|
| `$graciela` para un informe de comité | Conservó los pesos, los supuestos, el origen sintético y los puntajes exactos. Atribuyó la prueba al registro de Sotero. |
| «Usa a Graciela» para un informe ejecutivo | Presentó primero 0.76 y 0.72 y explicó la dependencia respecto de los pesos. |
| Informe técnico para Word con ecuaciones editables | Seleccionó Graciela por la tarea. Entregó fórmulas LaTeX, supuestos y las obligaciones O-01, O-02 y O-03. |

### Exportaciones y alcance

Para repetir la corrida, usar las [recetas de Graciela](../../graciela/references/format-workflows.md) con las tres fuentes identificadas por su huella. Generar una vista previa MathML y un HTML con la plantilla por perfil. Para PPTX, aplicar la división introductoria descrita en la prueba de Windows. Mantener el registro de Sotero junto a los documentos que lo enlazan.

| Formato | Resultado en macOS |
|---|---|
| Markdown | Vista local con Pandoc y Chrome. Las 19 anotaciones TeX por perfil coinciden con la fuente al normalizar espacios. Se revisó la captura de cada perfil a 1100 px. |
| HTML | El usuario aprobó visualmente los tres informes. Hay 19 fórmulas MathML, cinco en bloque, y 6, 5 y 3 enlaces internos válidos por perfil. Chrome sin interfaz abrió los archivos locales con HTTP y HTTPS bloqueados. Expuso una región principal, siete encabezados y 19 fórmulas por informe. El DOM no mostró desbordamiento a 1100 ni 375 px, ni con zoom CSS de 200 % a 1100 px. Dos fórmulas faltaron en capturas de página completa en dos perfiles a 375 px; la captura no reflejaba el renderizado completo. Al desplazarse por una ventana de ese ancho, la matriz y la fracción se vieron completas en los tres perfiles. |
| DOCX | El usuario aprobó visualmente los tres documentos. Cada DOCX tiene 19 ecuaciones OMML y cinco en bloque. Los perfiles tienen 6, 5 y 3 enlaces internos válidos, respectivamente. Word 16.56 guardó el cambio de `[0,1]` a `[0,2]` en una copia del perfil científico. Al inspeccionar el DOCX guardado se verificó el cambio dentro de OMML y se contaron de nuevo las 19 ecuaciones nativas. |
| PDF | Word 16.56 exportó los tres DOCX aprobados a `scientific-report.pdf`, `technical-report.pdf` y `executive-report.pdf`. Cada PDF tiene dos páginas. Se revisaron las seis páginas renderizadas y se comprobaron los puntajes, la legibilidad de las fórmulas, O-01 a O-03 y los 6, 5 y 3 destinos internos. Los PDF `*-slides.pdf` se generaron por separado desde los PPTX iniciales para revisar las diapositivas. |
| PPTX | El usuario aprobó visualmente las tres presentaciones ajustadas de nueve diapositivas. La revisión de las 24 diapositivas iniciales renderizadas por PowerPoint detectó que se recortaba la última línea del enlace de evidencia. Para repetir el ajuste, convertir el rótulo en el encabezado de nivel dos «Evidencia del modelo» y dejar el párrafo debajo. Se verificaron las 19 ecuaciones OMML por perfil y sus dos arreglos de dos filas. Los 6, 5 y 3 enlaces internos apuntan a diapositivas con ecuaciones en bloque. El usuario cambió `0.8` a `0.81` en la matriz de la diapositiva 5 de una copia del perfil científico. La inspección del PPTX guardado localizó `0.81` dentro de la matriz OMML y confirmó que se conservaron las 19 ecuaciones nativas. |

Para reproducir la exportación PDF automatizada en Word, abrir una copia de cada DOCX y ejecutar `save as active document file name destinationHFS file format format PDF` en AppleScript, con la ruta de destino en formato HFS. Una llamada inicial agotó su tiempo de espera antes de que Word terminara de escribir el PDF. Con 45 segundos de espera por evento completó las tres exportaciones. Se usó PDFKit para extraer texto y destinos y renderizar cada página para inspección.

Los cambios de ecuaciones se hicieron en copias descartables. Word guardó el signo menos de la fracción con un guion y PowerPoint codificó las letras matemáticas con caracteres Unicode en cursiva. Al normalizar esas diferencias tipográficas, se conservaron las otras 18 fórmulas por archivo. Los originales mantienen los valores del piloto.

En las exportaciones finales cotejé los puntajes, las referencias internas y el estado de O-01, O-02 y O-03 con las fuentes. La validación de Graciela en macOS queda cerrada para las rutas, formatos y versiones probadas.
