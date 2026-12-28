import Research.Branching
import Research.Selection

namespace Research

/-- Real two-mode reflection. A rational orthogonal example permits exact
recombination without a development of complex Hilbert spaces. -/
def splitter (p : Rat × Rat) : Rat × Rat :=
  ((3/5)*p.1 + (4/5)*p.2, (4/5)*p.1 - (3/5)*p.2)

theorem reversibleSplitter (x y : Rat) :
    splitter (splitter (x,y)) = (x,y) ∧
    (splitter (x,y)).1 * (splitter (x,y)).1 +
      (splitter (x,y)).2 * (splitter (x,y)).2 = x*x + y*y := by
  simp only [splitter, Prod.mk.injEq]
  grind

/-- Equal path intensities after a relative sign flip. A second mixing
step distinguishes them, so keeping just the intensity tree loses data. -/
theorem phaseWitness :
    let p := splitter (1,0)
    let q := (p.1, -p.2)
    (p.1*p.1, p.2*p.2) = (q.1*q.1, q.2*q.2) ∧
    (splitter p).2 = 0 ∧ (splitter q).2 = 24/25 := by decide +kernel

/-- Outcome weights for the two Bell states (|00⟩ ± |11⟩) / √2,
with both observers using the same basis. In X, sum the two real
amplitude numerators before squaring; their common denominator is √8. -/
def bellRecordProbability (negative xBasis left right : Bool) : Rat :=
  if xBasis then
    let sign : Rat := if negative then -1 else 1
    let paritySign : Rat := if left = right then 1 else -1
    (1 + sign * paritySign)^2 / 8
  else
    if left = right then 1/2 else 0

/-- For the joint-record-access node. Z records agree in law, and each
X marginal is uniform. The joint X parity identifies the relative sign. -/
theorem bellRecordLaws :
    (∀ l r : Bool, bellRecordProbability false false l r = bellRecordProbability true false l r) ∧
    (∀ phase outcome : Bool,
      bellRecordProbability phase true outcome false + bellRecordProbability phase true outcome true = 1/2 ∧
      bellRecordProbability phase true false outcome + bellRecordProbability phase true true outcome = 1/2) ∧
    (∀ phase : Bool, bellRecordProbability phase true false false +
      bellRecordProbability phase true true true = if phase then 0 else 1) := by
  decide +kernel

/-- For the joint-record-access node. If both phases share a checkpoint
label, the decoder has one prediction for the equal-X-record event. The
least uniform error is 1/2, attained by giving that event probability 1/2. -/
theorem phaseBlindParityError (error : Rat) :
    (∃ prediction : Rat, 0 ≤ prediction ∧ prediction ≤ 1 ∧
      (∀ phase : Bool,
        let target := bellRecordProbability phase true false false +
          bellRecordProbability phase true true true
        target - error ≤ prediction ∧ prediction ≤ target + error)) ↔ (1/2 : Rat) ≤ error := by
  constructor
  · rintro ⟨prediction, _, _, correct⟩
    have pos := (correct false).1
    have neg := (correct true).2
    simp [bellRecordLaws.2.2] at pos neg
    grind
  · intro enough
    refine ⟨1/2, by decide +kernel, by decide +kernel, fun phase => ?_⟩
    cases phase <;> simp [bellRecordLaws.2.2] <;> grind

/-- For the bell-coordination node. A fixed shared seed gives separate
binary response tables. At least one of the four CHSH inputs must fail. -/
theorem chshLocalBound (a0 a1 b0 b1 : Bool) :
    [a0 == b0, a0 == b1, a1 == b0, a1 != b1].count true ≤ 3 := by
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> decide

/-- For the bell-coordination node. If the host selects a joint-access
mode independently of the settings, its trial fraction must cover the
gap above a local 3/4 win rate, even granting perfect joint play. -/
theorem chshCoordinationBound (jointFraction localRate jointRate : Rat)
    (nonnegative : 0 ≤ jointFraction) (atMostOne : jointFraction ≤ 1)
    (localCap : localRate ≤ 3/4) (jointCap : jointRate ≤ 1) :
    4 * ((1 - jointFraction) * localRate + jointFraction * jointRate) - 3 ≤ jointFraction := by
  have hLocal := Rat.mul_le_mul_of_nonneg_left localCap
    (show 0 ≤ 1 - jointFraction by grind)
  have hJoint := Rat.mul_le_mul_of_nonneg_left jointCap nonnegative
  have upper := Rat.le_trans (Rat.add_le_add_right.mpr hLocal) (Rat.add_le_add_left.mpr hJoint)
  have scaled := Rat.mul_le_mul_of_nonneg_left upper (by decide +kernel : (0 : Rat) ≤ 4)
  have ceiling : 4 * ((1 - jointFraction) * (3/4) + jointFraction * 1) = 3 + jointFraction := by
    have quarter : (4 : Rat) * (3/4) = 3 := by decide +kernel
    grind
  rw [ceiling] at scaled
  grind

