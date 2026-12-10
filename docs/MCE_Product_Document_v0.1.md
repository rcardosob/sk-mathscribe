# Mathematical Communication Engineering (MCE)
## Product Document · v0.1

| Campo | Definición |
|---|---|
| Producto | Mathematical Communication Engineering (MCE) |
| Tipo | Agent Skill reutilizable para Codex CLI |
| Estado | Concepto aprobado; desarrollo futuro |
| Versión del documento | 0.1 |
| Ecosistema | Mithril Mountain |
| Plataformas objetivo | Windows y macOS |
| Relación con Sotero (FME) | Skill independiente; interoperabilidad futura con artefactos de Sotero |

> **Terminología FME/Sotero.** Formal Mathematical Engineering (FME) es la disciplina de formalización y verificación matemática. **Sotero** es el nombre de la Agent Skill documentada del proyecto que aplica FME mediante Lean. En este documento, «FME» se refiere a la disciplina o a ese ámbito de trabajo; cuando se hable de la Skill, se usará «Sotero» o «la Skill Sotero». No son productos distintos ni debe interpretarse FME como el nombre de otra Skill.

> **Nombre formal y nombre invocable de MCE.** Mathematical Communication Engineering (MCE) es el nombre formal del proyecto y de la disciplina. **Graciela** es el nickname de su Agent Skill y la referencia corta para invocarla. Si el usuario pide «busca la skill Graciela» o «usa a Graciela», se refiere a esta Skill. El agente también debe considerarla ante solicitudes de redactar, adaptar, componer, exportar o revisar contenido matemático, aunque no se mencione su nombre. «Graciela» no reemplaza el nombre formal MCE.

---

## 1. Visión del producto

MCE es una Agent Skill orientada a transformar conocimiento matemático en documentos científicos, técnicos, académicos y ejecutivos de alta calidad editorial y tipográfica. Su función es dotar al LLM de una metodología reproducible para redactar, estructurar, componer, exportar y revisar contenido matemático, preservando su significado y adaptándolo a la audiencia y al formato de publicación.

La propuesta parte de una distinción fundamental: formular correctamente un modelo matemático y comunicarlo correctamente son problemas de ingeniería diferentes. Formal Mathematical Engineering (FME) aborda la formalización y verificación deductiva mediante Lean; esa disciplina está documentada como la Skill **Sotero**. MCE aborda la comunicación, composición y publicación de ese conocimiento.

**Principio rector:** una ecuación debe conservar su significado matemático y presentarse con claridad, precisión y calidad visual, independientemente del formato final.

## 2. Problema y oportunidad

Los LLM pueden producir expresiones LaTeX y explicaciones matemáticas sofisticadas, pero la calidad de los documentos exportados suele depender de las capacidades del entorno, del formato de destino y de las decisiones de implementación del agente. Entre los problemas que MCE pretende resolver se encuentran:

- Fórmulas que se muestran como código o texto sin renderizar.
- Ecuaciones insertadas como imágenes rasterizadas cuando podrían ser nativas y editables.
- Pérdida de símbolos, índices, operadores, matrices o significado durante las conversiones.
- Inconsistencia entre notación, ecuaciones, tablas y nomenclatura.
- Documentos matemáticamente correctos pero editorialmente difíciles de leer.
- Explicaciones demasiado técnicas para una audiencia ejecutiva o insuficientes para una audiencia científica.
- Ausencia de numeración, referencias cruzadas, trazabilidad y revisión visual.

La oportunidad no consiste en construir otro motor de LaTeX, sino en coordinar herramientas existentes mediante un protocolo de trabajo especializado, portable y verificable.

## 3. Objetivos y propuesta de valor

### 3.1 Objetivos

