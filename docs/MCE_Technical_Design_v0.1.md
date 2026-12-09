# Mathematical Communication Engineering (MCE)
## Technical Design · v0.1

| Campo | Definición |
|---|---|
| Producto | Mathematical Communication Engineering (MCE) |
| Documento base | `MCE_Product_Spec_v0.2.md`; origen conceptual en `MCE_Product_Document_v0.1.md` §10 |
| Estado | Diseño técnico inicial para aprobación; sin código ni dependencias instaladas |
| Plataformas | Windows, macOS y Linux |
| Relación con Sotero (FME) | Independiente; interoperabilidad futura (§9 del Spec) |

> **Terminología FME/Sotero.** FME (Formal Mathematical Engineering) es la disciplina. Sotero es la Agent Skill documentada que la aplica mediante Lean. En este diseño, «FME» identifica la disciplina y «Sotero» la Skill; la interoperabilidad futura de MCE es con Sotero y sus artefactos. No se debe referir a FME como si fuera otra Skill.

> **Regla de lectura.** Este diseño no reabre decisiones aprobadas (§8.1 del Spec). Solo resuelve decisiones propuestas y pendientes (§§8.2-8.3 del Spec) de forma revisable. Nada de lo aquí descrito se considera probado hasta el piloto (§3 del Spec).

---

## 1. Objetivo del diseño

Convertir la especificación de producto en una **Agent Skill** para Codex CLI que:

1. Detecte el entorno y el formato destino (preflight).
2. Seleccione un perfil editorial (Scientific / Technical / Executive) sin alterar el significado matemático.
3. Componga y exporte a Markdown, Word y PDF para el MVP, con una ruta documentada de ampliación a HTML y PowerPoint.
4. Controle calidad matemática, estructural y visual antes de declarar cierre.

## 2. Restricciones que gobiernan el diseño

| # | Restricción | Origen |
|---|---|---|
| R1 | No construir un conversor universal propio si las herramientas existentes resuelven la necesidad | §1, §3.2 del Spec |
| R2 | LaTeX es la representación preferente de expresiones intercambiables | §6 del Spec |
| R3 | Preservar documentos y plantillas ya existentes | §6 del Spec |
| R4 | Las imágenes rasterizadas son excepción justificada, no el default | §6 del Spec |
| R5 | Pandoc es candidato transversal, no dependencia obligatoria | §6 del Spec |
| R6 | Ninguna compatibilidad se considera probada hasta el piloto | §6 del Spec |
| R7 | En degradado, declarar lo no comprobado; nunca certificar lo no verificado | §7, §10 del Spec |
| R8 | La modificación semántica de un modelo producido con Sotero (FME) vuelve a aprobación/verificación | §9 del Spec |
| R9 | La primera versión prioriza instrucciones con herramientas existentes; los scripts llegan cuando el piloto demuestre necesidad | §10 de la v0.1 |

## 3. Arquitectura de la Skill

### 3.1 Estructura de carpetas (mínima, instruction-first)

```text
mathematical-communication-engineering/
├── SKILL.md
├── agents/
│   └── openai.yaml            # solo si aporta UI/invocación; opcional por defecto
├── references/
│   ├── editorial-profiles.md
│   ├── mathematical-notation.md
│   ├── preflight.md
│   ├── format-workflows.md
│   └── quality-assurance.md
└── assets/
    ├── publication-brief-template.md
    └── quality-checklist.md
```

Justificación:

- **`SKILL.md` es el único archivo obligatorio.** Contiene frontmatter `name` + `description` y el workflow esencial. Se mantiene por debajo de 500 líneas; el detalle vive en `references/`.
- **`references/` carga bajo demanda** (progressive disclosure): cada archivo se enlaza desde `SKILL.md` con una condición de lectura explícita. No se duplican contenidos entre `SKILL.md` y `references/`.
- **`assets/` no se carga como instrucción**: son plantillas copiables/editables por el flujo.
- **`scripts/` no existe en la v1 inicial.** Se añade solo cuando el piloto demuestre que el mismo procedimiento se reescribe repetidamente o requiere determinismo (p. ej., validación de delimitadores LaTeX no procesados en el visor destino).
- **`agents/openai.yaml` es opcional.** Se incluye solo si el piloto necesita metadatos de UI o política de invocación explícita; por defecto la invocación implícita sigue permitida.

