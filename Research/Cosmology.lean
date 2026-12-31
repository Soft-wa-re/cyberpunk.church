import Research.Model
import Research.Identifiability

namespace Research.Cosmology

def nodes : List Node := [
  { id := "matching-histories", type := .conclusion,
    title := "The match rate among producers matters",
    body := "Our finite model of the second patch counts histories containing the specified evidence, then people matching it. Faithful copies of matching observers give a lower bound under a specified counting rule. Additional evidence can reverse a majority when the two groups match it at different rates.",
    epistemics := { status := .accepted, confidence := .high } },
  { id := "work-without-measure", type := .conclusion,
    title := "A cheaper schedule does not choose a measure",
    body := "In an additive work budget the costs of the same continuations cancel, even when they differ. A budget that admits only checkpointing still leaves two counts of the past.",
    epistemics := { status := .accepted, confidence := .high } },
  { id := "island-factorization", type := .conclusion, article? := some "the-island-universe",
    title := "Local insensitivity characterizes separate deterministic updates",
    body := "On a full nonempty product of states, a deterministic step splits exactly when neither output changes under variation of the remote input. This extends to every finite horizon.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.islandFactorization, .abstraction, "Factor a joint update into two local functions"⟩,
      ⟨``Research.islandEvolution, .extension, "Iterate both local functions for any finite time"⟩] },
  { id := "correlated-islands", type := .objection, article? := some "the-island-universe",
    title := "Correlated initial conditions can conceal coupling",
    body := "Identity and swap agree whenever both input bits agree. Only identity splits on the full input domain. Agreement on the observed input domain can conceal a coupling that a wider set of interventions would expose.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.diagonalBlindSpot, .counterexample, "Compare identity and swap on equal bits"⟩,
      ⟨``Research.remotePulseComparison, .synthesis, "Find the first endpoint observation that distinguishes a stationary system from a relay"⟩] },
  { id := "reachable-world-scenery", type := .hypothesis,
    title := "A host could prioritize conscious lives when scheduling a world",
    body := "An attended world could give priority to sustaining conscious points of view. The host must account for both chosen inquiries and events that reach inhabitants unbidden. An exact implementation must preserve the relevant physical behavior, joint records and consequences of later interventions, whether it evolves an earlier state, generates a consistent present or combines the two. The scheduling proposal leaves the measurement laws alone.",
    epistemics := { status := .open, confidence := .low,
                    cruxes? := some ["Can a host sustain the process that gives rise to a life, including the cost of preparing its initial state and carrying forward everything that can affect later decisions?"] } },
  { id := "checkpoint-sufficiency", type := .conclusion,
    title := "Repeated labels may be insufficient to resume a world",
    body := "A deterministic replay from labels exists exactly when equal labels have equal required outputs. For adaptive probes this means preserving the joint transcript of each allowed policy. A two-bit toy world shows how a checkpoint can fail once a policy can probe a hidden bit. Conversely, when every allowed action respects a projection, an observer with only projected readouts sees the same responses for the full and projected dynamics.",
    epistemics := { status := .accepted, confidence := .high } },
  { id := "uneven-quantum-fidelity", type := .hypothesis,
    title := "A quantum simulator could vary fidelity across regions",
    body := "A regional approximation would be adequate if it preserved the responses that inhabitants can access through the stated horizon and accuracy. Enlarging the detailed region may require earlier records and correlations. The cost depends on the host and workload.",
    epistemics := { status := .open, confidence := .low,
                    premises? := some "Locality and restricted entanglement justify compression only in models that satisfy the relevant bounds. The inhabited-world extrapolation is open.",
                    empiricalSupport? := some "Observed quantum correlations constrain what any candidate account must reproduce. The proposed regional approximation has yet to be costed for an inhabited world.",
                    cruxes? := some ["Whether a cheaper exterior model can support new joint observations as access expands."] },
    sources? := some [
      { title := "Theory of Trotter Error with Commutator Scaling", url := "https://arxiv.org/abs/1912.08854",
        note? := some "Established local-observable simulation results under model assumptions. Extending the idea to an inhabited world is our proposal." },
      { title := "Operational Markov condition for quantum processes", url := "https://arxiv.org/abs/1801.09811",
        note? := some "Detectable memory depends on the interventions available." }] }
]

