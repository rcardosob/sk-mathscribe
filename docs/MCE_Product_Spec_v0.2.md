# Mathematical Communication Engineering (MCE)
## Product Spec — refinado · v0.2 (aprobado para MVP)

| Campo | Definición |
|---|---|
| Producto | Mathematical Communication Engineering (MCE) |
| Tipo | Agent Skill reutilizable para Codex CLI |
| Documento base | `MCE_Product_Document_v0.1.md` en esta carpeta |
| Estado de este documento | Aprobado para el MVP en T1.2 (2026-12-09). Graciela validada en Windows y macOS en las rutas del piloto. Linux sigue pendiente en T3.2. |
| Alcance de esta versión | Aclara lo que la v0.1 deja ambiguo para que el Diseño Técnico pueda resolverlo sin adivinar. Tras la aprobación, describe el producto implementado y las rutas validadas en Windows y macOS |
| Ecosistema | Mithril Mountain |
| Plataformas objetivo | Windows, macOS y Linux |
| Relación con Sotero (FME) | Independiente, complementaria e interoperable |

> **Terminología FME/Sotero.** Formal Mathematical Engineering (FME) es la disciplina de formalización y verificación matemática. **Sotero** es la Agent Skill documentada que aplica FME mediante Lean. «FME» nombra la disciplina o el ámbito; «Sotero» nombra la Skill. MCE es independiente de Sotero y contempla interoperar con los modelos y evidencias que produzca.

> **Nombre formal y nickname.** MCE (Mathematical Communication Engineering) es el nombre formal del proyecto. **Graciela** es el nickname invocable de su Agent Skill (`name: graciela`). «Busca la skill Graciela» y «usa a Graciela» son invocaciones explícitas; las solicitudes de redacción, adaptación, composición, exportación y revisión matemática también deben activar la Skill aunque no nombren a Graciela.

> **Regla de lectura.** Si hay contradicción entre este Spec y `MCE_Product_Document_v0.1.md`, manda la v0.1 salvo en lo aprobado y desarrollado por este Spec y el Diseño Técnico v0.2, que lo precisan para el MVP. La §12 vincula el alcance de este Spec con las secciones del documento base. La §8 distingue las decisiones aprobadas, propuestas y pendientes, con su estado tras la implementación.

---

## 1. Postura del producto

MCE es ingeniería de la **comunicación matemática**: cómo escribir, componer, exportar y revisar contenido matemático con calidad editorial, preservando su significado. FME es ingeniería de la **formalización matemática**: cómo probar y verificar en Lean, trabajo documentado en la Skill **Sotero**. No son dos formulaciones del mismo problema (§1 de la v0.1).

**Principio rector:** una ecuación debe conservar su significado matemático y presentarse con claridad, precisión y calidad visual, independientemente del formato final (§1).

**Lo que MCE no es** (§3.2):
- No sustituye un sistema de demostración formal, un motor de cálculo simbólico, una herramienta de diseño gráfico ni validación empírica.
- No certifica la verdad matemática de una afirmación por el hecho de que se renderice bien.
- No incluirá un conversor universal propio si las herramientas existentes resuelven la necesidad.

## 2. Problema y oportunidad (§2 de la v0.1)

Los LLM saben producir LaTeX y explicaciones sofisticadas, pero la calidad del documento exportado depende del entorno, del formato y de las decisiones del agente. Los síntomas que MCE ataca:

- Fórmulas que quedan como código o texto sin renderizar.
- Ecuaciones insertadas como imágenes rasterizadas cuando podrían ser nativas y editables.
- Pérdida de símbolos, índices, operadores, matrices o significado en la conversión.
- Inconsistencia entre notación, ecuaciones, tablas y nomenclatura.
- Documentos correctos en matemática pero ilegibles como edición.
- Explicaciones demasiado técnicas para audiencia ejecutiva, o insuficientes para audiencia científica.
- Ausencia de numeración, referencias cruzadas, trazabilidad y revisión visual.

La oportunidad no es otro motor LaTeX: es un **protocolo reproducible** que coordina herramientas existentes, portable y verificable.

## 3. Usuarios y casos de uso (§4 de la v0.1)