/-- Two real path contributions to one output. With unit conditional
environment vectors in product form, their inner product is the product
of the individual fragment overlaps. This factorization is assumed. -/
theorem productRecordCriterion (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0)
    (overlaps : List Rat) :
    a*a + b*b + 2*a*b*(overlaps.foldr (· * ·) 1) = a*a + b*b ↔
      (0 : Rat) ∈ overlaps := by
  have zero : overlaps.foldr (· * ·) (1 : Rat) = 0 ↔ (0 : Rat) ∈ overlaps := by
    induction overlaps with
    | nil => simp
    | cons x xs ih =>
      simp only [List.foldr_cons, Rat.mul_eq_zero, ih, List.mem_cons]
      grind
  have nz : (2:Rat)*a*b ≠ 0 := by simp [Rat.mul_eq_zero,ha,hb]
  rw [← zero, ← Rat.mul_eq_zero (a := 2*a*b) |>.trans (or_iff_right nz)]
  grind

/-- Squared error from discarding the real cross term for product
records. q bounds each squared overlap. Decay requires q < 1. -/
theorem residualInterference (a b q : Rat) (overlaps : List Rat)
    (bound : ∀ x ∈ overlaps, x*x ≤ q) :
    let term := 2*a*b*(overlaps.foldr (· * ·) 1)
    term*term ≤ (2*a*b)*(2*a*b)*q^overlaps.length := by
  have sq (x : Rat) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Rat.mul_nonneg h h
    have neg : 0 ≤ -x := by grind
    have pos := Rat.mul_nonneg neg neg
    grind
  have estimate : (overlaps.foldr (· * ·) (1:Rat)) * (overlaps.foldr (· * ·) 1)
      ≤ q^overlaps.length := by
    induction overlaps with
    | nil => simp [Rat.pow_zero, Rat.le_refl]
    | cons x xs ih =>
      have head := bound x (by simp)
      have tail := ih (fun y hy => bound y (by simp [hy]))
      let t := xs.foldr (· * ·) (1:Rat)
      have first := Rat.mul_le_mul_of_nonneg_left head (sq t)
      have second := Rat.mul_le_mul_of_nonneg_right tail (Rat.le_trans (sq x) head)
      simp only [List.length_cons, List.foldr_cons, Rat.pow_succ]
      rw [show x*t*(x*t) = t*t*(x*x) by grind]
      exact Rat.le_trans first second
  have scaled := Rat.mul_le_mul_of_nonneg_left estimate (sq (2*a*b))
  dsimp only
  have regroup (x y : Rat) : x*y*(x*y) = x*x*(y*y) := by grind
  rw [regroup (2*a*b)]
  exact scaled

/-- A finite-speed update on a half-line. Agreement on the backwards
cone suffices, even when intermediate cells exchange information. -/
theorem propagationCone {S : Type} (step : (Nat → S) → Nat → S) (r : Nat)
    (locality : ∀ x y i, (∀ j, j ≤ i+r → i ≤ j+r → x j = y j) → step x i = step y i)
    (x y : Nat → S) (n i : Nat)
    (agree : ∀ j, j ≤ i+n*r → i ≤ j+n*r → x j = y j) :
    evolve step x n i = evolve step y n i := by
  induction n generalizing i with
  | zero => exact agree i (by simp) (by simp)
  | succ n ih =>
    simp only [Nat.succ_mul] at agree
    apply locality
    intro j hj hj'
    exact ih j fun k hk hk' => agree k (by omega) (by omega)

/-- Locality need not imply isolation. A uniform nearest-neighbor shift
transmits a distant input exactly at the cone boundary. -/
theorem shiftBoundary {S : Type} (x : Nat → S) (n i : Nat) :
    evolve (fun s j => s (j+1)) x n i = x (i+n) := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    simp only [evolve, ih]
    congr 1
    omega