1. Producir documentos con ecuaciones correctamente compuestas y explicaciones matemáticas claras.
2. Preservar la semántica de las fórmulas a lo largo del proceso editorial y de exportación.
3. Adaptar la profundidad, el lenguaje y la jerarquía visual al perfil de la audiencia.
4. Aprovechar ecuaciones nativas y editables cuando el formato y la herramienta lo permitan.
5. Automatizar la inspección del entorno, la selección del flujo de generación y el control de calidad.
6. Permitir la reutilización de contenido entre formatos sin duplicar innecesariamente el trabajo editorial.
7. Facilitar la publicación de modelos desarrollados con FME sin exigir su uso para todos los proyectos.

### 3.2 Fuera de alcance

MCE no sustituye un sistema de demostración formal, un motor de cálculo simbólico, una herramienta de diseño gráfico ni un proceso de validación empírica. No pretende certificar la verdad matemática de una afirmación por el hecho de que se renderice correctamente. No se desarrollará un conversor universal propio si las herramientas existentes resuelven la necesidad.

## 4. Usuarios y casos de uso

| Usuario o contexto | Necesidad | Entregable típico |
|---|---|---|
| Investigador | Exponer modelos, hipótesis y demostraciones reproducibles | Paper, tesis o informe académico |
| AI Engineer / Data Scientist | Documentar algoritmos, métricas, restricciones y modelos | Especificación técnica, README, documentación de arquitectura |
| Consultor estratégico | Traducir una metodología cuantitativa en conclusiones accionables | Informe ejecutivo o presentación |
| Analista financiero o económico | Explicar indicadores, escenarios, funciones objetivo y sensibilidades | Informe, modelo metodológico o presentación |
| Usuario de Sotero (FME) | Publicar modelos y propiedades con evidencia de verificación | Documento matemático o anexo técnico |

Los casos de uso iniciales incluyen la documentación de índices compuestos, modelos financieros, funciones de optimización, metodologías de análisis territorial y algoritmos de sistemas de decisión.

## 5. Perfiles editoriales: núcleo diferenciador de MCE

El perfil editorial determina cómo se comunica el contenido, no qué afirmaciones matemáticas son verdaderas. Una misma ecuación puede presentarse de manera científica, técnica o ejecutiva sin alterar su significado. El usuario podrá seleccionar un perfil, combinar perfiles por sección o utilizar un perfil principal con anexos especializados.

### 5.1 Scientific — Comunicación científica y académica

**Audiencia:** investigadores, profesores, revisores académicos y especialistas matemáticos.

**Propósito:** exponer el razonamiento completo, permitir su evaluación crítica y favorecer la reproducibilidad.

- Definir formalmente dominios, supuestos, variables y parámetros.
- Utilizar notación disciplinar consistente, numeración y referencias cruzadas cuando correspondan.
- Distinguir definiciones, hipótesis, lemas, teoremas, demostraciones y resultados.
- Presentar derivaciones suficientes para reproducir el razonamiento.
- Incorporar citas y bibliografía según la norma o plantilla aplicable; cuando se solicite APA, utilizar su edición vigente.
- Distinguir explícitamente demostración deductiva, resultados empíricos y limitaciones.
- Priorizar composición matemática de calidad de publicación, sin decoración innecesaria.

**Entregables:** papers, tesis, reportes de investigación, anexos matemáticos y documentación de demostraciones.

### 5.2 Technical — Comunicación técnica y de ingeniería

**Audiencia:** ingenieros, desarrolladores, científicos de datos, arquitectos de sistemas y responsables de implementación.

**Propósito:** transformar el modelo en una especificación inequívoca, comprensible y utilizable para construir software.

- Identificar entradas, salidas, tipos, unidades, dominios, restricciones y condiciones de frontera.
- Relacionar ecuaciones con algoritmos, pseudocódigo, módulos, interfaces y casos de prueba cuando existan.
- Documentar precondiciones, invariantes, propiedades verificadas, tolerancias y tratamiento de casos excepcionales.
- Separar el modelo matemático ideal de decisiones de implementación, precisión numérica y redondeo.
- Mantener nomenclatura coherente con el repositorio y conservar trazabilidad hacia especificaciones o evidencia disponible.
- Favorecer explicaciones estructuradas, tablas de variables y referencias técnicas.

