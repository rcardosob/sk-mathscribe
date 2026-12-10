# Mathematical Communication Engineering (MCE)
## Implementation Plan · v0.1 — plan canónico

| Campo | Definición |
|---|---|
| Producto | Mathematical Communication Engineering (MCE) |
| Documentos base | `MCE_Product_Document_v0.1.md`, `MCE_Product_Spec_v0.2.md`, `MCE_Technical_Design_v0.2.md` |
| Modo de trabajo | Directo (sin subagentes) |
| Estado | Proyecto cerrado el 2026-12-10. Graciela validada en Windows y macOS para los formatos documentados. Sin pendientes en el alcance del plan. |
| Regla canónica | Este documento es la única checklist viva de MCE. Las copias en worktrees u otras ramas no son fuente de verdad. |

> **Terminología FME/Sotero.** Formal Mathematical Engineering (FME) es la disciplina de formalización y verificación matemática; **Sotero** es la Skill documentada que la aplica mediante Lean. La integración futura de MCE es con Sotero y los artefactos que produzca. Usa «FME» para la disciplina y «Sotero» para la Skill.

> **Nombre formal y nickname.** MCE (Mathematical Communication Engineering) es el nombre formal del proyecto. **Graciela** es el nickname invocable de la Skill (`name: graciela`). Las peticiones «busca la skill Graciela» y «usa a Graciela» son invocaciones directas; la descripción de la Skill debe permitir su selección automática por solicitudes compatibles aunque no se diga el nickname.

---

## 0. Checklist vivo

**Fase 0 — Base documental**
- [x] T0.1 Product Spec (`MCE_Product_Spec_v0.2.md`) — documento base en `e0ce91a`.
- [x] T0.2 Diseño técnico (`MCE_Technical_Design_v0.1.md`) — documento base en `e0ce91a`.
- [x] T0.3 Plan canónico (este documento) — documento base en `e0ce91a`.
- [x] T0.4 Verificación cruzada de los cuatro documentos, conciliación con el historial local y registro del nombre Graciela en el commit que cierra la fase.

**Fase 1 — Diseño técnico y aprobación**
- [x] T1.1 Inventario inicial de herramientas en Windows. La corrida posterior de macOS añadió sus resultados a §4.3 del Diseño Técnico.
- [x] T1.2 El usuario aprobó el diseño del MVP el 2026-12-09. Estructura, frontmatter y criterios registrados en el Diseño Técnico v0.2.

**Fase 2 — MVP independiente**
- [x] T2.1 Andamiaje en `graciela/`. Frontmatter y los siete recursos enlazados verificados. Las recetas operativas corresponden a T2.2.
- [x] T2.2 Workflows Markdown, Word y PDF con los tres perfiles. Muestra mínima verificada en Windows con Pandoc, Edge y Word.
- [x] T2.3 Piloto en `docs/pilot/` con un modelo, tres perfiles y nueve entregables. Verificadas la estructura de las fórmulas y la generación de archivos.
- [x] T2.4 QA y trazabilidad verificados en Windows. El [registro del piloto](pilot/QA.md) documenta los formatos y la activación.

**Fase 3 — Ampliación y portabilidad**
- [x] T3.1 HTML autónomo con MathML nativo en Edge y PowerPoint con ecuaciones Office editables en Windows. [Evidencia y alcance](pilot/QA.md).
- [x] T3.2 Validación de Windows y macOS para Markdown, DOCX, PDF, HTML y PPTX en las rutas documentadas. [Registro de QA](pilot/QA.md).

**Fase 4 — Integración Sotero (FME) + MCE**
- [x] T4.1 Contrato probado con el modelo aprobado del promedio ponderado, obligaciones O-01–O-03 y evidencia Lean. [Contrato y resultados](pilot/sotero-integration.md)
- [x] T4.2 Los tres perfiles y sus doce exportaciones conservan obligaciones, condiciones y estados. El usuario aprobó la inspección visual final de HTML, PDF y PPTX. [Estado y evidencia](pilot/QA.md)

Cada fase se cierra con: implementación → verificación enfocada y completa relevante → corrección de hallazgos → validación de cierre → commit local. No se inicia la Fase 4 sin verificar HTML y PowerPoint en Windows. La validación de T3.2 en Windows y macOS se ejecutó después de cerrar la integración. **No se hace `push`**; esa decisión es exclusivamente del usuario.

## 1. Orden de ejecución obligatorio

1. **Fase 0 → Fase 1 → Fase 2 → Fase 3 → Fase 4.** Windows y macOS son los entornos objetivo del plan.
2. La integración con Sotero (Fase 4) espera a que la Skill Sotero esté estabilizada (§13 de la v0.1).
3. Sin aprobación del diseño técnico no se escribe `SKILL.md` definitivo: se trabaja con stubs marcados como `pendiente de aprobación`.

## 2. Definición de hecho por tarea

Toda tarea se considera cerrada solo si cumple **todos** estos criterios:

| Criterio | Cómo se verifica |
|---|---|
| C1. Implementación completa | El artefacto existe en el repo y coincide con su sección del Spec/Diseño. |
| C2. Verificación ejecutada | Se leyó/ejecutó lo implementado; se revisaron estructura, enlaces y referencias cruzadas. |
| C3. Hallazgos resueltos | Toda errata, inconsistencia o gap detectado se corrigió o se registró como pendiente explícito. |
| C4. Trazabilidad registrada | El commit local cita qué documentos y secciones valida. |
| C5. Sin regresión | Los documentos ya cerrados siguen coherentes entre sí (nombres, versiones, decisiones). |