/-- A single surviving exact decoder forbids a global merge, even if
the subsystem of interest has returned to the same visible state. -/
theorem survivingRecord {H S E : Type} (run : H → S × E) (read : E → H)
    (correct : ∀ h, read (run h).2 = h) (a b : H) (different : a ≠ b) :
    run a ≠ run b := by
  have decode : Function.LeftInverse (fun p => read p.2) run := correct
  exact fun merged => different (decode.injective merged)

/-- Each fragment that can independently recover all labels has to
accommodate them, irrespective of how many other fragments exist. -/
theorem fragmentCapacity {histories symbols : Nat}
    (write : Fin histories → Fin symbols) (read : Fin symbols → Fin histories)
    (correct : ∀ h, read (write h) = h) : histories ≤ symbols := by
  apply Nat.le_of_not_lt
  intro excess
  obtain ⟨i,j,ne,eq⟩ := repeatedPast excess write
  exact ne (Function.LeftInverse.injective correct eq)

/-- A checkpoint schedule must fit both an external archive alphabet and
the original independent-run budget, including k additional child jobs.
The archive encodes labels, not full histories. I/O is charged to overhead. -/
theorem archivedExpansion (symbols past overhead child k : Nat) (costs : List Nat)
    (nonempty : 0 < costs.length) :
    ((∃ write : Fin costs.length → Fin symbols, ∃ read : Fin symbols → Fin costs.length,
        ∀ h, read (write h) = h) ∧
      checkpointCost past overhead costs + k * child ≤ independentCost past costs) ↔
      costs.length ≤ symbols ∧ overhead + k * child ≤ (costs.length - 1) * past := by
  rw [checkpointBudget past overhead (k * child) costs nonempty]
  constructor
  · rintro ⟨⟨write, read, correct⟩, budget⟩
    exact ⟨fragmentCapacity write read correct, budget⟩
  · rintro ⟨room, budget⟩
    refine ⟨⟨fun i => i.castLE room,
      fun j => if h : j.val < costs.length then ⟨j.val, h⟩ else ⟨0, nonempty⟩, ?_⟩, budget⟩
    intro i
    simp [i.isLt]

/-- Independent islands cannot supply distinct local experiments from
too few local seeds, however diverse the remote environments become.
The collision is the same pair for all finite horizons. -/
theorem spatialDiversityLimit {regions seeds : Nat} {E : Type}
    (more : seeds < regions) (seed : Fin regions → Fin seeds) (env : Fin regions → E)
    (step : Fin seeds × E → Fin seeds × E) (sep : isolated step) :
    ∃ i j, i ≠ j ∧ ∀ n,
      (evolve step (seed i, env i) n).1 = (evolve step (seed j, env j) n).1 := by
  obtain ⟨i,j,ne,same⟩ := repeatedPast more seed
  obtain ⟨f,g,h⟩ := islandEvolution (seed i) (env i) step sep
  exact ⟨i,j,ne,fun n => by rw [h,h,same]⟩

/-- A single product of two real vectors gives a rank-one coefficient
table. Changing just a sign can violate its minor identity while preserving
the entire basis support and the magnitude of every entry. -/
theorem signObstruction :
    (∃ x y u v : Rat, x*u = 1 ∧ x*v = 1 ∧ y*u = 1 ∧ y*v = 1) ∧
    ¬ (∃ x y u v : Rat, x*u = 1 ∧ x*v = 1 ∧ y*u = 1 ∧ y*v = -1) := by
  refine ⟨⟨1,1,1,1,by decide +kernel⟩, ?_⟩
  rintro ⟨x,y,u,v,a,b,c,d⟩
  have minor : x*u*(y*v) = x*v*(y*u) := by grind
  rw [a,b,c,d] at minor
  exact absurd minor (by decide +kernel)

/-- A radius-r dynamics cannot have already delivered an independently
decodable bit outside its cone when only the source site differed. -/
theorem recordFront {S : Type} (step : (Nat → S) → Nat → S) (r : Nat)
    (locality : ∀ x y i, (∀ j, j ≤ i+r → i ≤ j+r → x j = y j) → step x i = step y i)
    (prepare : Bool → Nat → S) (src i n : Nat)
    (only : ∀ j, j ≠ src → prepare false j = prepare true j)
    (decode : S → Bool) (correct : ∀ b, decode (evolve step (prepare b) n i) = b) :
    src ≤ i+n*r ∧ i ≤ src+n*r := by
  apply Classical.byContradiction
  intro outside
  have same := propagationCone step r locality (prepare false) (prepare true) n i
    (fun j l h => only j (by intro eq; subst j; exact outside ⟨l,h⟩))
  exact Bool.false_ne_true ((correct false).symm.trans ((congrArg decode same).trans (correct true)))

