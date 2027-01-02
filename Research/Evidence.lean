import Research.Averaging

namespace Research

/-- S and B are pre-evidence masses. x and y are the respective fractions
retained by the SAME observation. A zero denominator is not a zero posterior. -/
def conditionalShare (S B x y : Rat) : Option Rat :=
  if 0 ≤ S ∧ 0 ≤ B ∧ 0 ≤ x ∧ x ≤ 1 ∧ 0 ≤ y ∧ y ≤ 1 ∧ 0 < S*x+B*y then
    some (share (S*x) (S*x+B*y))
  else none

/-- Conditioning on equal positive rates leaves even unequal masses unchanged. -/
theorem neutralEvidence (S B r : Rat) (hs : 0 ≤ S) (hb : 0 ≤ B)
    (ht : 0 < S+B) (hr : 0 < r) (hu : r ≤ 1) :
    conditionalShare S B r r = some (share S (S+B)) := by
  have pos := Rat.mul_pos ht hr
  unfold conditionalShare
  rw [← Rat.add_mul, if_pos (by grind), uniformReplication _ _ _ hr]

/-- Exact direction of an update, including observations excluding one
class entirely. Two initially positive classes and a defined posterior. -/
theorem evidenceDirection (S B x y q : Rat) (hs : 0 < S) (hb : 0 < B)
    (observed : conditionalShare S B x y = some q) :
    (share S (S+B) < q ↔ y < x) ∧ (q < share S (S+B) ↔ x < y) ∧
      (q = share S (S+B) ↔ x = y) := by
  unfold conditionalShare at observed
  split at observed
  · obtain ⟨_,_,_,_,_,_,pos⟩ := ‹0 ≤ S ∧ _›
    cases observed
    have total : 0 < S+B := by grind
    have up := shareComparison S B (S*x) (B*y) total pos
    have down := shareComparison (S*x) (B*y) S B pos total
    have forward := Rat.mul_lt_mul_left (a := y) (b := x) (Rat.mul_pos hs hb)
    have reverse := Rat.mul_lt_mul_left (a := x) (b := y) (Rat.mul_pos hs hb)
    have equal := shareEquality (S*x) (B*y) S B pos total
    grind
  · contradiction

/-- The majority after filtering depends on retained mass. If S > B
initially, a strict majority for B is a reversal. -/
theorem evidenceMajority (S B x y q : Rat)
    (observed : conditionalShare S B x y = some q) :
    (q < 1/2 ↔ S*x < B*y) ∧ (1/2 < q ↔ B*y < S*x) ∧
      (q = 1/2 ↔ S*x = B*y) := by
  unfold conditionalShare at observed
  split at observed
  · obtain ⟨_,_,_,_,_,_,pos⟩ := ‹0 ≤ S ∧ _›
    cases observed
    have two : (0:Rat) < 1+1 := by decide +kernel
    have left := shareComparison (S*x) (B*y) 1 1 pos two
    have right := shareComparison 1 1 (S*x) (B*y) two pos
    have equal := shareEquality (S*x) (B*y) 1 1 pos two
    rw [show (1:Rat)/2 = share 1 (1+1) by decide +kernel]
    grind
  · contradiction

/-- N copies per simulated unit followed by a filter. With positive
retention, the replication criterion applies to the combined factors. -/
theorem replicationAfterEvidence (S B N x y : Rat)
    (hs : 0 < S) (hb : 0 < B) (hn : 0 < N) (hx : 0 < x) (hy : 0 < y) :
    share S (S+B) < share (S*N*x) (S*N*x+B*y) ↔ y < N*x := by
  rw [Rat.mul_assoc]
  exact differentialReplication S B (N*x) y hs hb (Rat.mul_pos hn hx) hy