**Entregables:** especificaciones de modelos, documentación de APIs y algoritmos, README, documentos de arquitectura y reportes de verificación.

### 5.3 Executive — Comunicación ejecutiva y estratégica

**Audiencia:** directores, inversionistas, clientes y responsables de decisión.

**Propósito:** convertir conocimiento cuantitativo en comprensión e implicaciones estratégicas sin sacrificar rigor.

- Utilizar titulares orientados a hallazgos, conclusiones e implicaciones, siguiendo estándares de consultoría estratégica.
- Presentar primero el significado económico, operativo o estratégico del resultado.
- Mostrar solamente las ecuaciones que aporten comprensión o credibilidad a la decisión.
- Explicar variables y supuestos con lenguaje accesible y nomenclatura compacta.
- Incorporar ejemplos, sensibilidades, gráficos o tablas cuando ayuden a interpretar el modelo.
- Trasladar derivaciones extensas a anexos técnicos cuando sea apropiado.
- Usar lenguaje ejecutivo, afirmativo y respaldado por evidencia; concentrar las limitaciones materiales en apartados específicos y evitar advertencias repetitivas.
- Conservar la distinción entre evidencia, inferencia y recomendación; nunca ocultar una condición que cambie la interpretación del resultado.

**Entregables:** informes de consultoría, presentaciones para inversionistas, opiniones de valor, análisis financieros y documentos de decisión.

### 5.4 Comparación de perfiles

| Dimensión | Scientific | Technical | Executive |
|---|---|---|---|
| Pregunta central | ¿Por qué es válido? | ¿Cómo se implementa y reproduce? | ¿Qué significa y qué decisión informa? |
| Profundidad matemática | Alta, según disciplina | Suficiente para implementar | Selectiva, según relevancia |
| Derivaciones | Completas o referenciadas | Orientadas a implementación | Resumidas; detalle en anexos |
| Notación | Formal y disciplinar | Explícita y consistente con interfaces | Accesible y compacta |
| Evidencia | Demostraciones, datos, citas | Pruebas, invariantes, especificaciones | Resultados, comparaciones, sensibilidades |
| Jerarquía editorial | Problema, método, resultados | Especificación, comportamiento, validación | Conclusión, evidencia, implicación |

### 5.5 Ejemplo de adaptación de un mismo modelo

Modelo de valor presente neto (VPN):

$$
\operatorname{VPN}=\sum_{t=1}^{T}\frac{FC_t}{(1+r)^t}-I_0
$$

Donde $FC_t$ es el flujo neto del periodo $t$, $r$ es la tasa de descuento por periodo, $T$ es un horizonte entero positivo e $I_0$ es la inversión inicial. Se supone que $r>-1$ y que los demás parámetros se mantienen constantes al analizar la sensibilidad.

**Scientific.** La derivada de la función respecto a la tasa de descuento es:

$$
\frac{\partial\operatorname{VPN}}{\partial r}=-\sum_{t=1}^{T}\frac{t\,FC_t}{(1+r)^{t+1}}.
$$

Si todos los flujos futuros son no negativos y al menos uno es estrictamente positivo, la derivada es estrictamente negativa. Por tanto, el VPN es estrictamente decreciente respecto de $r$ en el dominio indicado.

**Technical.** La función recibe la secuencia ordenada de flujos, la tasa efectiva por periodo y la inversión inicial. Debe comprobar la correspondencia entre periodicidad y tasa, excluir valores de $r\leq-1$ y definir una política de precisión numérica. Se pueden diseñar pruebas de equivalencia para $r=0$ y pruebas de monotonía bajo las condiciones especificadas.

**Executive.** Un aumento de la tasa de descuento reduce el valor económico de proyectos con flujos futuros no negativos y al menos uno positivo. La sensibilidad del VPN permite evaluar cómo cambios en el costo de capital afectan la decisión de inversión, manteniendo constantes los flujos proyectados.

