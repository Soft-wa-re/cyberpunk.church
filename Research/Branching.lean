import Research.Histories
import Research.Evidence

namespace Research

/-- Mass assigned to the common past in integer units. First input counts
prefix executions, second counts delivered continuations. Compare only
positive configurations where every execution serves at least one path. -/
abbrev PastMeasure := Nat → Nat → Nat

def executionMass : PastMeasure := fun e _ => e
def pathMass : PastMeasure := fun _ paths => paths

/-- Sharing all identical prefixes leaves the mass unchanged. -/
def sharingInvariant (m : PastMeasure) : Prop :=
  ∀ e n, 0 < e → e ≤ n → m e n = m 1 n

/-- Appending extra futures to one fixed past leaves its mass unchanged. -/
def futureIndependent (m : PastMeasure) : Prop :=
  ∀ n, 0 < n → m 1 n = m 1 1

/-- Normalize one independent history to one unit and add on independent copies. -/
def countsCopies (m : PastMeasure) : Prop :=
  ∀ n, 0 < n → m n n = n

/-- Fixing the delivered paths makes path counting the unique invariant
rule on this two-count domain when independent copies each count once. -/
theorem pathCharacterization (m : PastMeasure) (shared : sharingInvariant m)
    (copies : countsCopies m) (e n : Nat) (he : 0 < e) (en : e ≤ n) :
    m e n = n := by
  have hn := Nat.lt_of_lt_of_le he en
  rw [shared e n he en, ← shared n n hn (Nat.le_refl _), copies n hn]

/-- Even without unit normalization, merging two prefixes and ignoring
later branching together preclude any strict gain from a second copy. -/
theorem sharingConflict (m : PastMeasure) (shared : sharingInvariant m)
    (localPast : futureIndependent m) : m 2 2 = m 1 1 := by
  rw [shared 2 2 (by decide) (by decide), localPast 2 (by decide)]

/-- The conflict holds for every multiplicity greater than one. -/
theorem pathsDependOnFuture (m : PastMeasure) (shared : sharingInvariant m)
    (copies : countsCopies m) (n : Nat) (many : 1 < n) : m 1 1 < m 1 n := by
  rw [pathCharacterization m shared copies 1 n (by decide) (by omega),
      copies 1 (by decide)]
  exact many

/-- Both candidate measures satisfy the replication premise. They sacrifice
different invariances, so the hypotheses above are separately realizable. -/
theorem competingMeasures :
    countsCopies executionMass ∧ futureIndependent executionMass ∧
    ¬ sharingInvariant executionMass ∧
    countsCopies pathMass ∧ sharingInvariant pathMass ∧ ¬ futureIndependent pathMass := by
  refine ⟨fun _ _ => rfl, fun _ _ => rfl, ?_, fun _ _ => rfl, fun _ _ _ _ => rfl, ?_⟩
  · intro invariant
    exact absurd (invariant 2 2 (by decide) (by decide)) (by decide)
  · intro independent
    exact absurd (independent 2 (by decide)) (by decide)

/-- The same past vs a fixed reference class. A common positive retention
rate cannot erase a difference between execution and path measures. -/
theorem branchingAfterEvidence (paths base rate : Rat)
    (many : 1 < paths) (hb : 0 < base) (hr : 0 < rate) (hu : rate ≤ 1) :
    ∃ single replicated,
      conditionalShare 1 base rate rate = some single ∧
      conditionalShare paths base rate rate = some replicated ∧ single < replicated := by
  rw [neutralEvidence 1 base rate (by decide) (by grind) (by grind) hr hu,
      neutralEvidence paths base rate (by grind) (by grind) (by grind) hr hu]
  exact ⟨_, _, rfl, rfl, (shareComparison 1 base paths base (by grind) (by grind)).mpr
    (Rat.mul_lt_mul_of_pos_right many hb)⟩

/-- A budget can separate implementations without settling the mass
assigned to the very same shared checkpoint by the two rules. -/
theorem cheaperButDisputed (n past future overhead : Nat) (saves : overhead < (n-1)*past) :
    (∃ budget, checkpointCost n past future overhead ≤ budget ∧
      budget < independentCost n past future) ∧
    executionMass 1 n < pathMass 1 n := by
  refine ⟨(separatingBudget n past future overhead).mpr saves, ?_⟩
  change 1 < n
  by_cases h : 1 < n
  · exact h
  · rw [show n - 1 = 0 by omega, Nat.zero_mul] at saves
    omega