La estructura candidata de la v0.1 §10 se conserva sin cambios de nivel; lo que este diseño añade es la semántica de cada archivo y sus reglas de carga.

### 3.2 Frontmatter de `SKILL.md`

```yaml
---
name: mathematical-communication-engineering
description: Compose and export mathematical content with correct LaTeX, native editable equations, and editorial quality for Scientific, Technical, or Executive audiences in Markdown, Word, or PDF. Use when documenting models, equations, proofs, or quantitative methods for publication or decision-making.
---
```

Reglas:

- `name` en kebab-case y coincidente con el nombre de la carpeta.
- `description` dice **cuándo** usarla y **cuándo no** (fronteras mínimas): no usarla para sustituir un sistema de demostración formal, cálculo simbólico o diseño gráfico.
- La descripción encabeza las palabras de activación (mathematical, equations, publication, Markdown, Word, PDF) porque Codex puede truncarla en la lista inicial.
- No incluir campos opcionales (`license`, `compatibility`, `metadata`) salvo necesidad probada. Si se añaden, documentar su motivo en la PR del cambio.

### 3.3 Contenido de `SKILL.md` (cuerpo)

El cuerpo sigue este orden, pensado para leerse como protocolo y no como manual:

1. **Propósito en 3 líneas** — comunicación, no verificación.
2. **Activación** — confirmar que la tarea es redactar/componer/exportar/revisar contenido matemático.
3. **Routing de perfil** — reglas para elegir Scientific / Technical / Executive (pregunta central de cada uno).
4. **Workflow** — brief → preflight → estructuración → composición → QA → consolidación.
5. **Reglas de formato** — LaTeX como fuente; nativas/editables en DOCX; raster solo justificado.
6. **Límites de autonomía** — pedir confirmación humana ante cambios semánticos, eliminación de condiciones materiales o cambio de conclusiones.
7. **Cierre** — declaración de estado, artefactos entregados, limitaciones pendientes y trazabilidad.

Lo que **no** va en `SKILL.md`: tablas completas de notación, recetas por SO, comandos de herramientas, checklist exhaustivo. Todo eso vive en `references/`.

### 3.4 Referencias: responsabilidad y condición de lectura

| Archivo | Responde a | Leer cuando |
|---|---|---|
| `references/editorial-profiles.md` | Criterios Scientific / Technical / Executive; tabla comparativa; ejemplo VPN | Al seleccionar o combinar perfiles |
| `references/mathematical-notation.md` | Consistencia de símbolos, índices, operadores, unidades; reglas de nomenclatura | Al auditar o reescribir fórmulas |
| `references/preflight.md` | Detección de SO, arquitectura, shell, motores, conversores y prueba mínima | Al iniciar cualquier exportación |
| `references/format-workflows.md` | Recetas Markdown / DOCX / PDF / HTML / PPTX con fallback declarado | Al componer o exportar |
| `references/quality-assurance.md` | Inspección semántica, estructural y visual; checklist de cierre | Antes de consolidar y entregar |

Regla de anidación: cada referencia enlaza directamente desde `SKILL.md` (un nivel). Las referencias con más de 100 líneas incluyen tabla de contenido al principio.

### 3.5 Assets

| Archivo | Uso |
|---|---|
| `assets/publication-brief-template.md` | Brief editorial estructurado: audiencia, propósito, formatos, plantilla y restricciones |
| `assets/quality-checklist.md` | Checklist de cierre imprimible: fidelidad, estructura, visual, perfiles, trazabilidad |

Las plantillas son opcionales cuando el proyecto ya tiene formatos propios; en ese caso el agente las adapta en lugar de imponerlas.

### 3.6 Ubicación y distribución