/-- Our finite version of Bostrom & Kulczycki's second patch (pp. 3–5).
Of P producer histories a fraction f contain matches, averaging A matches
among those. Interpret f as a fraction only when f ≤ 1. Q counts other
histories with matches, averaging C. S counts simulated matches. Faithful replication supplies the lower bound. -/
theorem matchingHistoryBound (P f A Q C N S : Rat)
    (hp : 0 < P) (hf : 0 < f) (ha : 0 < A) (hq : 0 ≤ Q) (hc : 0 ≤ C)
    (hn : 0 < N) (copies : N*(P*f)*A ≤ S) :
    share (N*(P*f)*A) (N*(P*f)*A + (Q*C + P*f*A)) ≤
      share S (S + (Q*C + P*f*A)) :=
  patchLowerBound (P*f) Q N A C S (Rat.mul_pos hp hf) hq hn ha hc copies

/-- A sufficient producer coverage condition for a strict majority of
matches. No inference that the observer knows all relevant evidence. -/
theorem matchingMajority (P f A Q C N S : Rat)
    (hp : 0 < P) (hf : 0 < f) (ha : 0 < A) (hq : 0 ≤ Q) (hc : 0 ≤ C)
    (hn : 0 < N) (copies : N*(P*f)*A ≤ S) (coverage : Q*C < (N-1)*(P*f)*A) :
    1/2 < share S (S + (Q*C + P*f*A)) := by
  have lower := matchingHistoryBound P f A Q C N S hp hf ha hq hc hn copies
  have := Rat.mul_pos (Rat.mul_pos hp hf) ha
  have := Rat.mul_nonneg hq hc
  have := Rat.mul_pos (Rat.mul_pos hn (Rat.mul_pos hp hf)) ha
  have more := shareComparison 1 1 (N*(P*f)*A) (Q*C + P*f*A) (by decide +kernel) (by grind)
  rw [show (1:Rat)/2 = share 1 (1+1) by decide +kernel]
  grind

/-- In billions, a thousandfold lead flips when one class matches at
one in ten thousand. Equal rates, a tie and impossible evidence differ. -/
theorem selectionWitness :
    share 1000 1001 = 1000/1001 ∧
    conditionalShare 1000 1 (1/10000) 1 = some (1/11) ∧
    conditionalShare 1000 1 (1/1000) 1 = some (1/2) ∧
    conditionalShare 1000 1 0 0 = none ∧
    conditionalShare 1000 1 0 1 = some 0 ∧
    conditionalShare 1000 1 1 0 = some 1 := by decide +kernel

/-- Our two-model extension. Condition prior masses using model likelihoods;
the alternative has no simulated members. S and B already match the evidence
inside the simulation model. The posterior, not the prior, is the ceiling. -/
theorem posteriorCeiling (prior other likelihood alternative w S B : Rat)
    (update : conditionalShare prior other likelihood alternative = some w)
    (positive : 0 < prior*likelihood) (hs : 0 ≤ S) (hb : 0 < B) :
    averagedShare w S B < w := by
  apply averageCeiling _ _ _ _ hs hb
  unfold conditionalShare at update
  split at update
  · obtain ⟨_,_,_,_,_,_,pos⟩ := ‹0 ≤ prior ∧ _›
    cases update
    rw [share, Rat.lt_div_iff pos, Rat.zero_mul]
    exact positive
  · contradiction

/-- A consistent pair of models: equal prior odds, likelihoods 1 and 1/4,
and within-model share 3/4 unchanged. Averaging crosses one half. -/
theorem posteriorWitness :
    conditionalShare 1 1 1 (1/4) = some (4/5) ∧
    averagedShare (1/2) 3 1 = 3/8 ∧ averagedShare (4/5) 3 1 = 3/5 := by
  decide +kernel

/-- Example of the no-defeater issue. Two of ten producers have one
match each, eight other histories have one each, and there are ten copies
per producer. A finer observation keeps 1 of 20 versus 5 of 10 matches. -/
theorem finerEvidenceWitness :
    let producers : Rat := 10
    let fraction : Rat := 1/5
    let hits := producers*fraction
    let simulated := 10*hits
    let base := 8+hits
    8 < (10-1)*hits ∧ share simulated (simulated+base) = 2/3 ∧
      conditionalShare simulated base (1/20) (1/2) = some (1/6) := by
  decide +kernel

end Research
