import Init.Data.Rat.Lemmas

namespace Research

/-- Independently flipped readouts preserve the distinction between two
opposite parity laws by the product of the instruments' signed biases.
The formulas compare the probability that the two recorded bits agree. -/
theorem independentRecordContrast (left right : Rat) :
    ((1 - left) * (1 - right) + left * right) -
        (left * (1 - right) + (1 - left) * right) =
      (1 - 2 * left) * (1 - 2 * right) := by
  grind

/-- Given marginal error rates, characterize exactly which probabilities
of a single error are possible. The existential is the probability that
both instruments err. The four inequalities require nonnegative weights
for the four joint error outcomes, whose weights then sum to one. -/
theorem recordErrorRange (left right single : Rat) :
    (∃ both : Rat, 0 ≤ both ∧ 0 ≤ left - both ∧ 0 ≤ right - both ∧
      0 ≤ 1 - left - right + both ∧ single = left + right - 2 * both) ↔
      left - right ≤ single ∧ right - left ≤ single ∧
      single ≤ left + right ∧ single ≤ 2 - left - right := by
  constructor
  · rintro ⟨both, nonnegative, leftOnly, rightOnly, neither, parity⟩
    grind
  · rintro ⟨leftGap, rightGap, upper, complement⟩
    let both := (left + right - single) / 2
    have twice : 2 * both = left + right - single := by
      unfold both
      rw [Rat.mul_comm, Rat.div_mul_cancel (by decide)]
    refine ⟨both, ?_, ?_, ?_, ?_, by grind⟩ <;>
      rw [← Rat.not_lt, ← Rat.mul_lt_mul_left (by decide : (0 : Rat) < 2)] <;> grind

/-- If neither instrument errs more than half the time, unknown
dependence can erase the correlation contrast exactly when their
error rates add to at least one half. The error law is held fixed
across the two preparations and is independent of the true cards. -/
theorem recordNoiseCanErase (left right : Rat)
    (leftHalf : left ≤ 1 / 2) (rightHalf : right ≤ 1 / 2) :
    (∃ both : Rat, 0 ≤ both ∧ 0 ≤ left - both ∧ 0 ≤ right - both ∧
      0 ≤ 1 - left - right + both ∧ 1 / 2 = left + right - 2 * both) ↔
      1 / 2 ≤ left + right := by
  rw [recordErrorRange]
  have half : (1 : Rat) / 2 + 1 / 2 = 1 := by decide +kernel
  grind

end Research
