import Research.CumulativeBudget
import Research.Earliness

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

end Research