| Usuario | Necesidad | Entregable típico |
|---|---|---|
| Investigador | Exponer modelos, hipótesis y demostraciones reproducibles | Paper, tesis, informe académico |
| AI Engineer / Data Scientist | Documentar algoritmos, métricas, restricciones y modelos | Especificación técnica, README, arquitectura |
| Consultor estratégico | Traducir metodología cuantitativa en conclusiones accionables | Informe ejecutivo, presentación |
| Analista financiero/económico | Explicar indicadores, escenarios, funciones objetivo y sensibilidades | Informe, modelo metodológico, presentación |
| Usuario de Sotero (FME) | Publicar modelos y propiedades con evidencia de verificación | Documento matemático o anexo técnico |

Casos de uso iniciales (no exhaustivos): índices compuestos, modelos financieros, funciones de optimización, metodologías de análisis territorial, algoritmos de sistemas de decisión.

## 4. Perfiles editoriales — núcleo diferenciador (§5 de la v0.1)

El perfil editorial cambia **cómo** se comunica el contenido, nunca **qué** afirmaciones matemáticas son verdaderas. Un mismo modelo puede publicarse en tres perfiles sin alterar su significado. El usuario elige un perfil, combina perfiles por sección, o usa un perfil principal con anexos especializados.

| Dimensión | Scientific | Technical | Executive |
|---|---|---|---|
| Pregunta central | ¿Por qué es válido? | ¿Cómo se implementa y reproduce? | ¿Qué significa y qué decisión informa? |
| Audiencia | Investigadores, revisores, especialistas | Ingenieros, desarrolladores, data scientists | Directores, inversionistas, clientes |
| Profundidad | Alta, según disciplina | Suficiente para implementar | Selectiva, según relevancia |
| Derivaciones | Completas o referenciadas | Orientadas a implementación | Resumidas; detalle en anexos |
| Notación | Formal y disciplinar | Explícita, coherente con el repo | Accesible y compacta |
| Evidencia | Demostraciones, datos, citas | Pruebas, invariantes, especificaciones | Resultados, comparaciones, sensibilidades |
| Jerarquía | Problema → método → resultados | Especificación → comportamiento → validación | Conclusión → evidencia → implicación |

- **Scientific.** Define dominios, supuestos, variables y parámetros. Distingue definiciones, hipótesis, lemas, teoremas, demostraciones y resultados. Cita según norma aplicable (APA en su edición vigente cuando se solicite). Distingue demostración deductiva, resultados empíricos y limitaciones.
- **Technical.** Documenta entradas/salidas, tipos, unidades, dominios, restricciones, precondiciones, invariantes y casos excepcionales. Relaciona ecuaciones con algoritmos, módulos, interfaces y pruebas cuando existan. Separa el modelo ideal de decisiones de implementación y precisión numérica.
- **Executive.** Titulares orientados a hallazgo y conclusión. Presenta primero el significado estratégico. Solo muestra las ecuaciones que aporten comprensión o credibilidad. Mantiene visible la distinción evidencia / inferencia / recomendación y cualquier condición material que cambie la interpretación.

## 5. Alcance funcional (§6 de la v0.1)

| Capacidad | Requerimiento |
|---|---|
| Notación | Consistencia de símbolos, índices, operadores, unidades y convenciones. |
| Redacción matemática | Explicaciones precisas y adaptadas a la audiencia. |
| Composición | Inline y bloque, fracciones, raíces, sumatorias, integrales, matrices, sistemas, multilínea. |
| Nomenclatura | Definición explícita de variables, parámetros y unidades; sin símbolos ambiguos. |
| Demostraciones | Presentación estructurada y fiel al argumento de origen. |
| Referencias cruzadas | Numeración y vinculación de ecuaciones, teoremas, figuras y tablas cuando apliquen. |
| Exportación | Mecanismo adecuado a Markdown, DOCX, PDF, HTML y PPTX (§7). |
| Calidad editorial | Jerarquía, tipografía, espaciado, contraste, legibilidad y coherencia con la plantilla del usuario. |
| Calidad matemática | Comparación semántica fuente → resultado; pérdida o cambio identificable. |
| Trazabilidad | Fuente, perfil, herramientas, versiones, decisiones de exportación y estado de verificación. |

## 6. Formatos objetivo (§7 de la v0.1)

