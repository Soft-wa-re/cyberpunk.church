import Research.Architecture
import Init.Data.BitVec.Lemmas

namespace Research

/-- Exact readback of any independently set bit from a single saved
label requires at least as many storage bits as independently set bits.
Every joint bit pattern is allowed, with no additional decoder input. -/
theorem independentRecordBits (records storage : Nat) :
    (∃ save : BitVec records → BitVec storage, ∃ read : BitVec storage → Nat → Bool,
      ∀ word i, i < records → read (save word) i = word.getLsbD i) ↔ records ≤ storage := by
  constructor
  · rintro ⟨save, read, correct⟩
    have injective : Function.Injective save := by
      intro a b same
      apply BitVec.eq_of_getLsbD_eq
      intro i valid
      rw [← correct a i valid, ← correct b i valid, same]
    have writer : Function.Injective (fun t : Fin (2^records) => (save (BitVec.ofFin t)).toFin) := by
      intro a b same
      exact congrArg BitVec.toFin (injective (BitVec.eq_of_toFin_eq same))
    apply Nat.le_of_not_lt
    intro greater
    obtain ⟨a,b,different,same⟩ := repeatedPast
      (Nat.pow_lt_pow_right (by decide : 1 < 2) greater)
      (fun t : Fin (2^records) => (save (BitVec.ofFin t)).toFin)
    exact different (writer same)
  · intro room
    have slots : 2^records ≤ 2^storage := Nat.pow_le_pow_right (by decide) room
    refine ⟨fun word => BitVec.ofFin (word.toFin.castLE slots),
      fun saved i => (BitVec.ofNat records saved.toNat).getLsbD i, ?_⟩
    intro word i _
    have same : BitVec.ofNat records word.toNat = word := by simp
    change (BitVec.ofNat records word.toNat).getLsbD i = word.getLsbD i
    rw [same]

/-- For the independent-record-capacity node. A decoder predicts the
probability of a true record. If each query succeeds more often than
not for every admissible word, thresholding gives exact readback. The
probability law has access only to the saved label and query address. -/
theorem probabilisticRecordBits (records storage : Nat)
    (save : BitVec records → BitVec storage)
    (probTrue : BitVec storage → Nat → Rat)
    (accurate : ∀ word i, i < records →
      if word.getLsbD i then (1/2 : Rat) < probTrue (save word) i
      else probTrue (save word) i < 1/2) :
    records ≤ storage := by
  apply (independentRecordBits records storage).1
  refine ⟨save, fun label i => decide ((1/2 : Rat) < probTrue label i), ?_⟩
  intro word i valid
  have accuracy := accurate word i valid
  cases value : word.getLsbD i with
  | false =>
    simp only [value, Bool.false_eq_true, ↓reduceIte] at accuracy
    apply decide_eq_false
    grind
  | true =>
    simp only [value, ↓reduceIte] at accuracy
    exact decide_eq_true accuracy

/-- If the only admissible pattern copies one shared bit to all records,
a single bit suffices for any number of readout addresses. -/
theorem sharedRecordBit (records : Nat) :
    ∃ save : Bool → BitVec 1, ∃ read : BitVec 1 → Nat → Bool,
      ∀ bit i, i < records → read (save bit) i = bit := by
  refine ⟨fun b => if b then 1 else 0, fun saved _ => saved.getLsbD 0, ?_⟩
  intro b i _
  cases b <;> rfl

end Research