| Alcance | Ubicación Codex | Uso de MCE |
|---|---|---|
| Repo | `$REPO_ROOT/.agents/skills` o subcarpeta | Equipos que la versionan junto al proyecto |
| Usuario | `~/.agents/skills` | Uso personal reutilizable en varios repos |
| Admin | `/etc/codex/skills` | Distribución por máquina (piloto interno) |

La Skill se sincroniza por máquina; las fuentes, documentos y resultados permanecen en cada proyecto, nunca dentro de la instalación global de MCE.

## 4. Preflight: diseño operativo

### 4.1 Qué detecta

- SO y arquitectura, shell disponible.
- Permisos de escritura en destino.
- Formato destino y plantilla del usuario.
- Fuentes tipográficas necesarias.
- Motores de composición y conversión (presencia y versión mínima declarada).
- Visor/renderizador objetivo para Markdown y HTML (p. ej., GitHub) cuando aplique.

### 4.2 Prueba mínima

Siempre que el entorno lo permita, el preflight ejecuta una prueba mínima de generación **por formato antes de la composición real**. El resultado determina el estado operativo:

| Estado | Efecto en el flujo |
|---|---|
| Capacidad completa | Componer, exportar y controlar calidad técnica y visual. |
| Capacidad parcial | Generar lo soportado; registrar verificaciones pendientes. |
| Dependencia ausente/incompatible | Declarar el bloqueo, proponer alternativa; pedir autorización antes de instalar o modificar herramientas. |
| Renderizado no verificable | Entregar fuente y evidencia disponible; declarar la validación visual como pendiente. |

Ejemplo de degradación válida: sin motor PDF, MCE puede entregar un Markdown correcto y un DOCX si su flujo independiente existe, declarando la paginación PDF como no verificada.

### 4.3 Matriz de compatibilidad (plantilla a llenar en el piloto)

| SO | Markdown | DOCX | PDF | HTML | PPTX | Notas |
|---|---|---|---|---|---|---|
| Windows | pendiente | pendiente | pendiente | pendiente (ampliación) | pendiente (ampliación) | |
| macOS | pendiente | pendiente | pendiente | pendiente (ampliación) | pendiente (ampliación) | |
| Linux | pendiente | pendiente | pendiente | pendiente (ampliación) | pendiente (ampliación) | |

Cada celda se llena con: herramienta, versión, comando/ruta y evidencia de renderizado (captura o salida de inspector). La celda vacía equivale a **no probado**, no a **no disponible**.

## 5. Workflows por formato

Principio transversal: una sola fuente matemática (LaTeX) y un único brief editorial; la adaptación es de presentación, no de significado.

| Formato | Ruta preferente | Fallback declarado | Gate de salida |
|---|---|---|---|
| Markdown (.md) | LaTeX inline/bloque; verificar dialecto del visor | Ajustar sintaxis al visor; declarar macros no soportadas | Sin delimitadores sin procesar en el visor objetivo |
| Word (.docx) | Flujo OMML (Pandoc u otro compatible); ecuaciones Office nativas | SVG vectorial documentado como no editable | Inspeccionar estructura DOCX + renderizado; listar excepciones raster |
| PDF (.pdf) | LaTeX (LuaLaTeX/XeLaTeX) o conversión adecuada; fuente editable separada | Entrega degradada sin PDF y pendientes declarados | Paginación, legibilidad, fuentes y recortes verificados |
| HTML (.html) | MathJax o KaTeX | Declarar macros no soportadas y recursos requeridos | Renderizado adaptable, accesibilidad básica y offline si se promete |
| PowerPoint (.pptx) | Office nativas o SVG | Declarar pérdida de editabilidad | Legibilidad al tamaño previsto; sin desbordamientos |

Reglas duras:

- OMML/DOCX: no asumir cobertura completa de macros LaTeX. Cada macro no convertible se lista.
- PDF es producto de publicación; la fuente editable se conserva siempre.
- HTML: considerar accesibilidad y necesidad de recursos locales/offline desde el brief.
- PPTX: comprobar editabilidad real en la versión objetivo de Office; no prometerla por defecto.
- Una fuente que no converge en el visor destino se corrige en la fuente, no pegando una imagen.

