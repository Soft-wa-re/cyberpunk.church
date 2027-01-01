import Research.CumulativeBudget
import Research.FiniteRecurrence

namespace Research

/-- A census giving each time step one opportunity to match has an exact
decomposition into full cycles and a remaining prefix. Weights record the
indicator or fractional weight of a match at each step. -/
theorem periodicCensusBlocks (weight : Nat → Rat) (period blocks tail : Nat)
    (cycles : ∀ t, weight (period+t) = weight t) :
    cumulativeDemand weight (blocks*period+tail) =
      (blocks : Rat) * cumulativeDemand weight period + cumulativeDemand weight tail := by
  have oneCycle (n : Nat) : cumulativeDemand weight (period+n) =
      cumulativeDemand weight period + cumulativeDemand weight n := by
    induction n with
    | zero => simp only [Nat.add_zero, cumulativeDemand, Rat.add_zero]
    | succ n ih =>
      change cumulativeDemand weight (period+n) + weight (period+n) =
        cumulativeDemand weight period + (cumulativeDemand weight n + weight n)
      rw [ih, cycles, Rat.add_assoc]
  induction blocks with
  | zero =>
    rw [Nat.zero_mul, Nat.zero_add]
    change cumulativeDemand weight tail = 0 * cumulativeDemand weight period + cumulativeDemand weight tail
    rw [Rat.zero_mul, Rat.zero_add]
  | succ k ih =>
    have time : (k+1)*period+tail = period+(k*period+tail) := by
      rw [Nat.add_mul, Nat.one_mul]
      omega
    rw [time, oneCycle, ih, Rat.natCast_add]
    grind

/-- If each step contributes at most one, the discrepancy between the
observed count and the per-cycle mean times elapsed steps is bounded by
the partial cycle length. This gives a finite error bound at every cutoff. -/
theorem periodicCensusError (weight : Nat → Rat) (period blocks tail : Nat)
    (cycles : ∀ t, weight (period+t) = weight t)
    (range : ∀ t, 0 ≤ weight t ∧ weight t ≤ 1)
    (positive : 0 < period) :
    let steps := blocks*period+tail
    let mean := cumulativeDemand weight period / (period : Rat)
    (-(tail : Rat) ≤ cumulativeDemand weight steps - (steps : Rat)*mean ∧
      cumulativeDemand weight steps - (steps : Rat)*mean ≤ (tail : Rat)) := by
  let mean := cumulativeDemand weight period / (period : Rat)
  have periodPositive : (0 : Rat) < period := Rat.natCast_pos.mpr positive
  have total (n : Nat) : 0 ≤ cumulativeDemand weight n ∧ cumulativeDemand weight n ≤ (n : Rat) := by
    induction n with
    | zero => exact ⟨Rat.le_refl, Rat.le_refl⟩
    | succ n ih =>
      have w := range n
      simp only [cumulativeDemand, Rat.natCast_add]
      change 0 ≤ cumulativeDemand weight n + weight n ∧
        cumulativeDemand weight n + weight n ≤ (n : Rat) + 1
      grind
  have meanNonnegative : 0 ≤ mean := by
    unfold mean
    rw [Rat.div_def]
    exact Rat.mul_nonneg (total period).1 (Rat.le_of_lt (Rat.inv_pos.mpr periodPositive))
  have meanCap : mean ≤ 1 := by
    unfold mean
    rw [← Rat.not_lt, Rat.lt_div_iff periodPositive, Rat.one_mul, Rat.not_lt]
    exact (total period).2
  have restoring : (period : Rat) * mean = cumulativeDemand weight period := by
    unfold mean
    rw [Rat.mul_comm, Rat.div_mul_cancel (Rat.ne_of_gt periodPositive)]
  have tailNonnegative : (0 : Rat) ≤ tail := Rat.natCast_nonneg
  have boundedMean := Rat.mul_le_mul_of_nonneg_left meanCap tailNonnegative
  have positiveMean := Rat.mul_nonneg tailNonnegative meanNonnegative
  have boundedTail := total tail
  change -(tail : Rat) ≤ cumulativeDemand weight (blocks*period+tail) -
    ((blocks*period+tail : Nat) : Rat)*mean ∧
      cumulativeDemand weight (blocks*period+tail) -
        ((blocks*period+tail : Nat) : Rat)*mean ≤ (tail : Rat)
  rw [periodicCensusBlocks _ _ _ _ cycles, Rat.natCast_add, Rat.natCast_mul,
    Rat.add_mul, Rat.mul_assoc, restoring]
  grind

/-- Along a closed finite reversible trajectory, a bounded report weight
has one cycle mean with a count error bounded by the last partial cycle,
uniformly over every finite observation cutoff. -/
theorem finiteReadoutCensus {states : Nat}
    (step : Fin states → Fin states) (reversible : Function.Injective step)
    (start : Fin states) (observe : Fin states → Rat)
    (range : ∀ x, 0 ≤ observe x ∧ observe x ≤ 1) :
    let weight := fun t => observe (evolve step start t)
    ∃ period, 0 < period ∧ period ≤ states ∧
      ∀ n, let mean := cumulativeDemand weight period / (period : Rat)
        (-((n % period : Nat) : Rat) ≤ cumulativeDemand weight n - (n : Rat)*mean ∧
          cumulativeDemand weight n - (n : Rat)*mean ≤ ((n % period : Nat) : Rat)) := by
  obtain ⟨period,positive,bound,cycles⟩ := finitePeriodicReadout step reversible start observe
  refine ⟨period,positive,bound,fun n => ?_⟩
  have h := periodicCensusError (fun t => observe (evolve step start t)) period
    (n/period) (n%period) cycles (fun t => range (evolve step start t)) positive
  have time : n / period * period + n % period = n := by
    rw [Nat.mul_comm]
    exact Nat.div_add_mod n period
  simpa only [time] using h

end Research
