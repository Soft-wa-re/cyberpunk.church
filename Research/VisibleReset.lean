import Research.IndependentRecords

namespace Research

/-- A visible law that applies to every hidden state and is induced by
surjective dynamics on a surjective projection must itself be surjective.
A reset rule cannot apply on this entire state space. -/
theorem projectedLawSurjective {State View : Type} (project : State → View)
    (step : State → State) (visible : View → View)
    (allStates : Function.Surjective project) (onto : Function.Surjective step)
    (commutes : ∀ s, project (step s) = visible (project s)) :
    Function.Surjective visible := by
  intro observed
  obtain ⟨state, viewEq⟩ := allStates observed
  obtain ⟨before, stepEq⟩ := onto state
  exact ⟨project before, by rw [← commutes before, stepEq, viewEq]⟩

/-- A reset on a blank-memory preparation sends every visible input to
zero. If the entire update can be undone, the hidden state must carry
enough information to recover every possible input. -/
theorem reversibleResetMemory (input memory : Nat)
    (step undo : BitVec input × BitVec memory → BitVec input × BitVec memory)
    (inverse : Function.LeftInverse undo step)
    (resets : ∀ x : BitVec input, (step (x,0)).1 = 0) :
    input ≤ memory := by
  apply (independentRecordBits input memory).mp
  refine ⟨fun word => (step (word,0)).2,
    fun saved i => (undo (0,saved)).1.getLsbD i, ?_⟩
  intro word i _
  have output : (0, (step (word,0)).2) = step (word,0) :=
    Prod.ext (resets word).symm rfl
  dsimp only
  rw [output, inverse (word,0)]

/-- Swapping an input with a blank register reaches the bound exactly.
The old visible state is still recoverable from the second register. -/
theorem swapResetAttains (width : Nat) :
    (∀ p : BitVec width × BitVec width, Prod.swap (Prod.swap p) = p) ∧
      (∀ x : BitVec width, Prod.swap (x, (0 : BitVec width)) = (0,x)) := by
  exact ⟨fun _ => rfl, fun _ => rfl⟩

end Research