## 6. Control de calidad: cómo se verifica por formato

La inspección semántica se adapta a la representación disponible:

| Formato | Inspección semántica | Inspección visual |
|---|---|---|
| Markdown | Comparación de delimitadores/contenido LaTeX fuente vs. render | Apertura en el visor objetivo |
| DOCX | Extracción de OMML y comparación contra la fuente | Render en Word/LibreOffice + prueba de edición |
| PDF | Fuente editable conservada; verificación de que el PDF deriva de esa fuente | Paginación, recortes y fuentes |
| HTML | DOM + MathJax/KaTeX annotation cuando exista | Navegador objetivo, incluido zoom |
| PPTX | Estructura de la ecuación nativa; SVG como fallback declarado | Proyección/tamaño real de diapositiva |

Tres aserciones que nunca se sustituyen entre sí: inspección visual ≠ demostración; ejecución sin errores ≠ renderizado correcto; fuente correcta ≠ exportación fiel. La checklist de cierre (`assets/quality-checklist.md`) registra cada una por separado.

## 7. Modelo de datos mínimo (sin integración con Sotero aún)

Cada entrega produce un registro de trazabilidad con estas claves:

| Clave | Ejemplo |
|---|---|
| `source_path` / `source_hash` | Fuente LaTeX y huella |
| `profile` | `scientific` / `technical` / `executive` / mixto por sección |
| `audience` + `purpose` | Del brief editorial |
| `output_format` + `template` | `docx`, `pdf`, `html`, `pptx` + plantilla aplicada |
| `tools` + `tool_versions` | Motor, conversor y versiones |
| `export_decisions` | Fallbacks elegidos y excepciones raster |
| `verification_status` | `complete` / `partial` / `degraded` + qué quedó pendiente |

Este registro satisface el requisito de trazabilidad del Spec sin imponer un esquema de intercambio con Sotero en la v1.

## 8. Decisiones técnicas que esta v0.1 resuelve y deja como propuesta

| Decisión | Estado tras este diseño |
|---|---|
| Estructura `SKILL.md + references + assets`, sin `scripts/` en v1 | **Propuesta** a aprobar en el piloto |
| Frontmatter mínimo `name` + `description` | **Propuesta** |
| Progressive disclosure con referencias de un nivel | **Propuesta** |
| Distribución usuario/repo/admin de Codex | **Propuesta** |
| Matriz de compatibilidad por herramienta, versión y SO | **Propuesta** (llena el piloto) |
| Motor exacto por formato y ruta OMML | **Pendiente de piloto** (R6) |
| Formato del contrato de intercambio con Sotero | **Pendiente** hasta estabilizar la Skill |

## 9. Riesgos y mitigaciones

| Riesgo | Mitigación en el diseño |
|---|---|
| Cobertura parcial de macros LaTeX → OMML | Lista de macros no convertibles como gate de salida; fallback declarado |
| Visor Markdown con dialecto distinto | Gate exige abrir en el visor objetivo, no solo compilar |
| Raster descuidado como “solución fácil” | Regla R4: excepción justificada con motivo registrado |
| `SKILL.md` crece sin límite | Límite orientativo de 500 líneas; detalle a `references/` |
| Sobreespecificación sin piloto | Nombres de herramientas como candidatos hasta evidencia en la matriz §4.3 |

## 10. Criterios de aprobación de este diseño

1. La estructura coincide con el estándar vigente de Codex Skills sin campos inventados.
2. Cada archivo tiene responsabilidad única y condición de lectura explícita.
3. El preflight puede ejecutarse en Windows, macOS y Linux sin asumir capacidades no probadas.
4. La matriz §4.3 existe y distingue “no probado” de “no disponible”.
5. La ruta MVP (Markdown, Word, PDF + tres perfiles) es verificable con la checklist §6.

---

**FME — Mathematical correctness.**
**MCE — Mathematical communication.**
