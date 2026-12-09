# Especificación de integración Graciela–Sotero

## Intención y alcance

Usar el modelo sintético de promedio ponderado del piloto de Graciela para formalizar en Lean una propiedad general del puntaje y enlazar el resultado con la publicación matemática. La comprobación en Windows establecerá la primera evidencia. La validación de Graciela en macOS y Linux queda diferida hasta disponer de hardware capaz de ejecutar Sotero y se reanudará después de T4.2.

## Modelo candidato para aprobación

Sea `n : Nat` con `0 < n`. Sean `q w : Fin n → ℝ`. Para todo `i : Fin n`, se asume `0 ≤ q i ≤ 1` y `0 ≤ w i`. Se asume `∑ i, w i = 1`. Defínase `S = ∑ i, w i * q i`.

## Obligaciones candidatas

| ID | Propiedad propuesta | Estado |
|---|---|---|
| O-01 | Bajo los supuestos anteriores, `0 ≤ S ∧ S ≤ 1`. | Aprobada por el usuario el 2026-12-10; resultado en [evidencia de verificación](sotero-integration.md) |
| O-02 | Para `n = 2`, pesos `(3/5, 2/5)` e indicadores `(4/5, 7/10)`, el puntaje es `19/25` (`0.76`). | Aprobada por el usuario el 2026-12-10; resultado en [evidencia de verificación](sotero-integration.md) |
| O-03 | Para `n = 2`, pesos `(3/5, 2/5)` e indicadores `(3/5, 9/10)`, el puntaje es `18/25` (`0.72`). | Aprobada por el usuario el 2026-12-10; resultado en [evidencia de verificación](sotero-integration.md) |

La matriz publicada contiene ambos vectores de indicadores por fila. El informe declara que son escenarios sintéticos y conserva esa calificación.

## Aprobación y ejecución

Antes de editar formalizaciones Lean, confirmar qué obligaciones y definiciones aprueba el usuario, la política axiomática, los archivos autorizados y los límites de ejecución. Propuesta operativa: Lean 4 con dependencias fijadas en el proyecto, hasta 8 intentos por obligación, 15 minutos para el ciclo y 90 segundos por ejecución incremental. Sin verificación ejecutada, registrar el estado como pendiente.

## Contrato de publicación

Graciela citará el ID, la formulación aprobada, su estado, la declaración Lean y referencia a evidencia. Conservará los dominios, hipótesis, valores exactos y el carácter sintético del ejemplo. Un fallo de prueba, falta de ejecución o verificación pendiente no se presentará como propiedad demostrada.