El ejemplo ilustra los perfiles; no constituye evidencia de una demostración ejecutada en Lean.

## 6. Alcance funcional

| Capacidad | Requerimiento |
|---|---|
| Notación | Consistencia de símbolos, índices, operadores, unidades y convenciones. |
| Redacción matemática | Explicaciones precisas y adaptadas a la audiencia. |
| Composición de ecuaciones | Renderizado inline y en bloque, fracciones, raíces, sumatorias, integrales, matrices, sistemas y ecuaciones multilínea. |
| Nomenclatura | Definición de variables, parámetros y unidades; evitar símbolos ambiguos. |
| Demostraciones | Presentación estructurada y fiel al argumento de origen. |
| Referencias cruzadas | Numeración y vinculación de ecuaciones, teoremas, figuras y tablas cuando sean necesarias. |
| Exportación | Selección de un mecanismo adecuado a Markdown, DOCX, PDF, HTML y PPTX. |
| Calidad editorial | Jerarquía, tipografía, espaciado, contraste, legibilidad y coherencia con la plantilla del usuario. |
| Calidad matemática | Comparación semántica entre la fuente y el resultado; identificación de pérdidas o cambios. |
| Trazabilidad | Registro de fuente, perfil, herramientas, versiones, decisiones de exportación y estado de verificación. |

## 7. Estrategia de composición y formatos

LaTeX será la representación preferente de las expresiones matemáticas intercambiables. Markdown con bloques matemáticos es un candidato natural para contenido fuente portable, sin imponerlo cuando el proyecto ya utilice LaTeX, DOCX u otra representación estructurada. El agente debe preservar documentos existentes y sus plantillas cuando corresponda.

| Formato | Tecnología candidata | Resultado esperado | Consideración |
|---|---|---|---|
| Markdown (.md) | Sintaxis LaTeX inline y en bloque | Fuente legible, portable y renderizable | Verificar el dialecto y el visor de destino, incluidos los de GitHub cuando aplique. |
| Word (.docx) | OMML; Pandoc u otro mecanismo compatible | Ecuaciones nativas, editables y ajustadas al documento | Inspeccionar la estructura DOCX y el renderizado; no asumir cobertura completa de macros LaTeX. |
| PDF (.pdf) | LaTeX con LuaLaTeX o XeLaTeX; conversión adecuada al documento | Composición tipográfica profesional, fuentes correctas y paginación estable | Mantener la fuente editable aparte; PDF es el producto de publicación. |
| HTML (.html) | MathJax o KaTeX | Fórmulas renderizadas y adaptables a pantalla | Considerar accesibilidad, compatibilidad de macros y necesidad de recursos locales u offline. |
| PowerPoint (.pptx) | Ecuaciones Office nativas cuando el flujo lo permita; SVG como alternativa | Fórmulas legibles, integradas en la diapositiva | Comprobar editabilidad real y compatibilidad con la versión objetivo. |

Pandoc es un candidato transversal para conversión entre formatos, no una dependencia obligatoria de todos los flujos. En caso de fallback vectorial, documentar la pérdida de editabilidad matemática. Las imágenes rasterizadas serán una excepción justificada y no la opción predeterminada.

La selección de librerías, motores, versiones y rutas concretas se realizará durante el diseño técnico y el piloto. Ninguna compatibilidad específica se considera probada en este documento.

## 8. Flujo operativo propuesto

| Fase | Actividad | Resultado |
|---|---|---|
| 1. Brief editorial | Identificar audiencia, propósito, formatos, plantilla y restricciones. | Perfil editorial y alcance acordados. |
| 2. Preflight | Inspeccionar entorno, fuente, motores de conversión, renderizadores, permisos y capacidades. | Estrategia de composición y exportación viable. |
| 3. Estructuración | Inventariar fórmulas, nomenclatura, supuestos, referencias y estado de verificación; organizar la narrativa. | Contenido estructurado con fuente matemática identificable. |
| 4. Composición y exportación | Generar el entregable con la representación adecuada para cada formato. | Artefactos candidatos. |
| 5. Control de calidad iterativo | Revisar semántica, estructura, renderizado y legibilidad; corregir problemas dentro del alcance aprobado. | Artefactos revisados y hallazgos documentados. |
| 6. Consolidación | Entregar archivos, fuentes y evidencia relevante; indicar limitaciones pendientes. | Publicación reproducible y lista para revisión del usuario. |

