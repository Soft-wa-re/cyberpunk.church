import Research.Multiplicity

namespace Research

/-- Bostrom (2003), §IV. p = survival fraction, runs = posthuman mean
(including zeros), h = common ancestral population in this calculation. -/
def originalFraction (p runs h : Rat) := share (p*runs*h) (p*runs*h + h)

/-- Algebra of the original formula, without endorsing its common weight. -/
theorem originalCancellation (p runs h : Rat) (hh : 0 < h) :
    originalFraction p runs h = share (p*runs) (p*runs + 1) := by
  unfold originalFraction
  simpa only [Rat.add_mul, Rat.one_mul] using uniformReplication (p*runs) (p*runs+1) h hh

/-- Bostrom & Kulczycki (2011), p. 2 of author PDF. One producer of size X,
one nonproducer of size 3X. Common h in the old estimate cancels for any h > 0. -/
theorem patchCounterexample (runs x h : Rat) (hn : 0 < runs) (hx : 0 < x) (hh : 0 < h) :
    share (runs*x) (runs*x + (3*x + x)) < originalFraction (1/2) runs h := by
  have twice : (1/2 : Rat)*runs*2 = runs := by
    rw [Rat.mul_comm _ runs, Rat.mul_assoc, Rat.div_mul_cancel (by decide), Rat.mul_one]
  rw [originalCancellation _ _ _ hh, ← uniformReplication (1/2*runs) _ 2 (by decide),
      Rat.add_mul, twice, Rat.one_mul, shareComparison]
  · have := Rat.mul_pos hn hx
    grind
  · have := Rat.mul_pos hn hx
    grind
  · grind

/-- Appendix, step 2. The s producers each make at least N full copies,
so the aggregate simulated population S is at least N*s*Hs. -/
theorem patchLowerBound (s n N Hs Hn S : Rat)
    (hs : 0 < s) (hn : 0 ≤ n) (hN : 0 < N) (hp : 0 < Hs) (hq : 0 ≤ Hn)
    (copies : N*s*Hs ≤ S) :
    share (N*s*Hs) (N*s*Hs + (n*Hn + s*Hs)) ≤ share S (S + (n*Hn + s*Hs)) := by
  have := Rat.mul_pos (Rat.mul_pos hN hs) hp
  have := Rat.mul_nonneg hn hq
  have := Rat.mul_pos hs hp
  rw [← Rat.not_lt, shareComparison _ _ _ _ (by grind) (by grind), Rat.not_lt]
  exact Rat.mul_le_mul_of_nonneg_right copies (by grind)

/-- First patch, appendix step 3, in counts. The population disparity
assumption is Hn/Hs ≤ N/1000000 with positive Hs, written without division. -/
theorem patchThreshold (s n N Hs Hn S : Rat)
    (hs : 0 < s) (hn : 0 ≤ n) (hN : 9900 < N) (hp : 0 < Hs) (hq : 0 ≤ Hn)
    (copies : N*s*Hs ≤ S) (gap : 1000000*Hn ≤ N*Hs)
    (low : share S (S + (n*Hn + s*Hs)) < 99/100) : 10000*s < n := by
  have pos : 0 < N := by grind
  have lower := patchLowerBound s n N Hs Hn S hs hn pos hp hq copies
  have few : share (N*s*Hs) (N*s*Hs + (n*Hn + s*Hs)) < 99/100 := by grind
  have := Rat.mul_pos hs hp
  have := Rat.mul_pos (Rat.mul_pos pos hs) hp
  have := Rat.mul_nonneg hn hq
  rw [share, Rat.lt_div_iff (by decide), Rat.div_def, Rat.mul_assoc,
      Rat.mul_comm _ (100 : Rat), ← Rat.mul_assoc, ← Rat.div_def,
      Rat.div_lt_iff (by grind)] at few
  apply Classical.byContradiction
  intro h
  have bound := Rat.mul_le_mul_of_nonneg_right (Rat.not_lt.mp h) hq
  have limit := Rat.mul_le_mul_of_nonneg_left gap (Rat.le_of_lt hs)
  have large := Rat.mul_lt_mul_of_pos_right hN (Rat.mul_pos hs hp)
  grind

/-- First patch, final split. a never reach posthumanity, b reach it but
run fewer than N simulations. The first two alternatives are cross multiplied. -/
theorem patchedDisjunction (s a b N Hs Hn S : Rat)
    (hs : 0 < s) (ha : 0 ≤ a) (hb : 0 ≤ b) (hN : 9900 < N)
    (hp : 0 < Hs) (hq : 0 ≤ Hn) (copies : N*s*Hs ≤ S) (gap : 1000000*Hn ≤ N*Hs) :
    100*(s+b) ≤ a+b+s ∨ 100*s ≤ s+b ∨
      99/100 ≤ share S (S + ((a+b)*Hn + s*Hs)) := by
  have step := patchThreshold s (a+b) N Hs Hn S hs (by grind) hN hp hq copies gap
  by_cases low : share S (S + ((a+b)*Hn + s*Hs)) < 99/100
  · have := step low
    grind
  · exact .inr (.inr (Rat.not_lt.mp low))
/-- A feasible low-share case for step 3, with equal ancestral sizes. -/
theorem patchWitness :
    let s : Rat := 1
    let n : Rat := 1000000
    let N : Rat := 1000000
    let Hs : Rat := 1
    let Hn : Rat := 1
    let S : Rat := 1000000
    0 < s ∧ 0 ≤ n ∧ 9900 < N ∧ 0 < Hs ∧ 0 ≤ Hn ∧ N*s*Hs ≤ S ∧
      1000000*Hn ≤ N*Hs ∧ share S (S + (n*Hn + s*Hs)) < 99/100 := by decide +kernel

end Research
