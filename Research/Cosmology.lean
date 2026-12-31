import Research.Model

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
  { id := "island-factorization", type := .conclusion,
    title := "Local insensitivity characterizes separate deterministic updates",
    body := "On a full nonempty product of states, a deterministic step splits exactly when neither output changes under variation of the remote input. This extends to every finite horizon.",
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
  { id := "record-cone-explains-uneven-quantum-fidelity",
    «from» := "record-cone", to := "uneven-quantum-fidelity", type := .explains,
    note? := some "The deterministic causal cone illustrates the finite-horizon argument. The quantum results have their own hypotheses." },
  { id := "phase-memory-explains-uneven-quantum-fidelity",
    «from» := "phase-memory", to := "uneven-quantum-fidelity", type := .explains,
    note? := some "An approximation that drops phase may fail when later recombination is available." },
  { id := "uneven-quantum-fidelity-explains-description-execution-distinction",
    «from» := "uneven-quantum-fidelity", to := "description-execution-distinction", type := .explains }
]

def views : List View := [
  { id := "the-island-universe", title := "The Island Universe",
    description := "What a host prioritizing conscious lives must preserve across executed, generated and hybrid histories.",
    nodes := ["intervention-memory", "baxter-planetarium", "uneven-quantum-fidelity", "island-factorization", "description-execution-distinction", "self-simulation-prerequisites", "repeating-pasts"] },
  { id := "the-architecture-of-many-worlds", title := "The Architecture of Many Worlds",
    description := "Which quantum principles could survive a change of dynamics, and when selection would affect the records we see.",
    nodes := ["quantum-architecture-conjecture", "quantum-reconstruction", "layers-of-possibility", "quantum-history-space", "path-integral-history-weighting",
      "phase-memory", "emergent-branches", "fragment-records", "formal-machinery-not-design-evidence",
      "worlds-as-history-search", "simulation-relational", "host-child-laws"] },
  { id := "in-defense-of-simulating-with-quantum-mechanics",
    title := "In Defense of Simulating with Quantum Mechanics",
    description := "When can locality, records, or limited entanglement let us omit detail while preserving the available experiments?",
    nodes := ["intervention-memory", "uneven-quantum-fidelity", "phase-memory", "fragment-records", "coefficient-sign", "record-cone", "emergent-branches", "description-execution-distinction"] }
]

end Research.Cosmology
