# Evidencia de integración Graciela–Sotero

## Aprobación y modelo

El usuario aprobó esta especificación y los límites de ejecución el 2026-12-10: Lean 4 con dependencias fijadas, hasta ocho intentos por obligación, 15 minutos por ciclo y 90 segundos por ejecución incremental. El ciclo cerró tras la primera ejecución que comprobó las tres obligaciones.

El modelo formal usa un tipo finito `ι`, pesos reales no negativos cuya suma es uno, indicadores reales en `[0,1]` y `score w x = ∑ i, w i * x i`. En el piloto, `ι = Fin 2`. Las razones exactas `3/5`, `2/5`, `4/5`, `7/10`, `3/5`, `9/10`, `19/25` y `18/25` corresponden respectivamente a los pesos, los dos vectores de escenario y sus resultados. Los decimales publicados son sus representaciones exactas.

## Resultados Lean

| ID | Declaración | Resultado | Supuestos conservados |
|---|---|---|---|
| O-01a | `WeightedIndex.p1` | Demostrada | Pesos admisibles e indicadores en `[0,1]` implican `0 ≤ score`. |
| O-01b | `WeightedIndex.p2` | Demostrada | Los mismos supuestos implican `score ≤ 1`. |
| O-02 | `WeightedIndex.O02_scenario_one` | Demostrada | Escenario `(4/5, 7/10)` y pesos `(3/5, 2/5)` producen `19/25 = 0.76`. |
| O-03 | `WeightedIndex.O03_scenario_two` | Demostrada | Escenario `(3/5, 9/10)` y pesos `(3/5, 2/5)` producen `18/25 = 0.72`. |

O-01 se divide en dos declaraciones Lean porque la especificación aprobada enuncia la conjunción `0 ≤ S ∧ S ≤ 1`. Juntas prueban esa propiedad para el dominio general indicado. O-02 y O-03 son comprobaciones exactas para las entradas del ejemplo. El origen del ejemplo es sintético, por tanto los resultados no son validación empírica de datos externos.

## Ejecución y auditoría

- Entorno: Windows 26H2, x64, PowerShell. Lean 4.36.0, commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9`; elan 4.5.0.
- Dependencia: Mathlib del proyecto Sotero, revisión `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.
- Ejecución: compilé los archivos de modelo, pruebas y escenarios con el ejecutable fijado y las bibliotecas Mathlib ya disponibles localmente. `WeightedIndex.Model`, `WeightedIndex.Proofs` y `WeightedIndex.Scenarios` terminaron sin errores. `Scenarios.lean` imprimió la auditoría para las cuatro declaraciones.
- Axiomas observados en cada declaración: `propext`, `Classical.choice`, `Quot.sound`. Coinciden con la política permitida de Sotero. No aparecen `sorryAx`, `native_decide` ni axiomas añadidos.
- La invocación `lake env lean` en el checkout de Sotero excedió 90 segundos sin salida y se detuvo. La comprobación equivalente con el ejecutable Lean de esa toolchain y las bibliotecas ya compiladas concluyó correctamente. No se descargaron dependencias ni se cambió la configuración de Elan.

## Artefactos

Los fuentes reproducibles incluidos en `lean/WeightedIndex/` comprenden el modelo, las pruebas generales copiadas de la base Sotero, sus tipos de referencia aprobados y la auditoría. `Scenarios.lean` contiene O-02 y O-03. La [especificación aprobada](sotero-integration-spec.md) registra el alcance. El modelo y los tres perfiles publicables enlazan esta evidencia junto a sus resultados.

La prueba cubre la proposición matemática exacta. No demuestra equivalencia con una implementación de coma flotante, redondeos, normalización de datos ni tratamiento de valores faltantes. La exportación visual de los formatos se probó en Windows según el [QA del piloto](QA.md). La validación macOS/Linux permanece diferida hasta disponer del hardware necesario.