El agente puede automatizar el ciclo de composición, inspección y corrección. Debe consultar al humano cuando una modificación cambie el significado del modelo, elimine una condición material, altere una conclusión o requiera una decisión editorial fuera del alcance acordado.

## 9. Preflight y portabilidad

MCE será una sola Skill para Windows y macOS, instalada o sincronizada por máquina. No dependerá de una computadora concreta.

El preflight deberá identificar el sistema operativo, arquitectura, shell, permisos, fuente disponible, formato de destino, plantillas, fuentes tipográficas, motores de composición y conversores. Verificará la capacidad efectiva de generar e inspeccionar el formato requerido, idealmente mediante una prueba mínima cuando el entorno lo permita.

Estados operativos propuestos:

| Estado | Comportamiento |
|---|---|
| Capacidad completa | Componer, exportar y realizar control de calidad técnico y visual. |
| Capacidad parcial | Generar fuentes o formatos soportados; registrar las verificaciones pendientes. |
| Dependencia ausente o incompatible | Identificar el bloqueo, proponer alternativas y solicitar autorización antes de instalar o modificar herramientas. |
| Renderizado no verificable | No declarar validación visual completa; entregar evidencia disponible e indicar qué falta. |

La falta de un motor de PDF, por ejemplo, no debería impedir elaborar un Markdown correcto ni generar un DOCX si existe un flujo independiente operativo.

## 10. Arquitectura conceptual de la Skill

Estructura candidata, pendiente de revisión con `skill-creator` y Codex CLI:

```text
graciela/
├── SKILL.md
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

`graciela/SKILL.md` definirá activación, responsabilidades, selección de perfil, flujo operativo y condiciones de cierre. Su nombre corto invocable será Graciela; la descripción indicará las tareas que deben activarla aun cuando el usuario no mencione el nickname. Las referencias contendrán criterios especializados y alternativas de exportación por plataforma. Las plantillas serán opcionales cuando el proyecto cuente con formatos propios.

La primera versión priorizará instrucciones y herramientas existentes. Los scripts auxiliares, validadores ejecutables y automatizaciones se incorporarán cuando los pilotos demuestren su necesidad. Las fuentes, documentos y resultados permanecerán en cada proyecto, no dentro de la instalación global de MCE.

## 11. Interoperabilidad con Sotero (Formal Mathematical Engineering, FME)

En esta sección, **Sotero** designa la Skill documentada que aplica la disciplina FME. La interoperabilidad futura prevista es entre MCE y los modelos, propiedades y evidencias producidos con Sotero; FME sigue siendo el nombre de la disciplina, no el nombre de otra Skill.

```mermaid
flowchart TD
    A[Humano + LLM: problema y modelo] --> B[Sotero: formalización FME y verificación en Lean]
    B --> C[Especificación matemática y evidencia]
    D[Modelo o contenido matemático externo] --> E[MCE: comunicación y composición]
    C --> E
    E --> F[Scientific / Technical / Executive]
    F --> G[Markdown / Word / PDF / HTML / PowerPoint]
