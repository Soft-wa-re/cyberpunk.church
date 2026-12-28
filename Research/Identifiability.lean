import Research.Architecture

namespace Research

/-- The prefix of the initial state in the endpoint's backward cone
suffices to replay all endpoint readouts through the chosen horizon. -/
theorem localCheckpoint {S : Type} (fallback : S) (step : (Nat → S) → Nat → S)
    (radius horizon : Nat)
    (locality : ∀ x y i, (∀ j, j ≤ i + radius → i ≤ j + radius → x j = y j) →
      step x i = step y i) :
    ∃ replay : (Fin (horizon * radius + 1) → S) → Fin (horizon + 1) → S,
      ∀ x t, replay (fun j => x j.val) t = evolve step x t.val 0 := by
  let checkpoint (x : Nat → S) (j : Fin (horizon * radius + 1)) := x j.val
  let transcript (x : Nat → S) (t : Fin (horizon + 1)) := evolve step x t.val 0
  obtain ⟨replay, correct⟩ := (labelFactorization checkpoint transcript (fun _ => fallback)).mp (by
    intro x y same
    funext t
    apply propagationCone step radius locality
    intro j upper _
    have ht : t.val ≤ horizon := by omega
    have hj : j < horizon * radius + 1 := by
      have bound := Nat.mul_le_mul_right radius ht
      omega
    exact congrFun same ⟨j, hj⟩)
  exact ⟨replay, fun x t => congrFun (correct x) t⟩

/-- For the shift, every sufficient checkpoint distinguishes all different
prefixes. This also gives a sufficient condition for any label scheme. -/
theorem shiftCheckpointExact {S Label : Type} (fallback : S) (horizon : Nat)
    (label : (Nat → S) → Label) :
    (∃ replay : Label → Fin (horizon + 1) → S,
      ∀ x t, replay (label x) t = evolve (fun s j => s (j + 1)) x t.val 0) ↔
    (∀ x y, label x = label y → ∀ j : Fin (horizon + 1), x j.val = y j.val) := by
  simp only [shiftBoundary, Nat.zero_add]
  let window (x : Nat → S) (t : Fin (horizon + 1)) := x t.val
  simpa only [funext_iff, window] using
    (labelFactorization label window (fun _ => fallback)).symm

/-- From the projected initial state, deterministic visible dynamics match
the projection of full dynamics after each available action sequence. The
premise quantifies over the given action set. It gives a condition for equal
projected observations, leaving the causal origin of the full state open. -/
theorem interventionProjection {State View Action : Type}
    (project : State → View) (step : State → Action → State)
    (viewStep : View → Action → View)
    (commutes : ∀ s a, project (step s a) = viewStep (project s) a)
    (initial : State) (actions : List Action) :
    project (actions.foldl step initial) = actions.foldl viewStep (project initial) := by
  induction actions generalizing initial with
  | nil => rfl
  | cons action rest ih =>
    simp only [List.foldl_cons, ih, commutes]

/-- The same remote preparation is allowed in a stationary system and a
nearest-neighbor relay. An endpoint observer sees identical passive
histories, and a pulse distinguishes the two exactly at its travel time. -/
theorem remotePulseComparison (distance : Nat) (remote : 0 < distance) :
    let prepare (pulse : Bool) (i : Nat) := pulse && decide (i = distance)
    let stationary (pulse : Bool) (t : Nat) := evolve id (prepare pulse) t 0
    let relay (pulse : Bool) (t : Nat) := evolve (fun s j => s (j + 1)) (prepare pulse) t 0
    (∀ t, stationary false t = relay false t) ∧
    (∀ pulse t, t < distance → stationary pulse t = relay pulse t) ∧
    stationary true distance = false ∧ relay true distance = true := by
  dsimp only
  have stationary (pulse : Bool) (t : Nat) :
      evolve id (fun i : Nat => pulse && decide (i = distance)) t 0 = false := by
    induction t with
    | zero => simp [evolve, Nat.ne_of_lt remote]
    | succ t ih => exact ih
  refine ⟨fun t => ?_, fun pulse t early => ?_, stationary true distance, ?_⟩
  · rw [stationary false t, shiftBoundary]
    rfl
  · rw [stationary pulse t, shiftBoundary, Nat.zero_add]
    simp [Nat.ne_of_lt early]
  · rw [shiftBoundary, Nat.zero_add]
    simp

/-- Both models use one equally weighted binary seed. One copies the
seed and one flips the second record. Every one-record score has the same
expected value, while equality of the two records distinguishes the laws. -/
theorem jointRecordComparison :
    let aligned (seed : Bool) := (seed, seed)
    let opposed (seed : Bool) := (seed, !seed)
    (∀ score : Bool → Nat,
      score (aligned false).1 + score (aligned true).1 =
        score (opposed false).1 + score (opposed true).1) ∧
    (∀ score : Bool → Nat,
      score (aligned false).2 + score (aligned true).2 =
        score (opposed false).2 + score (opposed true).2) ∧
    (∀ seed, (aligned seed).1 = (aligned seed).2) ∧
    (∀ seed, (opposed seed).1 ≠ (opposed seed).2) := by
  dsimp
  refine ⟨fun _ => rfl, fun _ => Nat.add_comm _ _, fun _ => rfl, ?_⟩
  intro seed
  cases seed <;> decide

/-- Two records are made simultaneously at sites 0 and distance. With unit
propagation speed on an integer line, some receiver between the sites can
collect both by horizon exactly when the two forward cones overlap. -/
theorem jointRecordMeeting (distance horizon : Nat) :
    (∃ site : Nat, site ≤ distance ∧ site ≤ horizon ∧ distance - site ≤ horizon) ↔
      distance ≤ 2 * horizon := by
  constructor
  · rintro ⟨site, between, left, right⟩
    omega
  · intro fits
    exact ⟨distance - horizon, by omega, by omega, by omega⟩

end Research