/-- Count distinct one-site readers of a bit prepared at the endpoint
of a half-line. Each site may use its own decoder. No assumption of
independence between readers or of equally likely bit values is needed. -/
theorem redundancyFront {S : Type} (step : (Nat → S) → Nat → S) (r : Nat)
    (locality : ∀ x y i, (∀ j, j ≤ i+r → i ≤ j+r → x j = y j) → step x i = step y i)
    (prepare : Bool → Nat → S) (n count : Nat)
    (only : ∀ j, j ≠ 0 → prepare false j = prepare true j)
    (site : Fin count → Nat) (distinct : ∀ i j, site i = site j → i = j)
    (read : Fin count → S → Bool)
    (correct : ∀ i b, read i (evolve step (prepare b) n (site i)) = b) :
    count ≤ n*r + 1 := by
  have bound (i : Fin count) : site i < n*r+1 := by
    have reach := (recordFront step r locality prepare 0 (site i) n only (read i) (correct i)).2
    omega
  apply Nat.le_of_not_lt
  intro tooMany
  obtain ⟨i,j,ne,eq⟩ := repeatedPast tooMany (fun i => ⟨site i,bound i⟩)
  exact ne (distinct i j (congrArg Fin.val eq))

/-- Two architectures with costs u,v per active unit and no external
subsidy. A per-parent budget test is necessary and sufficient for every
nonnegative starting mixture to stay within its initial budget at all
finite generations. This bounds concurrent demand, not cumulative work. -/
theorem generationBudget (aa ab ba bb u v : Rat)
    (haa : 0 ≤ aa) (hab : 0 ≤ ab) (hba : 0 ≤ ba) (hbb : 0 ≤ bb) :
    (aa*u + ab*v ≤ u ∧ ba*u + bb*v ≤ v) ↔
    ∀ a b : Rat, 0 ≤ a → 0 ≤ b → ∀ n : Nat,
      let p := evolve (offspring aa ab ba bb) (a,b) n
      p.1*u + p.2*v ≤ a*u + b*v := by
  constructor
  · rintro ⟨rowA,rowB⟩ a b ha hb n
    have bound (n : Nat) :
        let p := evolve (offspring aa ab ba bb) (a,b) n
        0 ≤ p.1 ∧ 0 ≤ p.2 ∧ p.1*u + p.2*v ≤ a*u + b*v := by
      induction n with
      | zero => exact ⟨ha, hb, Rat.le_refl⟩
      | succ n ih =>
        obtain ⟨nonnegA, nonnegB, previous⟩ := ih
        let p := evolve (offspring aa ab ba bb) (a,b) n
        change 0 ≤ p.1 at nonnegA
        change 0 ≤ p.2 at nonnegB
        have ra := Rat.mul_le_mul_of_nonneg_left rowA nonnegA
        have rb := Rat.mul_le_mul_of_nonneg_left rowB nonnegB
        change 0 ≤ p.1*aa + p.2*ba ∧ 0 ≤ p.1*ab + p.2*bb ∧
          (p.1*aa + p.2*ba)*u + (p.1*ab + p.2*bb)*v ≤ a*u + b*v
        refine ⟨Rat.add_nonneg (Rat.mul_nonneg nonnegA haa) (Rat.mul_nonneg nonnegB hba),
          Rat.add_nonneg (Rat.mul_nonneg nonnegA hab) (Rat.mul_nonneg nonnegB hbb), ?_⟩
        change p.1*u + p.2*v ≤ a*u + b*v at previous
        grind
    exact (bound n).2.2
  · intro all
    constructor
    · simpa [evolve, offspring, Rat.zero_mul, Rat.one_mul, Rat.add_zero] using all 1 0 (by decide) (by decide) 1
    · simpa [evolve, offspring, Rat.zero_mul, Rat.one_mul, Rat.zero_add] using all 0 1 (by decide) (by decide) 1

end Research
