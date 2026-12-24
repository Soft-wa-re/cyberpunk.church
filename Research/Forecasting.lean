import Lean

namespace Research

/-- Two exhaustive forecast outcomes. The inputs are probability-weighted payoff
    gains from switching actions. Keeping the baseline action has gain zero. -/
def binaryRefinementGain (first second : Int) : Int :=
  max 0 first + max 0 second - max 0 (first + second)

/-- Refinement has value precisely through action disagreement. Under
    disagreement its value is the smaller weighted loss of committing early. -/
theorem binaryRefinementGain_eq (first second : Int) :
    binaryRefinementGain first second =
      min (max 0 first + max 0 second) (max 0 (-first) + max 0 (-second)) := by
  unfold binaryRefinementGain
  omega

/-- A perfect refinement available by the deadline strictly beats immediate
    commitment exactly when both kinds of premature commitment cost more. -/
theorem binaryRefinementWorthwhile (first second cost : Int)
    (finish deadline : Nat) (nonnegativeCost : 0 ≤ cost) :
    (finish ≤ deadline ∧ cost < binaryRefinementGain first second) ↔
      finish ≤ deadline ∧
        ((cost < first ∧ cost < -second) ∨ (cost < second ∧ cost < -first)) := by
  rw [binaryRefinementGain_eq]
  omega

/-- Gains of switching conditional on each detailed forecast output, already
weighted by the output probabilities. The coarse output merges this list
into a single cell. Positive entries favor switching and negative entries
favor keeping the baseline action. -/
def cellRefinementGain (gains : List Int) : Int :=
  (gains.map (max 0)).sum - max 0 gains.sum

/-- The gain from splitting a coarse cell is the smaller total loss from
being forced to take one action throughout that cell. -/
theorem cellRefinementGain_eq (gains : List Int) :
    cellRefinementGain gains =
      min (gains.map (max 0)).sum (gains.map (fun g => max 0 (-g))).sum := by
  have sides (gs : List Int) :
      gs.sum = (gs.map (max 0)).sum - (gs.map (fun g => max 0 (-g))).sum := by
    induction gs with
    | nil => decide
    | cons g gs ih =>
      simp only [List.map_cons, List.sum_cons]
      omega
  unfold cellRefinementGain
  rw [sides gains]
  omega

private theorem positiveTotal_iff (gains : List Int) :
    0 < (gains.map (max 0)).sum ↔ ∃ g ∈ gains, 0 < g := by
  induction gains with
  | nil => simp
  | cons g gs ih =>
    have nonnegative : 0 ≤ (gs.map (max 0)).sum := by
      clear ih
      induction gs with
      | nil => decide
      | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons]
        omega
    simp only [List.map_cons, List.sum_cons, List.mem_cons, exists_eq_or_imp]
    rw [← ih]
    omega

/-- Strict benefit from refinement requires opposite preferred actions
within the same coarse cell. Ties do not generate a benefit. -/
theorem cellRefinementPositive (gains : List Int) :
    0 < cellRefinementGain gains ↔
      (∃ g ∈ gains, 0 < g) ∧ (∃ g ∈ gains, g < 0) := by
  rw [cellRefinementGain_eq]
  have positiveMin (a b : Int) : 0 < min a b ↔ 0 < a ∧ 0 < b := by omega
  rw [positiveMin, positiveTotal_iff]
  rw [show (gains.map (fun g => max 0 (-g))).sum =
      ((gains.map (fun g : Int => -g)).map (max 0)).sum by simp [List.map_map, Function.comp_def]]
  rw [positiveTotal_iff]
  simp only [List.mem_map]
  constructor
  · rintro ⟨positive, _, ⟨g, member, rfl⟩, negative⟩
    exact ⟨positive, g, member, by omega⟩
  · rintro ⟨positive, g, member, negative⟩
    exact ⟨positive, -g, ⟨g, member, rfl⟩, by omega⟩

end Research