```

Sotero y MCE conservarán responsabilidades independientes:

- **Sotero (FME):** formalización, obligaciones de demostración, verificación deductiva y evidencia correspondiente.
- MCE: redacción, adaptación editorial, composición tipográfica, exportación y control de calidad del documento.

Un contrato de intercambio futuro debería identificar el modelo aprobado y su versión, las fórmulas y nomenclatura, supuestos y dominios, propiedades, obligaciones y su estado, referencias a evidencia, limitaciones relevantes y restricciones editoriales. El formato concreto de intercambio se decidirá después de estabilizar Sotero; no se exige construir un esquema de datos nuevo en la primera versión de MCE.

MCE nunca deberá transformar una propiedad pendiente o no resuelta en una afirmación formalmente verificada. La presentación puede simplificarse, pero las condiciones materiales deben mantenerse o referenciarse inequívocamente. Una modificación semántica de un modelo producido con Sotero requerirá volver al proceso de aprobación y, cuando corresponda, de verificación formal.

## 12. Control de calidad y criterios de aceptación

El cierre distinguirá tres dimensiones: fidelidad del contenido matemático, calidad estructural del formato y calidad visual del resultado. Una inspección visual no equivale a una demostración matemática; tampoco basta con que una herramienta de conversión termine sin errores.

| Prueba | Criterio de aceptación |
|---|---|
| Fidelidad matemática | Se conservan signos, operadores, índices, dominios, hipótesis y agrupaciones materiales respecto de la fuente aprobada. |
| Cobertura tipográfica | Una colección representativa de fórmulas inline, fracciones, exponentes, sumatorias, integrales, matrices y expresiones multilínea se renderiza correctamente. |
| Editabilidad DOCX | Las ecuaciones que deban ser editables se representan como ecuaciones Office nativas; las excepciones se identifican. |
| Renderizado Markdown | No aparecen delimitadores ni comandos LaTeX sin procesar en el visor objetivo para las fórmulas que deberían renderizarse. |
| PDF | Se verifica paginación, legibilidad, fuentes, ausencia de recortes y correcta disposición de fórmulas. |
| Referencias cruzadas | Numeración y referencias coherentes, sin referencias rotas ni etiquetas duplicadas. |
| Presentación | Ecuaciones legibles al tamaño de visualización previsto, sin desbordamientos, superposición ni pérdida de información. |
| Perfiles editoriales | Un mismo modelo conserva su significado en los tres perfiles y presenta una adaptación perceptible a cada audiencia. |
| Integración con Sotero | Se preservan los estados de verificación y referencias a evidencia; no se atribuye una certificación inexistente. |
| Operación degradada | Ante una dependencia ausente, MCE produce lo que sea viable y declara lo que no pudo comprobar. |
| Reproducibilidad | Se registran fuentes, herramientas y decisiones necesarias para repetir el flujo. |

La metodología de inspección semántica deberá definirse por formato. Cuando exista una representación estructurada, se priorizará su comparación con la fuente; cuando sea insuficiente, se complementará con inspección visual y revisión humana. No se promete una comprobación universal automática de equivalencia matemática entre formatos.

## 13. MVP y roadmap

### Etapa 0 — Conservar el diseño aprobado

Mantener este documento como referencia para un proyecto futuro. Concluir la implementación y validación de Sotero antes de abordar su integración. No es necesario instalar dependencias ni modificar Sotero en esta etapa.

### Etapa 1 — Diseño técnico de MCE

Evaluar las herramientas y Skills existentes, sus licencias y capacidades reales. Definir activadores, estructura definitiva, preflight, reglas editoriales, criterios de calidad y matriz de compatibilidad. Utilizar la Skill de creación de Skills de Codex cuando esté disponible. Solicitar aprobación antes de implementar.

### Etapa 2 — MVP independiente

Priorizar Markdown, Word y PDF, con los tres perfiles editoriales como requisito desde el comienzo. Seleccionar un modelo de referencia y una colección de ecuaciones representativas. Crear la Skill, probar la generación y comparar la calidad de los tres perfiles.

### Etapa 3 — Ampliación y portabilidad

Incorporar y validar HTML y PowerPoint, probar flujos en los sistemas operativos objetivo, documentar limitaciones y fortalecer los controles de calidad que lo requieran. La elección de plataformas de prueba y versiones se confirmará al iniciar el proyecto.

### Etapa 4 — Integración Sotero + MCE

Diseñar y probar el contrato de intercambio con Sotero sobre un modelo realmente verificado. Mantener ambas Skills invocables de manera independiente. Validar que el documento publicado conserva las propiedades aprobadas, sus condiciones y el estado de las obligaciones.

### Definición de éxito del MVP

MCE debe poder transformar un mismo modelo matemático en entregables Markdown, DOCX y PDF con perfiles Scientific, Technical y Executive claramente diferenciados, sin perder condiciones matemáticas relevantes y con evidencia de que las fórmulas se renderizan correctamente en los destinos probados. Las ecuaciones de Word deberán ser nativas y editables cuando se establezca ese requisito. El alcance no probado permanecerá explícitamente pendiente.

## 14. Referencias técnicas candidatas

Recursos para evaluar durante el diseño técnico, no dependencias aprobadas ni resultados de una auditoría:

- LaTeX Project: https://www.latex-project.org/
- Pandoc: https://pandoc.org/MANUAL.html
- MathJax: https://docs.mathjax.org/
- KaTeX: https://katex.org/docs/supported.html
- Office Open XML / OfficeMath: https://learn.microsoft.com/en-us/office/open-xml/
- Codex: https://developers.openai.com/codex/
- Lean (para interoperabilidad con FME): https://lean-lang.org/

Las alternativas de terceros deberán revisarse antes de reutilizar sus instrucciones o código, incluyendo licencia, mantenimiento, seguridad, compatibilidad y resultados reales.

## 15. Decisiones y pendientes

| Decisión | Estado |
|---|---|
| Crear MCE como Skill independiente de Sotero (FME) | Aprobada |
| Mantener interoperabilidad futura con Sotero (FME) | Aprobada |
| Incorporar perfiles Scientific, Technical y Executive | Aprobada |
| Utilizar LaTeX como representación matemática preferente | Aprobada conceptualmente |
| Cubrir Markdown, Word, PDF, HTML y PowerPoint | Aprobada como visión de producto |
| Priorizar herramientas existentes y mínima complejidad | Aprobada |
| Desarrollar MCE en una conversación y proyecto futuros | Aprobada |
| Preflight y portabilidad entre Windows y macOS | Propuesta de diseño inspirada en el trabajo de Sotero (FME) |
| Orden de implementación, estructura de archivos y MVP | Propuesta inicial; por aprobar en diseño técnico |
| Motores, dependencias, versiones, licencia y pruebas concretas | Pendientes |

## 16. Instrucción de arranque para el proyecto futuro

> Quiero desarrollar la Agent Skill reutilizable para Codex CLI cuyo nombre formal de proyecto es Mathematical Communication Engineering (MCE) y cuyo nickname invocable será Graciela (`name: graciela`). Lee íntegramente `MCE_Product_Document_v0.1.md` como especificación inicial del producto. Cuando un usuario diga «busca la skill Graciela» o «usa a Graciela», debe identificarse esta Skill; también debe activarse por solicitudes de redacción, adaptación, composición, exportación o revisión matemática descritas en su metadata. MCE será independiente de la Skill Sotero, que aplica Formal Mathematical Engineering (FME), aunque deberá contemplar su futura interoperabilidad. Los tres perfiles editoriales —Scientific, Technical y Executive— son un requisito central. Analiza las herramientas y Skills existentes, las capacidades del entorno y las alternativas para preservar ecuaciones nativas, editables y tipográficamente correctas. Propón una arquitectura mínima, un preflight para los sistemas objetivo, un flujo de composición y exportación, y un plan de pruebas con criterios de aceptación observables. Distingue las decisiones aprobadas de las decisiones técnicas pendientes. Estamos en fase de diseño: no desarrolles código, instales dependencias ni modifiques Sotero hasta que apruebe la propuesta.

---

**FME — Mathematical correctness.**

**MCE — Mathematical communication.**

El objetivo conjunto es transformar conocimiento matemático en resultados rigurosos, reproducibles y comunicables con excelencia editorial.
