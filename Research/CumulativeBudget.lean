import Research.ReproductionBudget

namespace Research

/-- Work charged over the first n generations, counting the starting
generation and excluding generation n. Interpreting each demand as work
requires common durations or costs already integrated over a generation. -/
def cumulativeDemand (demand : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n + 1 => cumulativeDemand demand n + demand n

/-- A uniform contraction charges each generation's work to a loss of
remaining capacity. The bound is independent of the chosen depth. -/
theorem cumulativeDemandBound (demand : Nat → Rat) (q : Rat) (strict : q < 1)
    (nonnegative : ∀ n, 0 ≤ demand n)
    (contracts : ∀ n, demand (n+1) ≤ q * demand n) (n : Nat) :
    cumulativeDemand demand n ≤ demand 0 / (1-q) := by
  have telescope (k : Nat) :
      (1-q) * cumulativeDemand demand k + demand k ≤ demand 0 := by
    induction k with
    | zero => simpa only [cumulativeDemand, Rat.mul_zero, Rat.zero_add] using (Rat.le_refl : demand 0 ≤ demand 0)
    | succ k ih =>
      have next := contracts k
      simp only [cumulativeDemand]
      grind
  rw [← Rat.not_lt, Rat.div_lt_iff (by grind : 0 < 1-q), Rat.mul_comm _ (1-q)]
  have := telescope n
  have := nonnegative n
  grind

/-- Two pure-parent contraction tests suffice for a uniform cumulative
bound over all finite depths and all nonnegative starting mixtures. -/
theorem cumulativeReproductionBudget (aa ab ba bb u v q a b : Rat)
    (haa : 0 ≤ aa) (hab : 0 ≤ ab) (hba : 0 ≤ ba) (hbb : 0 ≤ bb)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (ha : 0 ≤ a) (hb : 0 ≤ b) (strict : q < 1)
    (rowA : aa*u + ab*v ≤ q*u) (rowB : ba*u + bb*v ≤ q*v) (n : Nat) :
    let demand (k : Nat) :=
      let p := evolve (offspring aa ab ba bb) (a,b) k
      p.1*u + p.2*v
    cumulativeDemand demand n ≤ (a*u + b*v)/(1-q) := by
  let p (k : Nat) := evolve (offspring aa ab ba bb) (a,b) k
  have nonnegative (k : Nat) : 0 ≤ (p k).1 ∧ 0 ≤ (p k).2 := by
    induction k with
    | zero => exact ⟨ha, hb⟩
    | succ k ih =>
      change 0 ≤ (p k).1*aa + (p k).2*ba ∧ 0 ≤ (p k).1*ab + (p k).2*bb
      exact ⟨Rat.add_nonneg (Rat.mul_nonneg ih.1 haa) (Rat.mul_nonneg ih.2 hba),
        Rat.add_nonneg (Rat.mul_nonneg ih.1 hab) (Rat.mul_nonneg ih.2 hbb)⟩
  let demand (k : Nat) := (p k).1*u + (p k).2*v
  apply cumulativeDemandBound demand q strict _ _ n
  · intro k
    exact Rat.add_nonneg (Rat.mul_nonneg (nonnegative k).1 hu)
      (Rat.mul_nonneg (nonnegative k).2 hv)
  · intro k
    have first := Rat.mul_le_mul_of_nonneg_left rowA (nonnegative k).1
    have second := Rat.mul_le_mul_of_nonneg_left rowB (nonnegative k).2
    change ((p k).1*aa + (p k).2*ba)*u + ((p k).1*ab + (p k).2*bb)*v ≤
      q * ((p k).1*u + (p k).2*v)
    grind

/-- Strict slack in both directions admits a positive capacity weighting
and a common contraction factor. The weights can be chosen rationally
even when the maximum eigenvalue is irrational. -/
theorem mutualReproductionContraction (aa ab ba bb : Rat)
    (hab : 0 < ab) (hba : 0 < ba) (aaSmall : aa < 1) (bbSmall : bb < 1)
    (strict : ab*ba < (1-aa)*(1-bb)) :
    ∃ u v q : Rat, 0 < u ∧ 0 < v ∧ q < 1 ∧
      aa*u + ab*v ≤ q*u ∧ ba*u + bb*v ≤ q*v := by
  let u := 2 * ab * (1-bb)
  let v := (1-aa)*(1-bb) + ab*ba
  have aSlack : 0 < 1-aa := by grind
  have bSlack : 0 < 1-bb := by grind
  have hu : 0 < u := Rat.mul_pos (Rat.mul_pos (by decide) hab) bSlack
  have hv : 0 < v := by
    have := Rat.mul_pos aSlack bSlack
    have := Rat.mul_pos hab hba
    unfold v
    grind
  have fromA := Rat.mul_lt_mul_of_pos_left strict hab
  have fromB := Rat.mul_lt_mul_of_pos_right strict bSlack
  have rowA : aa*u + ab*v < u := by unfold u v; grind
  have rowB : ba*u + bb*v < v := by unfold u v; grind
  let rateA := (aa*u + ab*v)/u
  let rateB := (ba*u + bb*v)/v
  have belowA : rateA < 1 := by
    unfold rateA
    rwa [Rat.div_lt_iff hu, Rat.one_mul]
  have belowB : rateB < 1 := by
    unfold rateB
    rwa [Rat.div_lt_iff hv, Rat.one_mul]
  let q := if rateA ≤ rateB then rateB else rateA
  have bounds : rateA ≤ q ∧ rateB ≤ q ∧ q < 1 := by
    unfold q
    split <;> grind
  have scaledA := Rat.mul_le_mul_of_nonneg_right bounds.1 (Rat.le_of_lt hu)
  have scaledB := Rat.mul_le_mul_of_nonneg_right bounds.2.1 (Rat.le_of_lt hv)
  unfold rateA at scaledA
  unfold rateB at scaledB
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hu)] at scaledA
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hv)] at scaledB
  exact ⟨u, v, q, hu, hv, bounds.2.2, scaledA, scaledB⟩

/-- One active unit can be maintained at every generation and still
cost a fresh unit of work at every step. -/
theorem constantDemandAccumulation (n : Nat) : cumulativeDemand (fun _ => 1) n = (n : Rat) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [cumulativeDemand, ih, Rat.natCast_add]; rfl

end Research
