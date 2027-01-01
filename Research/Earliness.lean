import Research.Multiplicity

namespace Research

/-- A finite census with early originals, early replays, and mature
observers. All three masses already use the same eligibility rule.
Only the early group receives replay mass in this model. -/
theorem earlyReplayThreshold (early replay mature : Rat)
    (positiveTotal : 0 < early + replay + mature) :
    share 1 2 < share (early + replay) (early + replay + mature) ↔
      mature - early < replay := by
  rw [show (2 : Rat) = 1 + 1 by decide +kernel, shareComparison _ _ _ _ (by decide +kernel) positiveTotal]
  grind

/-- A budget cap on eligible replay mass rules out an early majority
if even the maximum permitted replay cannot cover the deficit. -/
theorem earlyReplayBudgetLimit (early replay mature budget yield : Rat)
    (positiveTotal : 0 < early + replay + mature)
    (replayCap : replay ≤ budget * yield)
    (insufficient : budget * yield ≤ mature - early) :
    share (early + replay) (early + replay + mature) ≤ share 1 2 := by
  apply Rat.not_lt.mp
  intro majority
  have exceeds := (earlyReplayThreshold early replay mature positiveTotal).mp majority
  exact (Rat.not_lt.mpr (Rat.le_trans replayCap insufficient)) exceeds

/-- If mature originals outnumber early originals, a replay explanation
that makes early observations typical forces a lower bound on the simulated
share among early observations. -/
theorem earlyReplaySimulatedFloor (early replay mature : Rat)
    (earlyPositive : 0 < early) (matureLarger : early < mature)
    (positiveTotal : 0 < early + replay + mature)
    (majority : share 1 2 < share (early + replay) (early + replay + mature)) :
    share (mature - early) mature < share replay (replay + early) := by
  have exceeds := (earlyReplayThreshold early replay mature positiveTotal).mp majority
  have sumEq : mature = (mature - early) + early := by grind
  have lowerTotal : 0 < (mature - early) + early := by grind
  have upperTotal : 0 < replay + early := by grind
  calc
    share (mature - early) mature = share (mature - early) ((mature - early) + early) :=
      congrArg (share (mature - early)) sumEq
    _ < share replay (replay + early) :=
      (shareComparison _ _ _ _ lowerTotal upperTotal).mpr
        (Rat.mul_lt_mul_of_pos_right exceeds earlyPositive)

end Research