LaTeX es la representación preferente de expresiones intercambiables. El agente preserva documentos y plantillas ya existentes.

| Formato | Tecnología candidata | Resultado esperado | Condición |
|---|---|---|---|
| Markdown (.md) | LaTeX inline/bloque | Fuente portable y renderizable | Verificar dialecto y visor destino |
| Word (.docx) | OMML + Pandoc u otro flujo compatible | Ecuaciones nativas y editables | Inspeccionar estructura y renderizado; no asumir cobertura total de macros |
| PDF (.pdf) | LuaLaTeX/XeLaTeX o conversión adecuada | Tipografía profesional y paginación estable | Mantener fuente editable separada |
| HTML (.html) | MathML integrado para lectura local en Edge. MathJax o KaTeX según el destino | Renderizado adaptable a pantalla | Accesibilidad, macros y recursos locales/offline si aplica |
| PowerPoint (.pptx) | Office nativas o SVG como alternativa | Fórmulas legibles integradas en la diapositiva | Comprobar editabilidad real en la versión objetivo |

Pandoc es candidato transversal, no dependencia obligatoria. Las imágenes rasterizadas son excepción justificada, no el default. **Ninguna compatibilidad específica se considera probada en la v0.1**: la selección de librerías, motores, versiones y rutas concretas pertenece al Diseño Técnico y al piloto (§§7 y 13).

Estrategia de implementación por formato:
- **MVP**: Markdown, Word y PDF (§13).
- **Ampliación**: HTML y PowerPoint en fase posterior (§13, Etapa 3).
- La elección concreta de motor y ruta se valida con una prueba mínima en cada entorno antes de declararla disponible.

## 7. Flujo operativo y preflight (§§8-9 de la v0.1)

Fases: brief editorial → preflight → estructuración → composición/exportación → control de calidad iterativo → consolidación.

**Preflight.** Detecta SO, arquitectura, shell, permisos, fuente, formato destino, plantillas, fuentes tipográficas, motores y conversores. Cuando sea posible, ejecuta una prueba mínima de generación e inspección.

Estados operativos:
| Estado | Conducta |
|---|---|
| Capacidad completa | Componer, exportar y controlar calidad técnica y visual. |
| Capacidad parcial | Generar lo soportado; registrar verificaciones pendientes. |
| Dependencia ausente/incompatible | Identificar bloqueo, proponer alternativas y pedir autorización antes de instalar o modificar herramientas. |
| Renderizado no verificable | No declarar validación visual completa; entregar evidencia disponible y declarar qué falta. |

**Límite de autonomía.** El agente puede iterar composición → inspección → corrección. Debe consultar al humano cuando una modificación cambie el significado del modelo, elimine una condición material, altere una conclusión o requiera una decisión editorial fuera del alcance acordado.

**Portabilidad.** Una sola Skill instalable o sincronizable por máquina, para Windows, macOS y Linux. Sin dependencia de una computadora concreta.

## 8. Decisiones (§15 de la v0.1, clasificado)

### 8.1 Aprobadas

- Crear MCE como Skill independiente de Sotero (FME).
- Mantener interoperabilidad futura con Sotero (FME).
- Incorporar perfiles Scientific, Technical y Executive como requisito central.
- Usar LaTeX como representación matemática preferente.
- Cubrir Markdown, Word, PDF, HTML y PowerPoint como visión de producto.
- Priorizar herramientas existentes y mínima complejidad.
- Desarrollar MCE en una conversación y proyecto futuros (no dentro de Sotero).

### 8.2 Propuestas, aprobadas en Diseño Técnico (T1.2, 2026-12-09)

- Preflight y portabilidad multiplataforma inspirados en el trabajo de Sotero (protocolo, no implementación).
- Orden de implementación, estructura de archivos y composición del MVP (§13: MVP con Markdown, Word y PDF y los tres perfiles desde el comienzo).
- Arquitectura candidata `SKILL.md + references/ + assets/` (§10 de la v0.1).

### 8.3 Pendientes entonces, resueltos en Windows tras el piloto

- Motores, dependencias, versiones y licencias concretos.
- Pruebas de compatibilidad reales por plataforma y formato.
- Formato concreto del contrato de intercambio con Sotero (después de estabilizar la Skill).
- Criterios de inspección semántica por formato (comparación estructurada donde exista representación estructurada; inspección visual + revisión humana donde no la haya).

