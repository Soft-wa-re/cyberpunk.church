import Init.Data.Rat.Lemmas

namespace Research

/-- With a fixed proposal distribution and acceptance as the only
adjustment, an exact normalized target is attainable at rate r precisely
when the accepted mass r * target fits under the proposal at every state.
The statement works pointwise, including zero-probability states. -/
theorem exactAcceptanceRate {S : Type} (proposal target : S → Rat) (r : Rat)
    (proposalNonnegative : ∀ x, 0 ≤ proposal x)
    (targetNonnegative : ∀ x, 0 ≤ target x) (rateNonnegative : 0 ≤ r) :
    (∃ accept : S → Rat, ∀ x,
      0 ≤ accept x ∧ accept x ≤ 1 ∧ proposal x * accept x = r * target x) ↔
      ∀ x, r * target x ≤ proposal x := by
  constructor
  · rintro ⟨accept, valid⟩ x
    obtain ⟨_, upper, mass⟩ := valid x
    rw [← mass, ← Rat.mul_one (proposal x)]
    simpa only [Rat.mul_one] using Rat.mul_le_mul_of_nonneg_left upper (proposalNonnegative x)
  · intro envelope
    refine ⟨fun x => if proposal x = 0 then 0 else (r * target x) / proposal x, ?_⟩
    intro x
    dsimp only
    have nonnegative := Rat.mul_nonneg rateNonnegative (targetNonnegative x)
    by_cases absent : proposal x = 0
    · have cap := envelope x
      simp [absent]
      grind
    · have positive : 0 < proposal x := by have := proposalNonnegative x; grind
      rw [if_neg absent]
      refine ⟨by
        rw [Rat.div_def]
        exact Rat.mul_nonneg nonnegative (Rat.le_of_lt (Rat.inv_pos.mpr positive)), ?_, ?_⟩
      · rw [← Rat.not_lt, Rat.lt_div_iff positive, Rat.one_mul, Rat.not_lt]
        exact envelope x
      · rw [Rat.mul_comm, Rat.div_mul_cancel absent]

/-- At fixed per-attempt work, work per accepted draw is attempt work
divided by the success rate. Clearing positive denominators gives the
break-even test, which includes a tie. -/
theorem endpointSamplingBreakEven (reverseWork forwardWork rate hit : Rat)
    (ratePositive : 0 < rate) (hitPositive : 0 < hit) :
    reverseWork / rate ≤ forwardWork / hit ↔ reverseWork * hit ≤ forwardWork * rate := by
  rw [← Rat.not_lt, ← Rat.not_lt, Rat.lt_div_iff ratePositive, Rat.div_def, Rat.mul_assoc,
    Rat.mul_comm hit⁻¹ rate, ← Rat.mul_assoc, ← Rat.div_def, Rat.div_lt_iff hitPositive]

/-- Given positive fixed attempt costs and a positive forward hit rate,
some exact acceptance rule matches or beats forward sampling exactly
when its proposal covers every outcome at the break-even rate. -/
theorem endpointProposalBreakEven {S : Type} (proposal target : S → Rat)
    (proposalNonnegative : ∀ x, 0 ≤ proposal x) (targetNonnegative : ∀ x, 0 ≤ target x)
    (reverseWork forwardWork hit : Rat)
    (reversePositive : 0 < reverseWork) (forwardPositive : 0 < forwardWork)
    (hitPositive : 0 < hit) :
    (∃ rate : Rat, 0 < rate ∧ reverseWork / rate ≤ forwardWork / hit ∧
      ∃ accept : S → Rat, ∀ x,
        0 ≤ accept x ∧ accept x ≤ 1 ∧ proposal x * accept x = rate * target x) ↔
      ∀ x, (reverseWork * hit / forwardWork) * target x ≤ proposal x := by
  let required := reverseWork * hit / forwardWork
  have requiredPositive : 0 < required := by
    rw [Rat.lt_div_iff forwardPositive, Rat.zero_mul]
    exact Rat.mul_pos reversePositive hitPositive
  constructor
  · rintro ⟨rate, positive, faster, rule⟩ x
    have enough := (endpointSamplingBreakEven _ _ _ _ positive hitPositive).mp faster
    have lower : required ≤ rate := by
      rw [← Rat.not_lt, Rat.lt_div_iff forwardPositive]
      exact Rat.not_lt.mpr (by simpa only [Rat.mul_comm rate forwardWork] using enough)
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right lower (targetNonnegative x))
      ((exactAcceptanceRate proposal target rate proposalNonnegative targetNonnegative
        (Rat.le_of_lt positive)).mp rule x)
  · intro envelope
    have rule := (exactAcceptanceRate proposal target required proposalNonnegative targetNonnegative
      (Rat.le_of_lt requiredPositive)).mpr envelope
    have tie : forwardWork * required = reverseWork * hit := by
      unfold required
      rw [Rat.mul_comm, Rat.div_mul_cancel (Rat.ne_of_gt forwardPositive)]
    exact ⟨required, requiredPositive,
      (endpointSamplingBreakEven _ _ _ _ requiredPositive hitPositive).mpr (by rw [tie]; exact Rat.le_refl), rule⟩

end Research
