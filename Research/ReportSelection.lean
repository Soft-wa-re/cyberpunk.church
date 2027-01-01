import Research.Multiplicity

namespace Research

/-- For a finite enumeration of report categories with nonnegative masses,
the most mass that two deletion-only rules can retain in common is the
sum of the smaller masses in each category. With normalized inputs this
bounds the fraction both models can retain while producing the same law
at the same retention rate. -/
theorem commonReportMass {Report : Type} (reports : List Report)
    (left right : Report → Rat) (threshold : Rat)
    (leftNonnegative : ∀ x, 0 ≤ left x) (rightNonnegative : ∀ x, 0 ≤ right x) :
    (∃ kept : Report → Rat, (∀ x, 0 ≤ kept x ∧ kept x ≤ left x ∧ kept x ≤ right x) ∧
      threshold ≤ (reports.map kept).sum) ↔
      threshold ≤ (reports.map (fun x => if left x ≤ right x then left x else right x)).sum := by
  constructor
  · rintro ⟨kept, bounds, enough⟩
    have totalBound (xs : List Report) :
        (xs.map kept).sum ≤ (xs.map (fun x => if left x ≤ right x then left x else right x)).sum := by
      induction xs with
      | nil => exact Rat.le_refl
      | cons x xs ih =>
        simp only [List.map_cons, List.sum_cons]
        obtain ⟨_, hl, hr⟩ := bounds x
        by_cases order : left x ≤ right x <;> simp only [order, if_true, if_false] <;> grind
    exact Rat.le_trans enough (totalBound reports)
  · intro enough
    exact ⟨fun x => if left x ≤ right x then left x else right x,
      fun x => by
        have := leftNonnegative x
        have := rightNonnegative x
        by_cases order : left x ≤ right x <;> simp only [order, if_true, if_false] <;> grind, enough⟩

/-- A single positive report-selection rule applied to both models cannot
turn nonproportional weights into proportional weights on its support.
The scale is the ratio of their positive retained totals. -/
theorem commonReportSelection {Report : Type} (left right keep : Report → Rat)
    (leftTotal rightTotal : Rat) (leftPositive : 0 < leftTotal)
    (rightPositive : 0 < rightTotal) :
    (∀ x, 0 < keep x →
      share (left x * keep x) leftTotal = share (right x * keep x) rightTotal) ↔
    (∀ x, 0 < keep x → left x * rightTotal = right x * leftTotal) := by
  have pointwise (x : Report) (positive : 0 < keep x) :
      share (left x * keep x) leftTotal = share (right x * keep x) rightTotal ↔
        left x * rightTotal = right x * leftTotal := by
    have ht : 0 < left x * keep x + (leftTotal - left x * keep x) := by grind
    have hu : 0 < right x * keep x + (rightTotal - right x * keep x) := by grind
    have comparison := shareEquality (left x * keep x) (leftTotal - left x * keep x)
      (right x * keep x) (rightTotal - right x * keep x) ht hu
    have leftEq : left x * keep x + (leftTotal - left x * keep x) = leftTotal := by grind
    have rightEq : right x * keep x + (rightTotal - right x * keep x) = rightTotal := by grind
    rw [leftEq, rightEq] at comparison
    have cancelUp := Rat.mul_lt_mul_right (a := left x * rightTotal)
      (b := right x * leftTotal) positive
    have cancelDown := Rat.mul_lt_mul_right (a := right x * leftTotal)
      (b := left x * rightTotal) positive
    grind
  exact ⟨fun equal x positive => (pointwise x positive).mp (equal x positive),
    fun proportional x positive => (pointwise x positive).mpr (proportional x positive)⟩

end Research
