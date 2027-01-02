import Init

namespace Research

/-- Work to run each continuation from scratch, paying for the prefix each time. -/
def independentCost (past : Nat) (costs : List Nat) := costs.length * past + costs.sum

/-- Work to run the prefix once and pay the total overhead of reusing it.
The modeled schedule assumes a reusable state, or that a suitable state can
be restored at the charged cost. This definition only accounts for work. -/
def checkpointCost (past overhead : Nat) (costs : List Nat) := past + costs.sum + overhead

/-- With at least one job, the same accounting prices extra work without
requiring strict savings. Equality allows the expanded schedule to fit. -/
theorem checkpointBudget (past overhead extra : Nat) (costs : List Nat)
    (nonempty : 0 < costs.length) :
    checkpointCost past overhead costs + extra ≤ independentCost past costs ↔
      overhead + extra ≤ (costs.length - 1) * past := by
  have prefixFits : past ≤ costs.length * past := by
    simpa using Nat.mul_le_mul_right past nonempty
  unfold checkpointCost independentCost
  rw [Nat.sub_mul, Nat.one_mul]
  omega

/-- Continuation costs cancel because both schedules run the same jobs.
Zero runs never produce strict savings. -/
theorem checkpointCriterion (past overhead : Nat) (costs : List Nat) :
    checkpointCost past overhead costs < independentCost past costs ↔
      overhead < (costs.length - 1) * past := by
  cases costs with
  | nil => simp [checkpointCost, independentCost]
  | cons cost rest =>
    simpa [Nat.add_comm 1] using
      checkpointBudget past overhead 1 (cost :: rest) (by simp)

/-- Strict savings mean some budget admits only the shared implementation. -/
theorem separatingBudget (past overhead : Nat) (costs : List Nat) :
    (∃ budget, checkpointCost past overhead costs ≤ budget ∧
      budget < independentCost past costs) ↔ overhead < (costs.length - 1) * past := by
  rw [← checkpointCriterion]
  constructor
  · rintro ⟨_, h, k⟩
    exact Nat.lt_of_le_of_lt h k
  · exact fun h => ⟨_, Nat.le_refl _, h⟩

/-- A deterministic output factors through a label exactly when it is
constant on each fiber. The fallback is used only for unrealized labels. -/
theorem labelFactorization {State Label Output : Type} (label : State → Label)
    (output : State → Output) (fallback : Output) :
    (∀ x y, label x = label y → output x = output y) ↔
      ∃ read : Label → Output, ∀ x, read (label x) = output x := by
  classical
  constructor
  · intro constant
    let read (l : Label) : Output :=
      if h : ∃ x, label x = l then output (Classical.choose h) else fallback
    refine ⟨read, fun x => ?_⟩
    have existsState : ∃ y, label y = label x := ⟨x, rfl⟩
    unfold read
    rw [dif_pos existsState]
    exact constant _ x (Classical.choose_spec existsState)
  · rintro ⟨read, h⟩ x y same
    rw [← h x, ← h y, same]

/-- Finite analogue of Garriga & Vilenkin. Region indices are distinct,
even if their coarse pasts agree. No physical realizability premise. -/
theorem repeatedPast {regions labels : Nat} (more : labels < regions)
    (past : Fin regions → Fin labels) : ∃ i j, i ≠ j ∧ past i = past j := by
  induction labels generalizing regions with
  | zero => exact Fin.elim0 (past ⟨0, more⟩)
  | succ k ih =>
    cases regions with
    | zero => omega
    | succ n =>
      let last := Fin.last n
      by_cases hit : ∃ i : Fin n, past i.castSucc = past last
      · obtain ⟨i, hi⟩ := hit
        exact ⟨i.castSucc, last, by intro e; exact Nat.ne_of_lt i.isLt (congrArg Fin.val e), hi⟩
      -- Delete the last region and close the gap left by its label.
      have avoid (i : Fin n) : past i.castSucc ≠ past last := fun h => hit ⟨i,h⟩
      let shrink (i : Fin n) : Fin k :=
        ⟨if past i.castSucc < past last then (past i.castSucc).val
         else (past i.castSucc).val - 1, by have := avoid i; split <;> omega⟩
      obtain ⟨i,j,ne,eq⟩ := ih (regions := n) (by omega) shrink
      refine ⟨i.castSucc, j.castSucc, fun e => ne (Fin.ext (congrArg (@Fin.val (n+1)) e)), ?_⟩
      have := avoid i
      have := avoid j
      have h := congrArg Fin.val eq
      simp only [shrink] at h
      split at h <;> split at h <;> omega

/-- Our extra premise is uniqueness of complete (past, future) pairs.
A past collision alone cannot force distinct continuations. -/
theorem divergentContinuations {regions labels : Nat} {α : Type}
    (more : labels < regions) (past : Fin regions → Fin labels) (future : Fin regions → α)
    (unique : ∀ i j, past i = past j → future i = future j → i = j) :
    ∃ i j, i ≠ j ∧ past i = past j ∧ future i ≠ future j := by
  obtain ⟨i,j,ne,eq⟩ := repeatedPast more past
  exact ⟨i,j,ne,eq,fun same => ne (unique i j eq same)⟩

/-- Even an infinite sequence over finite labels guarantees recurrence
of some label only. This does not single out our own history. -/
theorem somePastRecurs {labels : Nat} (past : Nat → Fin labels) :
    ∃ label, ∀ cutoff, ∃ i, cutoff ≤ i ∧ past i = label := by
  induction labels with
  | zero => exact Fin.elim0 (past 0)
  | succ k ih =>
    by_cases recurs : ∀ cutoff, ∃ i, cutoff ≤ i ∧ past i = Fin.last k
    · exact ⟨_, recurs⟩
    have missing : ∃ cutoff, ¬∃ i, cutoff ≤ i ∧ past i = Fin.last k := by
      exact Classical.byContradiction fun h => recurs fun c =>
        Classical.byContradiction fun no => h ⟨c,no⟩
    obtain ⟨c, missing⟩ := missing
    let tail (i : Nat) : Fin k := ⟨(past (c+i)).val, by
      have ne : past (c+i) ≠ Fin.last k := fun h => missing ⟨_, by omega, h⟩
      have h : (past (c+i)).val ≠ k := fun e => ne (Fin.ext e)
      omega⟩
    obtain ⟨label, often⟩ := ih tail
    refine ⟨label.castSucc, fun cutoff => ?_⟩
    obtain ⟨i,hi,eq⟩ := often cutoff
    exact ⟨c+i, by omega, Fin.ext (congrArg (@Fin.val k) eq)⟩

/-- A specified past can occur just once, even with infinitely many
regions and only two labels. The first region is the designated one. -/
theorem uniqueFirstPast :
    ∃ past : Nat → Fin 2, ∀ i, past i = past 0 ↔ i = 0 := by
  refine ⟨fun i => if i = 0 then 0 else 1, fun i => ?_⟩
  by_cases h : i = 0 <;> simp [h]

end Research