def edges : List Edge := [
  { id := "matching-histories-depends-on-patched-fractions",
    «from» := "matching-histories", to := "patched-fractions", type := .«depends-on» },
  { id := "matching-histories-explains-reference-class",
    «from» := "matching-histories", to := "reference-class", type := .explains },
  { id := "posterior-weight-depends-on-finite-bayesian-ceiling",
    «from» := "posterior-weight", to := "finite-bayesian-ceiling", type := .«depends-on» },
  { id := "work-without-measure-depends-on-checkpoint-savings",
    «from» := "work-without-measure", to := "checkpoint-savings", type := .«depends-on» },
  { id := "work-without-measure-explains-cost-frequency-premise",
    «from» := "work-without-measure", to := "cost-frequency-premise", type := .explains },
  { id := "island-factorization-explains-description-execution-distinction",
    «from» := "island-factorization", to := "description-execution-distinction", type := .explains },
  { id := "correlated-islands-explains-island-factorization",
    «from» := "correlated-islands", to := "island-factorization", type := .explains },
  { id := "checkpoint-sufficiency-depends-on-alternative-futures",
    «from» := "checkpoint-sufficiency", to := "alternative-futures", type := .«depends-on» },
  { id := "checkpoint-sufficiency-explains-checkpoint-savings",
    «from» := "checkpoint-sufficiency", to := "checkpoint-savings", type := .explains },
  { id := "island-factorization-depends-on-checkpoint-sufficiency",
    «from» := "island-factorization", to := "checkpoint-sufficiency", type := .«depends-on»,
    note? := some "Each local output factors through that island's input by the shared label criterion." },
  { id := "checkpoint-sufficiency-explains-reachable-world-scenery",
    «from» := "checkpoint-sufficiency", to := "reachable-world-scenery", type := .explains,
    note? := some "The deterministic checkpoint example illustrates a constraint on deferred computation. A new observation can require information an earlier description omitted." },
  { id := "record-cone-explains-uneven-quantum-fidelity",
    «from» := "record-cone", to := "uneven-quantum-fidelity", type := .explains,
    note? := some "The deterministic causal cone illustrates the finite-horizon argument. The quantum results have their own hypotheses." },
  { id := "phase-memory-explains-uneven-quantum-fidelity",
    «from» := "phase-memory", to := "uneven-quantum-fidelity", type := .explains,
    note? := some "An approximation that drops phase may fail when later recombination is available." },
  { id := "checkpoint-sufficiency-explains-uneven-quantum-fidelity",
    «from» := "checkpoint-sufficiency", to := "uneven-quantum-fidelity", type := .explains,
    note? := some "A coarse description must retain what the specified later observations need." },
  { id := "uneven-quantum-fidelity-explains-description-execution-distinction",
    «from» := "uneven-quantum-fidelity", to := "description-execution-distinction", type := .explains }
]

def views : List View := [
  { id := "the-island-universe", title := "The Island Universe",
    description := "What a host prioritizing conscious lives must preserve across executed, generated and hybrid histories.",
    nodes := ["reachable-world-scenery", "intervention-memory", "baxter-planetarium", "uneven-quantum-fidelity", "island-factorization", "correlated-islands", "checkpoint-sufficiency", "description-execution-distinction", "self-simulation-prerequisites", "spatial-seed-limit", "repeating-pasts"] },
  { id := "the-architecture-of-many-worlds", title := "The Architecture of Many Worlds",
    description := "Which quantum principles could survive a change of dynamics, and when selection would affect the records we see.",
    nodes := ["quantum-architecture-conjecture", "quantum-reconstruction", "layers-of-possibility", "quantum-history-space", "path-integral-history-weighting",
      "phase-memory", "emergent-branches", "fragment-records", "formal-machinery-not-design-evidence",
      "worlds-as-history-search", "simulation-relational", "host-child-laws"] },
  { id := "in-defense-of-simulating-with-quantum-mechanics",
    title := "In Defense of Simulating with Quantum Mechanics",
    description := "When can locality, records, or limited entanglement let us omit detail while preserving the available experiments?",
    nodes := ["intervention-memory", "reachable-world-scenery", "uneven-quantum-fidelity", "phase-memory", "fragment-records", "coefficient-sign", "record-cone", "emergent-branches", "checkpoint-sufficiency", "description-execution-distinction"] }
]

end Research.Cosmology
