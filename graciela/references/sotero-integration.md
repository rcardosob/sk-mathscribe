# Sotero exchange and publication contract

Use this reference when the supplied source contains Sotero or Lean verification artifacts, or the user requests a publication of formally verified mathematics. Sotero handles the mathematical model, proof obligations and Lean evidence. Graciela handles the editorial transformation and export.

## Exchange record

For each published property, retain its stable obligation ID, approved mathematical statement, assumptions and domains, current status, fully qualified Lean declaration, Lean/toolchain and dependency revision, execution result, axiom audit and evidence location. State separately any empirical validation and correspondence with an external numerical implementation. Preserve units, precision, rounding and limitations from the source.

Use the source's actual status. A proof attempt, unavailable toolchain, unrun check, `sorry`, unresolved obligation, or refutation must never be described as demonstrated. When editing text or notation would change a model, hypothesis, domain or conclusion, obtain renewed mathematical review before publishing that claim.

## Publication checks

Before export, compare every reported property and condition with the approved specification and Lean declaration. Confirm that the status matches the evidence record and that links to declarations and evidence resolve. Repeat the comparison after adaptation in each profile. Keep formal proof, empirical evidence, and visual or editorial QA as separate claims.

## Pilot contract

The [approved integration specification](../../docs/pilot/sotero-integration-spec.md) defines the weighted-score model and obligations O-01 to O-03. The [pilot verification record](../../docs/pilot/sotero-integration.md) records Lean results and their scope.
