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

/-- Compare two simulated shares by cross multiplying against base mass only. -/
theorem shareComparison (s b t c : Rat) (hs : 0 < s + b) (ht : 0 < t + c) :
    share s (s + b) < share t (t + c) ↔ s * c < t * b := by
  unfold share
  rw [Rat.lt_div_iff ht, Rat.div_def, Rat.mul_assoc, Rat.mul_comm (s + b)⁻¹,
      ← Rat.mul_assoc, ← Rat.div_def, Rat.div_lt_iff hs]
  grind

/-- Shares agree exactly when their part and complement cross products agree. -/
theorem shareEquality (s b t c : Rat) (hs : 0 < s + b) (ht : 0 < t + c) :
    share s (s + b) = share t (t + c) ↔ s * c = t * b := by
  have up := shareComparison s b t c hs ht
  have down := shareComparison t c s b ht hs
  grind

/-- Two positive classes. Holding weights per copy fixed, the first gains share
exactly when its replication factor is greater. -/
theorem differentialReplication (s b x y : Rat)
    (hs : 0 < s) (hb : 0 < b) (hx : 0 < x) (hy : 0 < y) :
    share s (s + b) < share (s*x) (s*x + b*y) ↔ y < x := by
  have := Rat.mul_pos hs hx
  have := Rat.mul_pos hb hy
  rw [shareComparison _ _ _ _ (by grind) (by grind)]
  rw [← Rat.mul_lt_mul_left (Rat.mul_pos hs hb) (a := y) (b := x)]
  grind

end Research
