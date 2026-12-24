import Research.Architecture

namespace Research

/-- When each architecture can produce the other, positive capacity
weights exist exactly when each direct reproduction coefficient is below
one and the round-trip reproduction product fits within the two slacks. -/
theorem mutualReproductionBudget (aa ab ba bb : Rat) (hab : 0 < ab) (hba : 0 < ba) :
    (∃ u v : Rat, 0 < u ∧ 0 < v ∧ aa*u + ab*v ≤ u ∧ ba*u + bb*v ≤ v) ↔
      aa < 1 ∧ bb < 1 ∧ ab*ba ≤ (1-aa)*(1-bb) := by
  constructor
  · rintro ⟨u,v,hu,hv,rowA,rowB⟩
    have abv := Rat.mul_pos hab hv
    have bau := Rat.mul_pos hba hu
    have au : ab*v ≤ (1-aa)*u := by grind
    have bv : ba*u ≤ (1-bb)*v := by grind
    have aaSmall : aa < 1 := by
      apply (Rat.mul_lt_mul_right hu).mp
      grind
    have bbSmall : bb < 1 := by
      apply (Rat.mul_lt_mul_right hv).mp
      grind
    have cross := Rat.le_trans
      (Rat.mul_le_mul_of_nonneg_right au (Rat.le_of_lt bau))
      (Rat.mul_le_mul_of_nonneg_left bv (Rat.le_trans (Rat.le_of_lt abv) au))
    refine ⟨aaSmall, bbSmall, ?_⟩
    have scale := Rat.mul_pos hu hv
    have rearranged : (ab*ba)*(u*v) ≤ ((1-aa)*(1-bb))*(u*v) := by grind
    rw [← Rat.not_lt, ← Rat.mul_lt_mul_right scale, Rat.not_lt]
    exact rearranged
  · rintro ⟨aaSmall, bbSmall, cross⟩
    exact ⟨ab, 1-aa, hab, by grind, by grind, by grind⟩

/-- Compose the positive-weight criterion with the verified recurrence.
Nonnegative entries keep every generation in the nonnegative cone. -/
theorem mutualGenerationBudget (aa ab ba bb : Rat)
    (haa : 0 ≤ aa) (hab : 0 < ab) (hba : 0 < ba) (hbb : 0 ≤ bb) :
    (∃ u v : Rat, 0 < u ∧ 0 < v ∧ ∀ a b : Rat, 0 ≤ a → 0 ≤ b → ∀ n : Nat,
      let p := evolve (offspring aa ab ba bb) (a,b) n
      p.1*u + p.2*v ≤ a*u + b*v) ↔
      aa < 1 ∧ bb < 1 ∧ ab*ba ≤ (1-aa)*(1-bb) := by
  rw [← mutualReproductionBudget aa ab ba bb hab hba]
  simp only [generationBudget aa ab ba bb _ _ haa
    (Rat.le_of_lt hab) (Rat.le_of_lt hba) hbb]

/-- At unit direct reproduction in both types, even one positive
one-way flow creates demand that no positive weights absorb. -/
theorem oneWayCriticalBudget (ab : Rat) (hab : 0 < ab) :
    ¬ ∃ u v : Rat, 0 < u ∧ 0 < v ∧ 1*u + ab*v ≤ u ∧ 0*u + 1*v ≤ v := by
  rintro ⟨u,v,_,hv,rowA,_⟩
  have extra := Rat.mul_pos hab hv
  grind

/-- Starting with one A unit, persistent one-way flow adds the same mass
of B at every generation. This exhibits growth at unit diagonal entries. -/
theorem oneWayCriticalGrowth (ab : Rat) (n : Nat) :
    evolve (offspring 1 ab 0 1) (1,0) n = (1, (n : Rat)*ab) := by
  induction n with
  | zero => simp [evolve]
  | succ n ih =>
    simp only [evolve, ih, offspring, Rat.natCast_add]
    congr 1 <;> grind

end Research
