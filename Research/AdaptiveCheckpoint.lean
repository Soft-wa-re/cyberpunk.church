import Research.Histories

namespace Research

/-- A protocol can choose its next probe from the record just received.
The index bounds the number of probes along every continuation. -/
inductive ProbePolicy (Action Record : Type) : Nat → Type where
  | stop : ProbePolicy Action Record budget
  | probe (action : Action) (next : Record → ProbePolicy Action Record budget) :
      ProbePolicy Action Record (budget + 1)

/-- The record can include a joint readout from several observers. Each
deterministic probe returns an updated world and the record seen by the policy. -/
def ProbePolicy.transcript {State Action Record : Type}
    (step : State → Action → State × Record) :
    ProbePolicy Action Record budget → State → List Record
  | .stop, _ => []
  | .probe action next, state =>
    let (updated, record) := step state action
    record :: (next record).transcript step updated

/-- One checkpoint decoder must work for every allowed policy at the stated
budget. Decoding asks for exact records and carries no computational cost bound. -/
def AdaptiveCheckpoint {State Action Record Label : Type}
    (step : State → Action → State × Record) (save : State → Label) (budget : Nat) : Prop :=
  ∃ replay : Label → ProbePolicy Action Record budget → List Record,
    ∀ state policy, replay (save state) policy = policy.transcript step state

/-- For the checkpoint-sufficiency node. A deterministic checkpoint is exact
iff each saved label identifies a single joint transcript for every allowed policy. -/
theorem adaptiveCheckpointExact {State Action Record Label : Type}
    (step : State → Action → State × Record) (save : State → Label) (budget : Nat) :
    AdaptiveCheckpoint step save budget ↔
      ∀ x y, save x = save y → ∀ policy : ProbePolicy Action Record budget,
        policy.transcript step x = policy.transcript step y := by
  unfold AdaptiveCheckpoint
  simpa only [funext_iff] using
    (labelFactorization save (fun state (policy : ProbePolicy Action Record budget) => policy.transcript step state)
      (fun _ => [])).symm

private inductive CheckpointProbe where
  | readRecord
  | readHiddenBit

-- A coherence-inspired interface: readout of a durable record and a separate
-- probe that can expose a hidden distinction. The transition is a classical toy.
private def checkpointProbeStep (state : Bool × Bool) :
    CheckpointProbe → (Bool × Bool) × Bool
  | .readRecord => (state, state.1)
  | .readHiddenBit => (state, state.2)

/-- For the checkpoint-sufficiency node. Repeating the durable readout
can use the record alone. Allowing the hidden readout invalidates that
checkpoint in one probe, without any feedback. -/
theorem laterProbeBreaksCheckpoint :
    (∀ budget, AdaptiveCheckpoint
      (fun (state : Bool × Bool) (_ : Unit) => checkpointProbeStep state .readRecord)
      Prod.fst budget) ∧
    ¬ AdaptiveCheckpoint checkpointProbeStep Prod.fst 1 := by
  constructor
  · intro budget
    apply (adaptiveCheckpointExact _ _ _).2
    intro x y same policy
    induction policy with
    | stop => rfl
    | probe action next ih =>
      change x.1 :: (next x.1).transcript _ x = y.1 :: (next y.1).transcript _ y
      rw [← same, ih x.1]
  · intro sufficient
    have same := (adaptiveCheckpointExact _ _ _).1 sufficient
      (true, false) (true, true) rfl (.probe .readHiddenBit (fun _ => .stop))
    exact (by decide : [false] ≠ [true]) same

private def selectedBit (bits : Fin 3 → Bool) : Bool :=
  bits (if bits 0 then 2 else 1)

private def readSelectedBit : ProbePolicy (Fin 3) Bool 2 :=
  .probe 0 fun selector => .probe (if selector then 2 else 1) fun _ => .stop

private def selectorWitness (missing i : Fin 3) : Bool :=
  decide ((i = 0 ∧ missing = 2) ∨ (i = 2 ∧ missing = 0))

private theorem missingBit (reads : List (Fin 3)) (short : reads.length ≤ 2) :
    ∃ bit : Fin 3, bit ∉ reads := by
  have unused : ∀ a b : Fin 3, ∃ bit : Fin 3, bit ≠ a ∧ bit ≠ b := by decide
  match reads with
  | [] => exact ⟨0, by simp⟩
  | [a] =>
    obtain ⟨i, ha, _⟩ := unused a a
    exact ⟨i, by simpa using ha⟩
  | [a, b] =>
    obtain ⟨i, ha, hb⟩ := unused a b
    exact ⟨i, by simp [ha, hb]⟩
  | _ :: _ :: _ :: rest =>
    simp only [List.length_cons] at short
    omega

/-- For the feedback-probe-budget node. Read only individual input bits.
The first input selects which of the other two is wanted. Two adaptive
probes suffice, but no decoder with at most two fixed probes can be exact. -/
theorem adaptiveSelectedBit :
    (∃ policy : ProbePolicy (Fin 3) Bool 2,
      ∀ bits, ((policy.transcript (fun state i => (state, state i)) bits).getLastD false) =
        selectedBit bits) ∧
    (∀ reads : List (Fin 3), reads.length ≤ 2 →
      ¬ ∃ decode : List Bool → Bool, ∀ bits, decode (reads.map bits) = selectedBit bits) := by
  constructor
  · exact ⟨readSelectedBit, fun _ => rfl⟩
  · intro reads short
    rintro ⟨decode, correct⟩
    obtain ⟨bit, missing⟩ := missingBit reads short
    -- For either missing data bit, set the selector to choose that bit.
    -- For a missing selector, set the two data bits to different values.
    let baseline (i : Fin 3) : Bool := selectorWitness bit i
    let flipped (i : Fin 3) : Bool := if i = bit then !baseline i else baseline i
    have same : reads.map baseline = reads.map flipped := by
      apply List.map_congr_left
      intro i present
      have different : i ≠ bit := fun eq => missing (eq ▸ present)
      simp [flipped, different]
    have changes : ∀ bit : Fin 3,
        selectedBit (selectorWitness bit) ≠
        selectedBit (fun i => if i = bit then !selectorWitness bit i
          else selectorWitness bit i) := by decide
    exact changes bit ((correct baseline).symm.trans ((congrArg decode same).trans (correct flipped)))

end Research