> **Actualización 2026-12-10.** El piloto valida las rutas de Windows y documenta la integración Graciela–Sotero. La [corrida de macOS](pilot/QA.md#corrida-de-graciela-en-macos) confirma la activación independiente y registra la evidencia y los límites por formato. Linux sigue pendiente en T3.2.

## 9. Interoperabilidad con Sotero y FME (§11 de la v0.1)

Sotero (FME): formalización, obligaciones de demostración, verificación deductiva y evidencia.
MCE: redacción, adaptación editorial, composición tipográfica, exportación y control de calidad del documento.

Reglas de intercambio futuro:
- El contrato debe identificar modelo y versión, fórmulas y nomenclatura, supuestos y dominios, propiedades y obligaciones con su estado, referencias a evidencia, limitaciones relevantes y restricciones editoriales.
- MCE nunca transforma una propiedad pendiente o no resuelta en una afirmación formalmente verificada. Puede simplificar la presentación, pero las condiciones materiales se mantienen o se referencian inequívocamente.
- Una modificación semántica de un modelo producido con Sotero requiere volver al proceso de aprobación y, cuando corresponda, a la verificación formal.
- No se exige construir un esquema de datos nuevo en la primera versión de MCE.

## 10. Control de calidad y aceptación (§12 de la v0.1)

El cierre distingue tres dimensiones que no se sustituyen entre sí:
1. **Fidelidad matemática** — signos, operadores, índices, dominios, hipótesis y agrupaciones conservados respecto de la fuente aprobada.
2. **Calidad estructural del formato** — las ecuaciones editables son nativas; no hay delimitadores LaTeX sin procesar en el visor objetivo.
3. **Calidad visual del resultado** — paginación, legibilidad, fuentes, recortes, desbordamientos y referencias cruzadas verificados.

Una inspección visual no equivale a una demostración. Que una conversión termine sin errores no basta. No se promete una comprobación universal automática de equivalencia matemática entre formatos.

**Definición de éxito del MVP (§13):** transformar un mismo modelo en Markdown, DOCX y PDF con los tres perfiles claramente diferenciados, sin perder condiciones matemáticas relevantes y con evidencia de renderizado correcto en los destinos probados. Las ecuaciones de Word deben ser nativas y editables cuando se establezca ese requisito. Lo no probado permanece explícitamente pendiente.

## 11. Alcance del Diseño Técnico que sigue

El [diseño técnico aprobado para el MVP](MCE_Technical_Design_v0.2.md) desarrolla estos puntos:

- Arquitectura concreta de la Skill siguiendo el estándar de Codex (frontmatter `name` + `description`, progressive disclosure, referencias de un nivel).
- Preflight ejecutable por plataforma y estados operativo-degradado.
- Inventario de herramientas por SO en la Fase 1 y matriz con evidencia por formato, motor y SO a partir del piloto.
- Workflows de composición y exportación por formato, con fallback declarado.
- QA: inspección semántica por formato y checklist de cierre.

## 12. Mapa de trazabilidad

| Afirmación de este Spec | Origen en la v0.1 |
|---|---|
| Principio rector y distinción FME/MCE | §1 |
| Graciela como nombre invocable y selección por intención | Apartado inicial «Nombre formal y nombre invocable de MCE» y §§10, 16 |
| Problemas y oportunidad | §2 |
| No-alcance | §3.2 |
| Usuarios y casos de uso | §4 |
| Perfiles editoriales y ejemplo VPN | §5 |
| Alcance funcional | §6 |
| Formatos y tecnologías candidatas | §7 |
| Flujo operativo | §8 |
| Preflight y portabilidad | §9 |
| Arquitectura candidata y mínimos de scripts | §10 |
| Interoperabilidad FME y límite de certificación | §11 |
| Criterios de aceptación y éxito del MVP | §§12-13 |
| Decisiones y pendientes | §15 |
| Instrucción de arranque del proyecto futuro | §16 |

---

**FME — Mathematical correctness.**
**MCE — Mathematical communication.**

El objetivo conjunto es transformar conocimiento matemático en resultados rigurosos, reproducibles y comunicables con excelencia editorial.
