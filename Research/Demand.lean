import Research.Architecture

namespace Research.Demand

/-- Finite straight-line circuit in reverse time order. A gate can read
only its declared wires. A later write can replace an earlier value. -/
structure Gate (α : Type) where
  out : Nat
  reads : List Nat
  compute : List α → α
  cost : Nat

variable {α : Type}

def write (g : Gate α) (s : Nat → α) (i : Nat) : α :=
  if i = g.out then g.compute (g.reads.map s) else s i

def run (s : Nat → α) : List (Gate α) → Nat → α
  | [] => s
  | g :: gs => write g (run s gs)

def work (gs : List (Gate α)) := (gs.map Gate.cost).sum

/-- Backward slice. Retaining a gate replaces every demand for its
output by its input wires. The second component prices skipped gates. -/
def slice : List (Gate α) → List Nat → List (Gate α) × Nat
  | [], _ => ([], 0)
  | g :: gs, asks =>
    if g.out ∈ asks then
      let prior := slice gs (g.reads ++ asks.filter (· != g.out))
      (g :: prior.1, prior.2)
    else
      let prior := slice gs asks
      (prior.1, g.cost + prior.2)

/-- For demand-schedule. Even duplicate and overlapping requests agree
jointly, for each initial state, including any supplied random tape. -/
theorem sameRecords (gs : List (Gate α)) (asks : List Nat) (s : Nat → α) :
    asks.map (run s (slice gs asks).1) = asks.map (run s gs) := by
  suffices ∀ i ∈ asks, run s (slice gs asks).1 i = run s gs i from
    List.map_congr_left this
  induction gs generalizing asks with
  | nil => intro i _; rfl
  | cons g gs ih =>
    intro i hi
    simp only [slice, run]
    split
    · let inputs := g.reads ++ asks.filter (· != g.out)
      change write g (run s (slice gs inputs).1) i = _
      unfold write
      split
      · exact congrArg g.compute (List.map_congr_left fun j hj =>
          ih inputs j (List.mem_append_left _ hj))
      · rename_i ne
        exact ih inputs i (List.mem_append_right _ (by simp [hi, ne]))
    · rename_i absent
      have ne : i ≠ g.out := fun eq => absent (eq ▸ hi)
      simpa only [write, if_neg ne] using ih asks i hi

/-- For demand-schedule. The price of the omitted gates is exactly
the margin available for discovery, caching and recovery. -/
theorem workPartition (gs : List (Gate α)) (asks : List Nat) :
    work (slice gs asks).1 + (slice gs asks).2 = work gs := by
  induction gs generalizing asks with
  | nil => rfl
  | cons g gs ih =>
    simp only [slice]
    split
    · specialize ih (g.reads ++ asks.filter (· != g.out))
      simp only [work, List.map_cons, List.sum_cons] at *
      omega
    · specialize ih asks
      simp only [work, List.map_cons, List.sum_cons] at *
      omega

/-- For demand-schedule. Strict savings require a positive net margin. -/
theorem cheaper (gs : List (Gate α)) (asks : List Nat) (overhead : Nat) :
    work (slice gs asks).1 + overhead < work gs ↔ overhead < (slice gs asks).2 := by
  have := workPartition gs asks
  omega

/-- Pulse (wire 1), two logs (2 and 3), a delayed instrument (4),
and its comparison with the first log (5). Inputs 0 and 6 are external. -/
def night : List (Gate Nat) :=
  [⟨5, [2,4], List.sum, 3⟩, ⟨4, [3,6], List.sum, 9⟩,
   ⟨3, [1], List.sum, 2⟩, ⟨2, [1], List.sum, 2⟩, ⟨1, [0], List.sum, 4⟩]

/-- For demand-schedule. Two separate log requests duplicate preparation.
The later comparison brings the entire omitted chain back into scope. -/
theorem nightWork :
    work night = 20 ∧ work (slice night [2]).1 + work (slice night [3]).1 = 12 ∧
    work (slice night [2,3]).1 = 8 ∧ work (slice night [2,3,5]).1 = 20 := by
  decide +kernel

/-- Two real amplitudes on the remote wire for a fixed local outcome.
Summing their squares traces over the remote output for this row. -/
def weight (p : Rat × Rat) := p.1 * p.1 + p.2 * p.2

/-- For quantum-demand. Any number of remote splitter operations drop
out of this marginal, including for a non-product amplitude table. -/
theorem skipRemote (p : Rat × Rat) (steps : Nat) :
    weight (evolve splitter p steps) = weight p := by
  induction steps with
  | zero => rfl
  | succ n ih =>
    rw [evolve, ← ih]
    exact (reversibleSplitter _ _).2

/-- A reader may request the other X record after seeing the first.
The optional field distinguishes a stopped trial from either answer. -/
def eagerLaw (ask : Bool → Bool) (phase left : Bool) (right : Option Bool) : Rat :=
  if ask left then
    match right with
    | some r => bellRecordProbability phase true left r
    | none => 0
  else if right.isNone then
    bellRecordProbability phase true left false + bellRecordProbability phase true left true
  else 0

def delayedLaw (ask : Bool → Bool) (phase left : Bool) (right : Option Bool) : Rat :=
  if right = (if ask left then some (xor left phase) else none) then 1/2 else 0

/-- For quantum-demand. Draw one fair local bit. Read the supplied sign
only on requests for the second bit. This checks every feedback rule for
this basis, without assigning results for incompatible measurements. -/
theorem adaptivePair (ask : Bool → Bool) (phase left : Bool) (right : Option Bool) :
    eagerLaw ask phase left right = delayedLaw ask phase left right := by
  unfold eagerLaw delayedLaw
  cases ask left <;> cases phase <;> cases left <;> rcases right with _ | (_ | _) <;>
    decide +kernel

/-- Ask only after a lit first lamp. Of the whole ensemble, mass r
consults the sign and answers correctly. Of the remaining requested
mass, g reports a lit second lamp blind. All rates precede conditioning.
Neither the first lamp nor the decision to recover leaks the sign. -/
def litPair (r g : Rat) (phase : Bool) : Rat :=
  (if phase then 0 else r) + g

/-- For quantum-demand. Only the two requested atoms change, with
opposite errors, so the lit-pair error is also full transcript TV.
A fair blind guess attains the minimum. -/
theorem recoveryThreshold (r ε : Rat) (hi : r ≤ 1/2) :
    (∃ g : Rat, 0 ≤ g ∧ g ≤ 1/2 - r ∧ ∀ phase : Bool,
      let target := eagerLaw id phase true (some true)
      target - ε ≤ litPair r g phase ∧ litPair r g phase ≤ target + ε) ↔
      1/2 - r ≤ 2*ε := by
  have pos : eagerLaw id false true (some true) = 1/2 := by decide +kernel
  have neg : eagerLaw id true true (some true) = 0 := by decide +kernel
  constructor
  · rintro ⟨g, _, _, ok⟩
    have a := (ok false).1
    have b := (ok true).2
    simp [pos, neg, litPair] at a b
    grind
  · intro bound
    let g := (1/2 - r)/2
    have twice : 2*g = 1/2 - r := by
      unfold g
      rw [Rat.mul_comm, Rat.div_mul_cancel (by decide)]
    refine ⟨g, by grind, by grind, ?_⟩
    intro phase
    cases phase <;> simp [pos, neg, litPair] <;> grind

end Research.Demand
