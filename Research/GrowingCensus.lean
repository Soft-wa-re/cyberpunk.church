import Research.Multiplicity

namespace Research

/-- A census whose size grows by at least a fixed factor per tick. When
every earlier site survives and each site counts once, the fraction of
sites at least age ticks old is population now / population age ticks
later. This gives a finite-snapshot youngness bound. -/
theorem growingCensusAgeBound (population : Nat → Rat) (g : Rat)
    (gPositive : 0 < g) (positive : ∀ t, 0 < population t)
    (growth : ∀ t, g * population t ≤ population (t+1)) (now age : Nat) :
    share (population now) (population (now+age)) ≤ 1 / g^age := by
  have gp : 0 < g^age := Rat.pow_pos gPositive
  have size (n : Nat) : g^n * population now ≤ population (now+n) := by
    induction n with
    | zero => simp only [Rat.pow_zero, Rat.one_mul, Nat.add_zero]; exact Rat.le_refl
    | succ n ih =>
      have step := growth (now+n)
      have scale := Rat.mul_le_mul_of_nonneg_left ih (Rat.le_of_lt gPositive)
      rw [Rat.pow_succ]
      grind
  rw [share, ← Rat.not_lt, Rat.lt_div_iff (positive _), Rat.div_def, Rat.mul_assoc,
    Rat.mul_comm (g^age)⁻¹ (population (now+age)), ← Rat.mul_assoc, ← Rat.div_def,
    Rat.div_lt_iff gp, Rat.one_mul, Rat.not_lt]
  simpa only [Rat.mul_comm] using size age

/-- When the fast cohort is g times larger, a shared cutoff changes the
slow share to p / (p + g*q), even if every report eventually arrives.
Here p,q are the respective per-trial weights. -/
theorem delayedReportCutoff (p q cohort g : Rat) (cohortPositive : 0 < cohort) :
    share (p*cohort) (p*cohort + q*(g*cohort)) = share p (p+q*g) := by
  simpa only [Rat.add_mul, Rat.mul_assoc] using uniformReplication p (p+q*g) cohort cohortPositive

/-- A slower outcome can be more likely per trial and still lose among
the reports that made a shared cutoff. -/
theorem delayedReportReversal (p q cohort g : Rat)
    (pPositive : 0 < p) (qPositive : 0 < q) (cohortPositive : 0 < cohort)
    (moreLikely : q < p) (delayPenalty : p < q*g) :
    share (p*cohort) (p*cohort + q*(g*cohort)) < share 1 2 ∧
      share 1 2 < share p (p+q) := by
  rw [delayedReportCutoff p q cohort g cohortPositive, show (2 : Rat) = 1+1 by decide +kernel]
  refine ⟨?_, ?_⟩
  · rw [shareComparison _ _ _ _ (by grind) (by decide +kernel)]
    grind
  · rw [shareComparison _ _ _ _ (by decide +kernel) (by grind)]
    grind

end Research
