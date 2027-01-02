import Research.Simulation

namespace Research

/-- Simulated component of a two-model average. `w` is the posterior weight
of the model with simulations. `s` and `b` are its two within-model masses.
The other model contributes zero simulated mass. The expression supplies
neither the model likelihoods nor a rule for choosing the sampling unit. -/
def averagedShare (w s b : Rat) := w * share s (s+b)

/-- Kipping (2020), eqs. 13 and 18–21. With equal positive prior masses
and a common positive likelihood, normalization gives equal posteriors. -/
theorem equalPosterior (prior likelihood : Rat) (hp : 0 < prior) (hl : 0 < likelihood) :
    share (prior*likelihood) (prior*likelihood + prior*likelihood) = 1/2 := by
  have scaled := uniformReplication 1 2 _ (Rat.mul_pos hp hl)
  rw [Rat.one_mul, show (2 : Rat)*(prior*likelihood) = prior*likelihood + prior*likelihood by grind] at scaled
  exact scaled

/-- Kipping eq. 22, CES only. N equally weighted simulated realities and
one unsimulated root within the model that permits simulations. The left
side is the complement of the simulation average across the two models. -/
theorem kippingBase (N : Rat) (hn : 0 ≤ N) :
    1 - averagedShare (1/2) N 1 = 1/2 + 1/(2*(N+1)) := by
  have h : 0 < N+1 := by grind
  have a := Rat.div_mul_cancel (a := N) (Rat.ne_of_gt h)
  have b := Rat.div_mul_cancel (a := 1) (Rat.ne_of_gt (Rat.mul_pos (by decide : (0:Rat) < 2) h))
  have c := Rat.div_mul_cancel (a := 1) (by decide : (2:Rat) ≠ 0)
  unfold averagedShare share
  suffices eq : (1 - 1/2 * (N/(N+1))) * (N+1) = (1/2 + 1/(2*(N+1))) * (N+1) by
    simpa only [Rat.mul_div_cancel (Rat.ne_of_gt h)] using congrArg (fun x => x / (N+1)) eq
  grind

/-- The within-model share is strictly below one at every finite N. -/
theorem averageCeiling (w s b : Rat) (hw : 0 < w) (hs : 0 ≤ s) (hb : 0 < b) :
    averagedShare w s b < w := by
  have h : share s (s+b) < 1 := by
    rw [share, Rat.div_lt_iff (by grind), Rat.one_mul]
    grind
  simpa only [Rat.mul_one] using Rat.mul_lt_mul_of_pos_left h hw

/-- Kipping's finite bound and strict growth at fixed equal posterior odds. -/
theorem kippingGrowth (m n : Rat) (hm : 0 ≤ m) (hmn : m < n) :
    averagedShare (1/2) m 1 < averagedShare (1/2) n 1 ∧
    averagedShare (1/2) n 1 < 1/2 := by
  have half : (0 : Rat) < 1/2 := by decide +kernel
  refine ⟨Rat.mul_lt_mul_of_pos_left ?_ half, averageCeiling _ _ _ half (by grind) (by decide)⟩
  rw [shareComparison _ _ _ _ (by grind) (by grind), Rat.mul_one, Rat.mul_one]
  exact hmn

/-- Our bridge from Bostrom's common-population model to Kipping eq. 2.
Mean runs per base civilization may be rational. Interpreting this as a
reality count additionally requires matching units and reference classes. -/
theorem equalWeightBridge (p runs h : Rat) (hh : 0 < h) :
    (1/2) * originalFraction p runs h = averagedShare (1/2) (p*runs) 1 := by
  rw [originalCancellation _ _ _ hh]
  rfl

/-- Our bridge from the patch to model averaging. Holding posterior weight
fixed preserves the direction of the original counting error. -/
theorem averagedCounterexample (w runs x h : Rat) (hw : 0 < w)
    (hn : 0 < runs) (hx : 0 < x) (hh : 0 < h) :
    averagedShare w (runs*x) (3*x+x) < w * originalFraction (1/2) runs h :=
  Rat.mul_lt_mul_of_pos_left (patchCounterexample runs x h hn hx hh) hw