## 3. Verificación por fase

### Fase 0 — Base documental

- [x] Los cuatro documentos coinciden en el nombre de la Skill, el alcance del MVP y el orden de aprobación y piloto.
- [x] El mapa de trazabilidad del Spec (§12) referencia las secciones de origen de la v0.1.
- [x] La matriz de exportaciones del Diseño Técnico distingue compatibilidad pendiente de resultados observados.
- [x] La trazabilidad de la Fase 0 refleja el historial de `main`. El commit `e0ce91a` incorporó juntos los documentos de T0.1–T0.3. T0.4 registra su revisión en un commit posterior.

### Fase 1 — Diseño técnico

- [x] Inventario de herramientas realizado por SO con versiones observadas y ausencias de acceso justificadas.
- [x] La disponibilidad de herramientas y la evidencia de exportación figuran por separado en §4.3. El piloto de la Fase 2 registra la evidencia de los formatos del MVP.
- [x] El usuario aprobó estructura, frontmatter y criterio de cierre antes de la Fase 2.

### Fase 2 — MVP

Definición de éxito (v0.1 §13): un mismo modelo transformado en Markdown, DOCX y PDF con perfiles Scientific, Technical y Executive claramente diferenciados, sin perder condiciones matemáticas relevantes y con evidencia de renderizado correcto en los destinos probados. Las ecuaciones DOCX son nativas y editables cuando se exige.

- [x] Piloto con un modelo de referencia y fórmulas en línea, fracciones, exponentes, sumatorias, integrales, matrices y multilínea.
- [x] Codex cargó Graciela con `$graciela`, una mención en español y una petición compatible por intención. El caso dedicado a Lean seleccionó Sotero.
- [x] Los tres perfiles conservan el significado y presentan adaptación perceptible por audiencia.
- [x] DOCX con ecuaciones nativas y una prueba de edición por perfil.
- [x] Markdown renderizado en la vista MathML local con Edge.
- [x] PDF con paginación, legibilidad, fuentes, recortes y numeración verificados.
- [x] Referencias internas y destinos verificados en los tres formatos.
- [x] La publicación conserva como pendiente el estado de verificación formal de la fuente. El intercambio con Sotero se prueba en la Fase 4.
- [x] El caso de prueba con LuaLaTeX ausente devolvió la fuente y dejó pendiente el PDF obligatorio.
- [x] Fuentes, huellas, herramientas y decisiones registradas.

### Fase 3 — Ampliación

- [x] HTML y PPTX en Windows con sus gates propios (accesibilidad, recursos locales, editabilidad real en la versión objetivo).
- [x] Matriz de compatibilidad §4.3 llena (o con ausencias justificadas) en cada SO.
- [x] Limitaciones documentadas por plataforma.

### Fase 4 — Sotero (FME) + MCE

- [x] El contrato identifica modelo y versión, fórmulas/nomenclatura, supuestos/dominios, propiedades y obligaciones con estado, evidencia, limitaciones y restricciones editoriales.
- [x] La publicación conserva condiciones materiales y estado de obligaciones.
- [x] Ambas Skills siguen invocables de forma independiente.

## 4. Riesgos de ejecución del plan

| Riesgo | Mitigación |
|---|---|
| Empezar la Fase 2 sin aprobar el diseño | Gate en T1.2: aprobación formal documentada |
| Declarar compatibilidad sin prueba | Matriz §4.3: vacía = no probado |
| Integrar Sotero antes de su estabilización | Fase 4 al final; contrato primero sin esquema nuevo |
| Divergencia de planes en worktrees/ramas | Este documento es canónico; worktree solo con consentimiento del usuario |
| Scripts prematuros | `scripts/` solo cuando el piloto demuestre necesidad repetida |

## 5. Cambios, versionado y publicación

- Cada documento versiona por separado. Un cambio de aprobación incrementa la versión del documento afectado y actualiza sus referencias.
- La checklist de la §0 se actualiza al cerrar cada tarea: marcada, con hash de commit cuando corresponda.
- Los commits son locales. El `push` lo decide exclusivamente el usuario.
- La configuración de entornos (`.env`, credenciales, datos locales) no entra en commits ni en artefactos de despliegue; este plan no despliega infraestructura.

## 6. Estado actual

- **Fase 0:** base documental verificada en `main` y trazabilidad conciliada con el historial local.
- **Fase 1:** T1.1 verificada en `0a37726`. T1.2 completada con aprobación registrada en el Diseño Técnico v0.2.
- **Fase 2:** T2.1 en `4699661`, T2.2 en `27785b0` y T2.3 en `46aa9d1`. T2.4 cierra el MVP de Windows con evidencia en `docs/pilot/QA.md`.
- **Fase 3:** T3.1 verificada en Windows. T3.2 validada en Windows y macOS para las rutas probadas, con resultados y límites en el [registro de QA](pilot/QA.md#corrida-de-graciela-en-macos). Matriz §4.3 y limitaciones verificadas 2026-12-10.
- **Fase 4:** T4.1 y T4.2 cerradas en Windows. La corrida macOS usa el registro de evidencia de esa integración.
- **Cierre formal:** proyecto cerrado el 2026-12-10. Sin pendientes de validación en el alcance Windows/macOS. Límites externos conocidos: renderizador GitHub, motores PDF LaTeX y lector de pantalla (ver `docs/pilot/QA.md`).
- **Publicación:** avances en commits locales de `main`.

---

**FME — Mathematical correctness.**
**MCE — Mathematical communication.**
