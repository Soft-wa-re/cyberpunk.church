import Research.Histories

namespace Research

/-- One deterministic step on a full product of local state spaces.
Each component is insensitive to changes in the other input. -/
def isolated {A B : Type} (step : A × B → A × B) : Prop :=
  (∀ a b b', (step (a,b)).1 = (step (a,b')).1) ∧
  (∀ b a a', (step (a,b)).2 = (step (a',b)).2)

/-- Exact criterion for two separate update functions. Defaults witness
nonempty state spaces. They do not constrain the actual initial state. -/
theorem islandFactorization {A B : Type} (a₀ : A) (b₀ : B) (step : A × B → A × B) :
    isolated step ↔ ∃ f : A → A, ∃ g : B → B, ∀ a b, step (a,b) = (f a, g b) := by
  constructor
  · rintro ⟨localA, localB⟩
    obtain ⟨f, hf⟩ := (labelFactorization Prod.fst (fun p => (step p).1) a₀).mp
      (by
        rintro ⟨a, b⟩ ⟨a', b'⟩ same
        change a = a' at same
        subst a'
        exact localA a b b')
    obtain ⟨g, hg⟩ := (labelFactorization Prod.snd (fun p => (step p).2) b₀).mp
      (by
        rintro ⟨a, b⟩ ⟨a', b'⟩ same
        change b = b' at same
        subst b'
        exact localB b a a')
    exact ⟨f, g, fun a b => Prod.ext (hf (a,b)).symm (hg (a,b)).symm⟩
  · rintro ⟨f,g,h⟩
    constructor <;> intros <;> simp only [h]

def evolve {A : Type} (f : A → A) (a : A) : Nat → A
  | 0 => a
  | n+1 => f (evolve f a n)

/-- The same local functions work at every finite horizon, even when
initial states are correlated. This is a functional statement about outputs. -/
theorem islandEvolution {A B : Type} (a₀ : A) (b₀ : B) (step : A × B → A × B)
    (h : isolated step) :
    ∃ f : A → A, ∃ g : B → B, ∀ a b n,
      evolve step (a,b) n = (evolve f a n, evolve g b n) := by
  obtain ⟨f,g,splitStep⟩ := (islandFactorization a₀ b₀ step).mp h
  refine ⟨f,g, fun a b n => ?_⟩
  induction n with
  | zero => rfl
  | succ n ih => simp only [evolve, ih, splitStep]

/-- Swap and identity agree on every equal-input experiment, although a
swap cannot be implemented from separate local inputs on the full domain. -/
theorem diagonalBlindSpot :
    (∀ b : Bool, Prod.swap (b,b) = (b,b)) ∧
    isolated (id : Bool × Bool → Bool × Bool) ∧
    ¬ isolated (Prod.swap : Bool × Bool → Bool × Bool) := by
  refine ⟨fun _ => rfl, ⟨fun _ _ _ => rfl, fun _ _ _ => rfl⟩, fun h => ?_⟩
  exact Bool.false_ne_true (h.1 false false true)

/-- If complete pairs are distinct but past labels collide, no single
deterministic continuation function on those labels can realize the data. -/
theorem insufficientCheckpoint {regions labels : Nat} {α : Type}
    (more : labels < regions) (past : Fin regions → Fin labels) (future : Fin regions → α)
    (unique : ∀ i j, past i = past j → future i = future j → i = j) :
    ¬ ∃ resume : Fin labels → α, ∀ i, resume (past i) = future i := by
  obtain ⟨i,j,_,same,different⟩ := divergentContinuations more past future unique
  intro replay
  exact different ((labelFactorization past future (future i)).mpr replay i j same)

end Research