/-- Bibeau-Delisle & Brassard (arXiv v1), eqs. 11–13.
Simulated population through depth d, excluding the base. -/
def descendants (base r : Rat) : Nat → Rat
  | 0 => 0
  | d+1 => r * (base + descendants base r d)

/-- Finite proof of eq. 15. One more level adds positive mass. -/
theorem recursiveBound (base r : Rat) (hb : 0 < base) (hr : 0 < r) (d : Nat) :
    0 ≤ descendants base r d ∧
    share (descendants base r d) (descendants base r d + base) < r := by
  induction d with
  | zero =>
    simp only [descendants, Rat.zero_add]
    rw [share, Rat.div_lt_iff hb]
    exact ⟨by decide, Rat.mul_pos hr hb⟩
  | succ d ih =>
    obtain ⟨nonneg, bound⟩ := ih
    rw [share, Rat.div_lt_iff (by grind)] at bound
    have next := Rat.mul_pos hr (show 0 < base + descendants base r d by grind)
    have growth := Rat.mul_lt_mul_of_pos_left bound hr
    rw [descendants, share, Rat.div_lt_iff (by grind)]
    grind

/-- Our synthesis. Apply an external model weight to a population hierarchy.
This is a population-weighted variant, distinct from Kipping's reality count. -/
theorem recursiveAverage (base r w : Rat) (hb : 0 < base) (hr : 0 < r)
    (hw : 0 < w) (d : Nat) :
    averagedShare w (descendants base r d) base < w*r :=
  Rat.mul_lt_mul_of_pos_left (recursiveBound base r hb hr d).2 hw

/-- Bibeau-Delisle & Brassard, eqs. 9, 11 and 16. Combine the product
fCiv * fDed * RCal into load. The physical overhead inequality is an input. -/
theorem efficiencyBound (load overhead eff : Rat) (hl : 0 < load)
    (cost : load ≤ overhead) (he : 0 < eff) :
    0 < load*eff/(1+overhead) ∧ load*eff/(1+overhead) < eff := by
  have denom : 0 < 1 + overhead := by grind
  rw [Rat.lt_div_iff denom, Rat.div_lt_iff denom, Rat.zero_mul]
  exact ⟨Rat.mul_pos hl he, by
    rw [Rat.mul_comm load]
    exact Rat.mul_lt_mul_of_pos_left (by grind) he⟩

/-- Our combined bound. No estimate of hardware efficiency or prior odds
is built into the proof. Set w = 1 for the single-model result. -/
theorem averagedEfficiency (base load overhead eff w : Rat) (d : Nat)
    (hb : 0 < base) (hl : 0 < load) (cost : load ≤ overhead)
    (he : 0 < eff) (hw : 0 < w) :
    averagedShare w (descendants base (load*eff/(1+overhead)) d) base < w*eff := by
  obtain ⟨positive, bound⟩ := efficiencyBound load overhead eff hl cost he
  have population := recursiveAverage base _ w hb positive hw d
  have efficiency := Rat.mul_lt_mul_of_pos_left bound hw
  grind
/-- Pieri (May 2021), §2, eqs. 2, 4–5. Given the weak model's
count ratio, a common positive normalization preserves it. Other classes
may be in the total. No cost law is derived from resource constraints. -/
theorem weakSimplicity (cheap costly total n : Rat)
    (hc : 0 < costly) (ht : 0 < total) (ratio : cheap = n * costly) :
    share cheap total / share costly total = n := by
  have eq := uniformReplication cheap costly total⁻¹ (Rat.inv_pos.mpr ht)
  have counts : cheap / costly = n := by rw [ratio, Rat.mul_div_cancel (Rat.ne_of_gt hc)]
  unfold share at *
  simpa only [Rat.div_def] using eq.trans counts

end Research
