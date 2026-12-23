import Init.Data.Rat.Lemmas

namespace Research

/-- The ratio represents a measure share when 0 ≤ part ≤ total and total > 0. -/
def share (part total : Rat) : Rat := part / total

/-- Graph node `neutral-multiplicity`, uniform scaling clause only.
The algebraic identity holds even without the measure interpretation. -/
theorem uniformReplication (part total factor : Rat) (positive : 0 < factor) :
    share (part * factor) (total * factor) = share part total := by
  unfold share
  rw [Rat.div_def, Rat.inv_mul_rev, ← Rat.mul_assoc, Rat.mul_assoc part factor,
      Rat.mul_inv_cancel factor (Rat.ne_of_gt positive), Rat.mul_one, Rat.div_def]

end Research
