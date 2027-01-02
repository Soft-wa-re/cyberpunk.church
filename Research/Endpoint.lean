import Research.Histories
import Research.Multiplicity

namespace Research

/-- Weight on a starting state after observing evidence at both boundaries.
The likelihoods describe conditionally independent reports given the trajectory. -/
def boundaryWeight {S : Type} (forward : S → S)
    (prior past future : S → Rat) (start : S) : Rat :=
  prior start * past start * future (forward start)

/-- Reverse evolution carries forward-conditioned weights to complete
endpoints. The initial prior and past-evidence likelihood survive reversal. -/
theorem reverseBoundaryWeight {S : Type} (forward backward : S → S)
    (undo : Function.RightInverse backward forward)
    (prior past future : S → Rat) (finish : S) :
    boundaryWeight forward prior past future (backward finish) =
      prior (backward finish) * past (backward finish) * future finish := by
  unfold boundaryWeight
  rw [undo finish]

/-- An endpoint label alone can supply the correct unnormalized weight
for each candidate exactly when that weight is constant on its fibers.
The label may omit the information needed to rank candidate histories. -/
theorem endpointWeightFactorization {S Label : Type} (forward backward : S → S)
    (undo : Function.RightInverse backward forward) (label : S → Label)
    (prior past future : S → Rat) :
    (∃ score : Label → Rat, ∀ y,
      score (label y) = boundaryWeight forward prior past future (backward y)) ↔
    (∀ x y, label x = label y →
      prior (backward x) * past (backward x) * future x =
        prior (backward y) * past (backward y) * future y) := by
  simp only [reverseBoundaryWeight forward backward undo]
  exact (labelFactorization label _ 0).symm

/-- Both complete endpoints match the same target with certainty.
The reversible update exchanges them, so uniform endpoint selection
and the reference ensemble produce different weights for the past. -/
theorem reversibleEndpointBias :
    let goal : Bool → Unit := fun _ => ()
    let prior : Bool → Rat := fun x => if x then 1 else 9
    let weight := boundaryWeight Bool.not prior (fun _ => 1) (fun _ => 1)
    (∀ x : Bool, !(!x) = x) ∧ goal false = goal true ∧
      share (weight (!true)) (weight (!true) + weight (!false)) = 9/10 ∧
      share 1 (1+1) = 1/2 := by
  decide +kernel

end Research