/-- A concrete accounting convention. Each execution carries the number
of distinct logical positions it serves. No position occurs in two groups. -/
def representedMass (groups : List Nat) := groups.sum

/-- Merging adjacent executions preserves mass if their disjoint position
counts are retained. Independent duplication adds the entire original mass. -/
theorem mergeOrDuplicate (left right : List Nat) (a b : Nat) :
    representedMass (left ++ a :: b :: right) =
      representedMass (left ++ (a+b) :: right) ∧
    representedMass (left ++ left) = 2 * representedMass left := by
  simp [representedMass, Nat.add_assoc, Nat.two_mul]

/-- An execution with one position per future and an execution with just
one position copied later have identical execution and path counts. -/
theorem positionAmbiguity (m : PastMeasure) :
    ¬ (m 1 2 = representedMass [2] ∧ m 1 2 = representedMass [1]) := by
  simp [representedMass]
  omega

/-- Heterogeneous continuations. The future costs cancel even when they
differ, provided both schedules run exactly the same work after the fork. -/
theorem variedContinuations (past overhead : Nat) (costs : List Nat) :
    past + costs.sum + overhead < (costs.map (fun c => past+c)).sum ↔
      overhead < (costs.length-1)*past := by
  have total : (costs.map (fun c => past+c)).sum = costs.length*past + costs.sum := by
    induction costs with
    | nil => simp
    | cons c rest ih =>
      simp only [List.map_cons, List.sum_cons, ih, List.length_cons, Nat.succ_mul]
      omega
  rw [total, Nat.sub_mul, Nat.one_mul]
  omega

/-- A finite partition of each prefix into disjoint, exhaustive continuations.
The list contains their weights. Old evidence has one likelihood per prefix.
Testing all groups includes singletons. For a measure use nonnegative weights
and likelihoods in [0,1]. The algebra also holds for signed rational inputs. -/
theorem prefixRefinement {H : Type} (mass : H → Rat) (children : H → List Rat) :
    (∀ h, (children h).sum = mass h) ↔
    (∀ (group : List H) (likelihood : H → Rat),
      (group.map fun h => ((children h).map fun w => w * likelihood h).sum).sum =
      (group.map fun h => mass h * likelihood h).sum) := by
  have distribute (ws : List Rat) (r : Rat) :
      (ws.map fun w => w*r).sum = ws.sum*r := by
    induction ws with
    | nil => simp
    | cons w rest ih => simp only [List.map_cons, List.sum_cons, ih, Rat.add_mul]
  constructor
  · intro balanced group likelihood
    apply congrArg List.sum
    apply List.map_congr_left
    intro h _
    exact (distribute _ _).trans (congrArg (· * likelihood h) (balanced h))
  · intro preserve h
    simpa [distribute, Rat.add_zero] using preserve [h] (fun _ => 1)

-- Compare a prefix against the remaining class before and after refinement.
-- The reference may change. Exactly equal relative scaling preserves the share.
/-- With both initial classes positive, unchanged odds require proportional
weight changes. The updated classes may individually fall to zero. -/
theorem prefixShareCriterion (a b : Rat) (xs ys : List Rat)
    (ha : 0 < a) (hb : 0 < b) (total : 0 < xs.sum + ys.sum) :
    share xs.sum (xs.sum + ys.sum) = share a (a+b) ↔
      xs.sum * b = a * ys.sum := by
  have up := shareComparison a b xs.sum ys.sum (by grind) total
  have down := shareComparison xs.sum ys.sum a b total (by grind)
  grind

/-- A fixed positive comparison class makes local conservation necessary
as well as sufficient. A common rescaling is no longer available. -/
theorem fixedReferenceRefinement (a b : Rat) (xs : List Rat)
    (ha : 0 < a) (hb : 0 < b) (hx : 0 ≤ xs.sum) :
    share xs.sum (xs.sum + b) = share a (a+b) ↔ xs.sum = a := by
  have test := prefixShareCriterion a b xs [b] ha hb (by simp; grind)
  simp only [List.sum_cons, List.sum_nil, Rat.add_zero] at test
  rw [test]
  have cancel := Rat.mul_lt_mul_right (a := xs.sum) (b := a) hb
  have reverse := Rat.mul_lt_mul_right (a := a) (b := xs.sum) hb
  grind

end Research
