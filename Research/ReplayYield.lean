import Research.CumulativeBudget
import Research.Earliness
import Research.SolarCompute

namespace Research

/-- This conversion requires newly counted mass and work to be charged on
the same schedule. A cap on yield per unit of work gives a uniform
ceiling on replay mass at every finite depth. -/
theorem cumulativeReplayYield (work eligible : Nat → Rat) (q yield : Rat)
    (strict : q < 1) (workNonnegative : ∀ k, 0 ≤ work k)
    (contracts : ∀ k, work (k+1) ≤ q * work k)
    (yieldNonnegative : 0 ≤ yield) (yieldCap : ∀ k, eligible k ≤ work k * yield)
    (n : Nat) :
    cumulativeDemand eligible n ≤ (work 0 / (1-q)) * yield := by
  have totals (k : Nat) : cumulativeDemand eligible k ≤ cumulativeDemand work k * yield := by
    induction k with
    | zero => simp only [cumulativeDemand, Rat.zero_mul]; exact Rat.le_refl
    | succ k ih =>
      have cap := yieldCap k
      simp only [cumulativeDemand]
      grind
  exact Rat.le_trans (totals n)
    (Rat.mul_le_mul_of_nonneg_right
      (cumulativeDemandBound work q strict workNonnegative contracts n) yieldNonnegative)

/-- Strictly contracting replay work cannot make early observations a
majority if its largest possible eligible yield misses the original
mature-to-early deficit. The result bounds every finite replay census. -/
theorem contractingReplayCannotDominate (work eligible : Nat → Rat)
    (q yield early mature : Rat) (strict : q < 1)
    (workNonnegative : ∀ k, 0 ≤ work k)
    (contracts : ∀ k, work (k+1) ≤ q * work k)
    (yieldNonnegative : 0 ≤ yield) (yieldCap : ∀ k, eligible k ≤ work k * yield)
    (insufficient : (work 0 / (1-q)) * yield ≤ mature - early)
    (n : Nat) (positiveTotal : 0 < early + cumulativeDemand eligible n + mature) :
    share (early + cumulativeDemand eligible n) (early + cumulativeDemand eligible n + mature)
      ≤ share 1 2 :=
  earlyReplayBudgetLimit early (cumulativeDemand eligible n) mature
    (work 0 / (1-q)) yield positiveTotal
    (cumulativeReplayYield work eligible q yield strict workNonnegative contracts
      yieldNonnegative yieldCap n) insufficient

/-- For the early-replay-census node. A replay programme must fit its
residual budget, beat fresh trials, and close the census deficit at the
same run count. With constant costs and eligible yield, the maximum
affordable batch is a witness exactly when any feasible batch exists. -/
theorem affordableReplayMajority (budget setup tail native eligible early mature : Nat)
    (tailPositive : 0 < tail) (tailFits : tail ≤ native) :
    (∃ runs : Nat, setup + runs * tail ≤ budget ∧
      setup + runs * tail < runs * native ∧ mature < early + runs * eligible) ↔
    (setup ≤ budget ∧
      let runs := (budget - setup) / tail
      setup < runs * (native - tail) ∧ mature < early + runs * eligible) := by
  have cheaper (runs : Nat) : setup + runs * tail < runs * native ↔
      setup < runs * (native - tail) := by
    simpa using checkpointAgainstNative runs setup 0 tail native tailFits
  constructor
  · rintro ⟨runs, fits, wins, majority⟩
    have available : runs * tail ≤ budget - setup := by omega
    have upper := (Nat.le_div_iff_mul_le tailPositive).2 available
    exact ⟨by omega,
      Nat.lt_of_lt_of_le ((cheaper runs).1 wins) (Nat.mul_le_mul_right _ upper),
      Nat.lt_of_lt_of_le majority (Nat.add_le_add_left (Nat.mul_le_mul_right _ upper) _)⟩
  · rintro ⟨setupFits, wins, majority⟩
    let runs := (budget - setup) / tail
    have available : runs * tail ≤ budget - setup :=
      (Nat.le_div_iff_mul_le tailPositive).1 (Nat.le_refl runs)
    exact ⟨runs, by omega, (cheaper runs).2 wins, majority⟩

end Research
