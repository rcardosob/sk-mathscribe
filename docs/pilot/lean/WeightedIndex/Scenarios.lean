import WeightedIndex.Proofs

/-! Exact scenario calculations approved in the Graciela–Sotero integration spec. -/
namespace WeightedIndex

open scoped BigOperators

noncomputable def pilotWeights : Fin 2 → ℝ := fun i => if i.val = 0 then 3 / 5 else 2 / 5
noncomputable def scenarioOne : Fin 2 → ℝ := fun i => if i.val = 0 then 4 / 5 else 7 / 10
noncomputable def scenarioTwo : Fin 2 → ℝ := fun i => if i.val = 0 then 3 / 5 else 9 / 10

theorem O02_scenario_one : score pilotWeights scenarioOne = 19 / 25 := by
  norm_num [score, pilotWeights, scenarioOne]

theorem O03_scenario_two : score pilotWeights scenarioTwo = 18 / 25 := by
  norm_num [score, pilotWeights, scenarioTwo]

#print axioms p1
#print axioms p2
#print axioms O02_scenario_one
#print axioms O03_scenario_two
end WeightedIndex
