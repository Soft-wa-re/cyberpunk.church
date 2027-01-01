import Research.Islands

namespace Research

private theorem advanceAdd {S : Type} (step : S → S) (start : S) (a b : Nat) :
    evolve step start (a+b) = evolve step (evolve step start a) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    change step (evolve step start (a+b)) = step (evolve step (evolve step start a) b)
    rw [ih]

/-- An injective update on a finite state space returns every initial
state to itself within the number of available states. -/
theorem finiteReversibleReturn {states : Nat} (step : Fin states → Fin states)
    (reversible : Function.Injective step) (start : Fin states) :
    ∃ period, 0 < period ∧ period ≤ states ∧ evolve step start period = start := by
  obtain ⟨i,j,distinct,same⟩ := repeatedPast (regions := states+1) (by omega)
    (fun t => evolve step start t.val)
  have cancel (a b : Fin states) (k : Nat) :
      evolve step a k = evolve step b k → a = b := by
    induction k with
    | zero => exact id
    | succ k ih => intro same; exact ih (reversible same)
  have finish (a b : Fin (states+1)) (earlier : a.val < b.val)
      (same : evolve step start a.val = evolve step start b.val) :
      ∃ period, 0 < period ∧ period ≤ states ∧ evolve step start period = start := by
    refine ⟨b.val-a.val, by omega, by have := b.isLt; omega, ?_⟩
    have time : b.val = b.val-a.val+a.val := by omega
    rw [time, advanceAdd] at same
    exact (cancel _ _ _ same).symm
  by_cases before : i.val < j.val
  · exact finish i j before same
  · have ne : i.val ≠ j.val := fun h => distinct (Fin.ext h)
    exact finish j i (by omega) same.symm

/-- If a score increases in the next step of a closed reversible finite
system, some later step decreases it before the initial state recurs. -/
theorem risingScoreMustFall {states : Nat} (step : Fin states → Fin states)
    (reversible : Function.Injective step) (start : Fin states) (score : Fin states → Nat)
    (rises : score start < score (step start)) :
    ∃ t, 0 < t ∧ t < states ∧
      score (evolve step start (t+1)) < score (evolve step start t) := by
  obtain ⟨period,positive,limit,returns⟩ := finiteReversibleReturn step reversible start
  apply Classical.byContradiction
  intro noFall
  have increasing (t : Nat) (lower : 0 < t) (upper : t ≤ period) :
      score (step start) ≤ score (evolve step start t) := by
    induction t with
    | zero => omega
    | succ t ih =>
      by_cases first : t = 0
      · subst t
        exact Nat.le_refl _
      · have stepBound : score (evolve step start t) ≤ score (evolve step start (t+1)) :=
          Nat.le_of_not_gt fun fall => noFall ⟨t, by omega, by omega, fall⟩
        exact Nat.le_trans (ih (by omega) (by omega)) stepBound
  have contradiction := increasing period positive (Nat.le_refl _)
  rw [returns] at contradiction
  omega

/-- A finite reversible system repeats its whole readout sequence after
a positive period bounded by the number of states. -/
theorem finitePeriodicReadout {states : Nat} {View : Type}
    (step : Fin states → Fin states) (reversible : Function.Injective step)
    (start : Fin states) (read : Fin states → View) :
    ∃ period, 0 < period ∧ period ≤ states ∧
      ∀ t, read (evolve step start (period+t)) = read (evolve step start t) := by
  obtain ⟨p, positive, bound, returns⟩ := finiteReversibleReturn step reversible start
  exact ⟨p, positive, bound, fun t => by rw [advanceAdd, returns]⟩

end Research
