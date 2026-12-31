import Research.Histories

namespace Research

/-- A workload-specific projection and a power limit must both hold.
Power is in joules per second and efficiency in useful operations per joule. -/
def solarUsefulRate (seed doublings power efficiency : Nat) : Nat :=
  min (seed * 2^doublings) (power * efficiency)

/-- The largest number of equal real-time workloads under simultaneous
operation-rate and live-state budgets, for positive per-world demands.
The budgets belong to the proposed host. The workload demands depend on
what that implementation must reproduce. Units on each side must match. -/
def simultaneousWorlds (rate storage worldRate worldStorage : Nat) : Nat :=
  min (rate / worldRate) (storage / worldStorage)

theorem simultaneousWorldsExact (rate storage worldRate worldStorage worlds : Nat)
    (ratePositive : 0 < worldRate) (storagePositive : 0 < worldStorage) :
    worlds ≤ simultaneousWorlds rate storage worldRate worldStorage ↔
      worlds * worldRate ≤ rate ∧ worlds * worldStorage ≤ storage := by
  rw [simultaneousWorlds, Nat.le_min, Nat.le_div_iff_mul_le ratePositive,
    Nat.le_div_iff_mul_le storagePositive]

/-- For the solar-simulation-capacity node. Reserve a shared environment's
rate and storage before sizing the population of equal per-resident
workloads. A shared workload can exceed capacity even at population zero. -/
theorem sharedEnvironmentCapacity (rate storage sharedRate sharedStorage
    residentRate residentStorage residents : Nat)
    (ratePositive : 0 < residentRate) (storagePositive : 0 < residentStorage) :
    (sharedRate + residents * residentRate ≤ rate ∧
      sharedStorage + residents * residentStorage ≤ storage) ↔
    (sharedRate ≤ rate ∧ sharedStorage ≤ storage ∧
      residents ≤ simultaneousWorlds (rate - sharedRate) (storage - sharedStorage)
        residentRate residentStorage) := by
  rw [simultaneousWorldsExact _ _ _ _ _ ratePositive storagePositive]
  omega

/-- The rounded, hypothetical sunlight scenario is power-limited even
with one useful-workload doubling per decade over a thousand years. -/
theorem solarDecadeProjection :
    solarUsefulRate (10^18) 100 (38*10^25) (10^18) = 38*10^43 := by
  decide +kernel

/-- Two explicitly priced workloads under separate state budgets. The
first is an illustrative coarse classical world. The second is a direct
quantum discretization with separately specified logical gate and qubit
requirements. These are scenario arithmetic, not physical lower bounds. -/
theorem solarWorkloadExamples :
    simultaneousWorlds (38*10^43) (10^30) (10^30) (10^27) = 1000 ∧
    simultaneousWorlds (38*10^43) (10^45) (10^67) (10^52) = 0 ∧
    simultaneousWorlds (57*10^52) (18*10^47) (10^67) (10^52) = 0 := by
  decide +kernel

/-- Compare one reusable virtual prefix with independent physical trials.
The native work per trial must cover the virtual continuation before the
difference can pay for the shared prefix and checkpoint overhead. Both
strategies are assumed to supply the same specified experiment. -/
theorem checkpointAgainstNative (runs past overhead virtualTail nativeTrial : Nat)
    (tailFits : virtualTail ≤ nativeTrial) :
    past + overhead + runs * virtualTail < runs * nativeTrial ↔
      past + overhead < runs * (nativeTrial - virtualTail) := by
  rw [Nat.mul_sub_left_distrib]
  have fits := Nat.mul_le_mul_left runs tailFits
  omega

/-- In the priced example, four independent trials are cheaper on
native hardware, while five pay for the reusable virtual setup. -/
theorem nativeCheckpointExample :
    4 * 100 < 200 + 50 + 4 * 40 ∧ 200 + 50 + 5 * 40 < 5 * 100 := by
  decide +kernel

end Research
