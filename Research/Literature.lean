import Research.Model
import Research.Evidence
import Research.Histories

namespace Research.Literature

def bostrom : Paper :=
  { id := "bostrom-2003", title := "Are You Living in a Computer Simulation?",
    authors := ["Nick Bostrom"], year := 2003,
    venue := "The Philosophical Quarterly 53(211), 243–255", url := "https://simulation-argument.com/simulation.pdf",
    note := "§IV, observer fractions. §V discusses the separate sampling premise.",
    topic := "Simulation and observer selection", view := "population-and-models",
    question := "How does a civilization count become an observer fraction?",
    anchors := ["simulation-argument", "mostly-simulated"] }

private def patch : Paper :=
  { id := "bostrom-kulczycki-2011", title := "A Patch for the Simulation Argument",
    authors := ["Nick Bostrom", "Marcin Kulczycki"], year := 2011,
    venue := "Analysis 71(1), 54–61", url := "https://www.simulation-argument.com/patch.pdf",
    note := "Author PDF p. 2, two civilizations. Appendix pp. 5–7, first patch.",
    topic := "Simulation and observer selection", view := "population-and-models",
    question := "What changes when the civilizations making copies are smaller?",
    anchors := ["simulation-argument", "differential-multiplicity"] }

private def kipping : Paper :=
  { id := "kipping-2020", title := "A Bayesian Approach to the Simulation Argument",
    authors := ["David Kipping"], year := 2020,
    venue := "Universe 6(8), 109", url := "https://arxiv.org/abs/2008.12254v1",
    note := "Equations 2 and 13–22. Existence evidence alone, equal prior odds.",
    topic := "Simulation and observer selection", view := "population-and-models",
    question := "How much weight should the simulation model itself receive?",
    anchors := ["simulation-argument", "self-location"] }

def hierarchy : Paper :=
  { id := "bibeau-delisle-brassard-2021", title := "Probability and consequences of living inside a computer simulation",
    authors := ["Alexandre Bibeau-Delisle", "Gilles Brassard"], year := 2021,
    venue := "Proceedings of the Royal Society A 477, 20200658", url := "https://arxiv.org/abs/2008.09275v1",
    note := "2020 preprint, equations 9, 11–16. Constant population ratio across levels.",
    topic := "Computation and simulation", view := "population-and-models",
    question := "How does the cost of a simulated environment limit the population it can support?",
    anchors := ["abundant-compute", "recursive-observer-reproduction", "uneven-quantum-fidelity"] }

private def branching : Paper :=
  { id := "schwitzgebel-2013", title := "Skepticism, Godzilla, and the Artificial Computerized Many-Branching You",
    authors := ["Eric Schwitzgebel"], year := 2013,
    venue := "The Splintered Mind · Essay, 15 November", url := "https://schwitzsplinters.blogspot.com/2013/11/skepticism-godzilla-and-artificial.html",
    note := "15 November, root simulation and snapshot example. The work equations are ours.",
    topic := "Computation and simulation", view := "history-and-work",
    question := "When does reusing a snapshot save work?",
    anchors := ["observer-history-measure", "simulation-relational"] }

private def pieri : Paper :=
  { id := "pieri-2021", title := "The Simplicity Assumption and Some Implications of the Simulation Argument for our Civilization",
    authors := ["Lorenzo Pieri"], year := 2021,
    venue := "Manuscript · 15 May", url := "https://philpapers.org/archive/PIETSA-6.pdf",
    note := "15 May manuscript, §2, equations 2, 4 and 5. The allocation model is heuristic.",
    topic := "Computation and simulation", view := "history-and-work",
    question := "Do cheaper simulations run more often?",
    anchors := ["description-execution-distinction", "simulation-replication-advantage"] }

private def wolpert : Paper :=
  { id := "wolpert-2025", title := "What computer science has to say about the simulation hypothesis",
    authors := ["David H. Wolpert"], year := 2025,
    venue := "Journal of Physics: Complexity 6, 045010", url := "https://arxiv.org/abs/2404.16050v5",
    note := "Journal DOI 10.1088/2632-072X/ae1e50. Revised 2026 preprint, Implications of computer science theory for the simulation hypothesis, §4 and Appendix B. No Lean translation here.",
    topic := "Computation and simulation", view := "history-and-work",
    question := "Could a universe run a simulation of itself?",
    anchors := ["simulation-relational", "world-reproduction"] }

private def regions : Paper :=
  { id := "garriga-vilenkin-2001", title := "Many worlds in one",
    authors := ["Jaume Garriga", "Alexander Vilenkin"], year := 2001,
    venue := "Physical Review D 64, 043511", url := "https://arxiv.org/abs/gr-qc/0102010v2",
    note := "Sections II–IV. We isolate counting consequences from cosmological and probabilistic premises.",
    topic := "Cosmology and multiplicity", view := "history-and-work",
    question := "Which histories must repeat across space?",
    anchors := ["observer-multiplicity", "continued-coherence"] }

private def baxter : Paper :=
  { id := "baxter-2001", title := "The Planetarium Hypothesis: A Resolution of the Fermi Paradox",
    authors := ["Stephen Baxter"], year := 2001,
    venue := "Journal of the British Interplanetary Society 54, 210–216",
    url := "https://bis-space.com/shop/product/the-planetarium-hypothesis-a-resolution-of-the-fermi-paradox/",
    note := "Review based on the publisher’s abstract.",
    topic := "Computation and simulation", view := "the-island-universe",
    question := "Could spreading out strain a simulation that makes the sky look empty?",
    anchors := ["baxter-planetarium"] }

private def tegmark : Paper :=
  { id := "tegmark-2007", title := "The Mathematical Universe", authors := ["Max Tegmark"],
    year := 2007, venue := "arXiv · version 2", url := "https://arxiv.org/abs/0704.0646",
    topic := "Mathematics, physics and realization", view := "simulation-is-relational",
    question := "Could physical existence consist in being a mathematical structure?",
    note := "The external reality argument and the proposal of self-aware substructures.",
    anchors := ["mathematical-universe"] }

private def reconstruction : Paper :=
  { id := "chiribella-et-al-2011", title := "Informational derivation of Quantum Theory",
    authors := ["G. Chiribella", "G. M. D’Ariano", "P. Perinotti"],
    year := 2011, venue := "arXiv · version 3", url := "https://arxiv.org/abs/1011.6451",
    topic := "Mathematics, physics and realization", view := "the-architecture-of-many-worlds",
    question := "Which operational assumptions recover quantum structure?",
    note := "The reconstruction uses a particular set of axioms, including purification.",
    anchors := ["quantum-reconstruction"] }

private def processMemory : Paper :=
  { id := "pollock-et-al-2018", title := "Operational Markov condition for quantum processes",
    authors := ["Felix A. Pollock", "César Rodríguez-Rosario", "Thomas Frauenheim", "Mauro Paternostro", "Kavan Modi"],
    year := 2018, venue := "arXiv · 1801.09811", url := "https://arxiv.org/abs/1801.09811",
    topic := "Mathematics, physics and realization", view := "in-defense-of-simulating-with-quantum-mechanics",
    question := "When can an intervention reveal memory of earlier interactions?",
    note := "Operational test for memory in a quantum process.",
    anchors := ["intervention-memory"] }

private def cosmogenesis : Paper :=
  { id := "vidal-2008", title := "The Future of Scientific Simulations: from Artificial Life to Artificial Cosmogenesis",
    authors := ["Clément Vidal"], year := 2008, venue := "arXiv · 0803.1087",
    url := "https://arxiv.org/abs/0803.1087", topic := "Mathematics, physics and realization",
    view := "when-worlds-make-worlds", anchors := ["artificial-cosmogenesis"],
    question := "What would turn a simulation of cosmic evolution into a new universe?",
    note := "Speculative philosophical proposals concerning intelligent participation in cosmogenesis." }

def papers : List Paper := [bostrom, patch, kipping, hierarchy, branching, pieri, wolpert, regions, baxter,
  tegmark, reconstruction, processMemory, cosmogenesis]

def nodes : List Node := [
  { id := "mathematical-universe", type := .hypothesis,
    title := "Tegmark identifies physical reality with a mathematical structure",
    body := "On this view a self-aware part of a structure could be an inhabitant. What makes a part conscious and how to weight possible observers remain disputed.",
    epistemics := { status := .open, confidence := .low }, sources? := some [tegmark.cite] },
  { id := "quantum-reconstruction", type := .claim,
    title := "Information principles can constrain the form of physical theory",
    body := "Chiribella, D’Ariano and Perinotti recover finite-dimensional complex quantum theory from five operational axioms plus purification in their framework. Classical probability satisfies the five alone. The result leaves open which dynamics a world follows and whether other realities would meet these requirements.",
    epistemics := { status := .accepted, confidence := .high }, sources? := some [reconstruction.cite] },
  { id := "intervention-memory", type := .claim,
    title := "A sequence of interventions can reveal memory absent from a local state",
    body := "Correlations with an environment may affect future experiments. Which memory is detectable depends on the available operations and records.",
    epistemics := { status := .accepted, confidence := .high }, sources? := some [processMemory.cite] },
  { id := "artificial-cosmogenesis", type := .hypothesis,
    title := "Intelligence might participate in cosmic reproduction",
    body := "Vidal considers simulating cosmic evolution and the further possibility of producing a universe. A physical transition, an implementation and the presence of observers are separate questions.",
    epistemics := { status := .open, confidence := .low }, sources? := some [cosmogenesis.cite] },
  { id := "baxter-planetarium", type := .hypothesis,
    title := "An artificial universe could explain an apparently empty sky",
    body := "Baxter proposes an artificial universe designed to appear empty. In the publisher’s abstract he estimates that a perfect simulation of a coherent human culture spanning about 100 light-years would exceed any generator’s capacity.",
    epistemics := { status := .open, confidence := .low },
    sources? := some [baxter.cite] },
  { id := "two-class-replication", type := .conclusion,
    title := "Relative replication determines which share grows",
    body := "For positive rational masses and multipliers, the first of two classes gains share exactly when its multiplier is larger. Our shareComparison and differentialReplication prove this for fixed per-copy weights. No general independence condition follows.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.uniformReplication, .extension, "Explain why uniform replication preserves a share"⟩,
      ⟨``Research.shareComparison, .extension, "Compare shares using each class and its complement"⟩,
      ⟨``Research.shareEquality, .extension, "Characterize when two class shares are equal"⟩,
      ⟨``Research.differentialReplication, .extension, "Determine which class gains share"⟩],
    sources? := some [bostrom.cite, patch.cite] },

  { id := "common-population-estimate", type := .claim,
    title := "Can a common ancestral population stand in for both groups?",
    body := "Bostrom's original estimate uses the same H in replayed and source populations. With survival fraction p and mean runs N per posthuman civilization, originalCancellation verifies the reduction to pN/(pN+1) for positive H. Its adequacy for unequal populations is disputed.",
    epistemics := { status := .tentative, confidence := .low },
    proofs? := some [
      ⟨``Research.originalCancellation, .translation, "Cancel a common ancestral population"⟩],
    sources? := some [bostrom.cite] },

  { id := "unequal-ancestors", type := .objection,
    title := "A small producer can skew the estimate",
    body := "One civilization of size 3X stops. One of size X runs N copies. For positive X and N, patchCounterexample verifies the authors' strict discrepancy. The actual share N/(N+4) is below N/(N+2).",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.patchCounterexample, .publishedCounterexample, "Show why the original estimate is too high"⟩],
    sources? := some [patch.cite] },

  { id := "ancestral-disparity", type := .assumption,
    title := "The first patch limits ancestral population disparity",
    body := "Let s > 0 producers each run at least N full copies, with N above 9,900. Their mean ancestral size Hs is positive. Others have mean Hn with 1,000,000 Hn ≤ N Hs. Simulated population must reach at least N s Hs. Applicability to actual civilizations is unknown.",
    epistemics := { status := .unknown, confidence := .low },
    sources? := some [patch.cite] },

  { id := "patched-fractions", type := .conclusion,
    title := "A bounded disparity restores a numerical disjunction",
    body := "In the finite first patch, at most 1% reach posthumanity, at most 1% of those run at least N simulations, or at least 99% of people are simulated. patchLowerBound, patchThreshold and patchedDisjunction verify the arithmetic. patchWitness checks a feasible low-share case.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.patchLowerBound, .translation, "Bound the share from below"⟩,
      ⟨``Research.patchThreshold, .translation, "Derive the 10,000 to one threshold"⟩,
      ⟨``Research.patchedDisjunction, .translation, "Prove the corrected three alternatives"⟩,
      ⟨``Research.patchWitness, .extension, "Check a feasible low-share example"⟩],
    sources? := some [patch.cite] },

  { id := "equal-reality-weights", type := .assumption,
    title := "Kipping's existence-only comparison gives each reality equal weight",
    body := "Within Kipping’s simulation model, sample N simulated realities and one unsimulated root uniformly. The alternative includes only the unsimulated reality. Give both models equal prior odds and equal positive likelihood for existence. Whether these choices describe our evidence is open.",
    epistemics := { status := .open, confidence := .low },
    sources? := some [kipping.cite] },

  { id := "finite-bayesian-ceiling", type := .conclusion,
    title := "More simulations raise the average toward a fixed ceiling",
    body := "equalPosterior and kippingBase verify the equal-odds calculation. Base probability is 1/2 + 1/(2(N+1)). kippingGrowth proves the simulated average increases strictly yet stays below half at every finite count. averageCeiling generalizes the bound to any fixed positive posterior model weight.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.equalPosterior, .translation, "Normalize equal prior masses and likelihoods"⟩,
      ⟨``Research.kippingBase, .translation, "Compute the base probability in equation 22"⟩,
      ⟨``Research.averageCeiling, .extension, "Bound the average at any positive model weight"⟩,
      ⟨``Research.kippingGrowth, .extension, "Prove strict growth below one half"⟩],
    sources? := some [kipping.cite] },

  { id := "posterior-weight", type := .conclusion, article? := some "when-evidence-beats-multiplicity",
    title := "Evidence can also move the model ceiling",
    body := "For a positive posterior model weight and positive matching non-replay mass within that model, the simulated average lies below that updated weight. Equal prior odds alone do not impose a half ceiling. This extends Kipping's existence-only comparison with a worked example in which the models give the observation different likelihoods.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.posteriorCeiling, .synthesis, "Apply the ceiling after updating model weights"⟩,
      ⟨``Research.posteriorWitness, .counterexample, "Cross one half by changing model likelihoods"⟩],
    sources? := some [kipping.cite] },

  { id := "averaged-counting-error", type := .conclusion,
    title := "Model averaging preserves a counting error at fixed positive weight",
    body := "Our equalWeightBridge identifies the common-population formula with Kipping's algebra after matching units. Our averagedCounterexample proves that multiplying both estimates by the same positive model weight preserves the overestimate from unequal ancestral sizes.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.equalWeightBridge, .synthesis, "Match the two formulas under common weighting"⟩,
      ⟨``Research.averagedCounterexample, .synthesis, "Preserve the counting error under fixed weighting"⟩],
    sources? := some [bostrom.cite, patch.cite, kipping.cite] },

  { id := "finite-descendant-share", type := .conclusion,
    title := "A finite hierarchy bounds the descendant share",
    body := "At positive starting population and constant positive ratio r between adjacent generations, recursiveBound verifies that descendants account for less than r of total population. The ceiling is useful when r is below one. No physical estimate of r is assumed.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.recursiveBound, .translation, "Bound the simulated share at finite depth"⟩,
      ⟨``Research.efficiencyBound, .translation, "Bound reproduction by execution efficiency"⟩],
    sources? := some [hierarchy.cite] },

  { id := "weighted-descendant-ceiling", type := .conclusion,
    title := "Model uncertainty scales the finite population bound",
    body := "Our recursiveAverage proves an upper bound of w times r for a positive posterior weight w on the finite hierarchy and zero simulated mass in the alternative. This variant samples population within the hierarchy. Kipping's original comparison samples realities.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.recursiveAverage, .synthesis, "Apply model uncertainty to the hierarchy"⟩],
    sources? := some [hierarchy.cite, kipping.cite] },

  { id := "execution-efficiency-bound", type := .conclusion,
    title := "Environmental work can tighten the population ceiling",
    body := "Let L be the positive product of capable fraction, dedicated fraction and relative computing capacity. At environmental overhead C ≥ L and positive efficiency e, efficiencyBound verifies 0 < Le/(1+C) < e. Our averagedEfficiency bounds the finite simulated average below w times e for fixed positive model weight w. No value for e is inferred.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.averagedEfficiency, .synthesis, "Combine the resource and model bounds"⟩],
    sources? := some [hierarchy.cite, kipping.cite] },

  { id := "checkpoint-savings", type := .conclusion, article? := some "the-price-of-another-world",
    title := "Checkpoint reuse pays only below an overhead threshold",
    body := "The shared schedule assumes a copyable classical checkpoint. Both schedules pay for the same N continuations, which can have different costs. Sharing saves work exactly when overhead is below the work avoided by removing N−1 prefix executions. A budget admits only the shared schedule exactly when there are strict savings.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.checkpointCriterion, .abstraction, "Find strict savings with unequal continuation costs"⟩,
      ⟨``Research.checkpointBudget, .extension, "Price extra jobs within the original budget"⟩,
      ⟨``Research.separatingBudget, .abstraction, "Identify when only branching fits the budget"⟩],
    sources? := some [branching.cite] },

  { id := "cost-frequency-premise", type := .hypothesis,
    title := "Will cheaper simulations actually run more often?",
    body := "Pieri's weak heuristic assigns n times as many runs to the cheapest class as to a class costing n times more. weakSimplicity verifies only that common normalization preserves this ratio for positive denominator counts. Inferring how often observers find themselves in either class additionally requires an allocation policy and a rule for which conscious histories count.",
    epistemics := { status := .open, confidence := .low },
    proofs? := some [
      ⟨``Research.weakSimplicity, .restricted, "Preserve the count ratio under normalization"⟩],
    sources? := some [pieri.cite] },

  { id := "branch-allocation", type := .hypothesis,
    title := "Does cheaper branching shift observer measure?",
    body := "Our open conjecture is that checkpoint savings favor histories with many continuations under realistic allocation policies. This needs a distribution over workloads, a reuse policy and a rule for weighting shared prefixes. Counting completed runs alone cannot settle it.",
    epistemics := { status := .open, confidence := .low,
                    cruxes? := some ["Would a shared prefix receive mass once per execution or once per completed path?"] },
    sources? := some [branching.cite, pieri.cite] },

  { id := "repeating-pasts", type := .conclusion,
    title := "Finitely many pasts force some repetition",
    body := "repeatedPast gives two distinct regions with the same past when regions outnumber labels. somePastRecurs proves that some label occurs arbitrarily late in any countably infinite sequence over finitely many labels. Both are counting results.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.repeatedPast, .restricted, "Find a repeated past in finitely many regions"⟩,
      ⟨``Research.somePastRecurs, .restricted, "Show some past recurs arbitrarily late"⟩],
    sources? := some [regions.cite] },

  { id := "designated-history-limit", type := .objection,
    title := "Counting cannot pick out our history",
    body := "Our uniqueFirstPast counterexample assigns one label to the first region and another to every later region. Recurrence of our particular past needs additional physical or probabilistic assumptions.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.uniqueFirstPast, .counterexample, "Give a first history that never repeats"⟩],
    sources? := some [regions.cite] },

  { id := "alternative-futures", type := .conclusion,
    title := "Distinct complete histories can share a past",
    body := "Our divergentContinuations proves that if region count exceeds past labels and complete past–future pairs are distinct, two regions share a past but differ later. Spatial repetition alone implies neither a shared computer nor a cost saving.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.divergentContinuations, .extension, "Force distinct futures under an extra premise"⟩],
    sources? := some [regions.cite, branching.cite] },

  { id := "self-simulation-prerequisites", type := .question,
    title := "When can an executing universe simulate itself?",
    body := "Wolpert studies self-simulation under explicit computability premises. A work estimate already assumes the history can be executed. Formalizing the encoding, evaluation and recursion assumptions remains open here.",
    epistemics := { status := .open, confidence := .low },
    sources? := some [wolpert.cite] }
]

def edges : List Edge := [
  { id := "structure-raises-realization", «from» := "mathematical-universe", to := "layers-of-possibility", type := .explains },
  { id := "reconstruction-frames-conjecture", «from» := "quantum-reconstruction", to := "quantum-architecture-conjecture", type := .explains },
  { id := "interventions-constrain-deferral", «from» := "intervention-memory", to := "reachable-world-scenery", type := .explains },
  { id := "cosmogenesis-illustrates-reproduction", «from» := "artificial-cosmogenesis", to := "world-reproduction", type := .explains },
  { id := "efficiency-uses-weighted-bound",
    «from» := "execution-efficiency-bound", to := "weighted-descendant-ceiling", type := .«depends-on» },
  { id := "efficiency-explains-resource-cost",
    «from» := "execution-efficiency-bound", to := "physical-reproduction-cost", type := .explains },
  { id := "two-class-replication-explains-neutral-multiplicity",
    «from» := "two-class-replication", to := "neutral-multiplicity", type := .explains },
  { id := "two-class-replication-explains-differential-multiplicity",
    «from» := "two-class-replication", to := "differential-multiplicity", type := .explains },
  { id := "common-population-estimate-explains-simulation-argument",
    «from» := "common-population-estimate", to := "simulation-argument", type := .explains },
  { id := "unequal-ancestors-attacks-common-population-estimate",
    «from» := "unequal-ancestors", to := "common-population-estimate", type := .attacks },
  { id := "unequal-ancestors-supports-multiplicity-not-probability",
    «from» := "unequal-ancestors", to := "multiplicity-not-probability", type := .supports },
  { id := "patched-fractions-assumes-ancestral-disparity",
    «from» := "patched-fractions", to := "ancestral-disparity", type := .assumes },
  { id := "patched-fractions-supports-bostrom-disjunction",
    «from» := "patched-fractions", to := "bostrom-disjunction", type := .supports },
  { id := "finite-bayesian-ceiling-assumes-equal-reality-weights",
    «from» := "finite-bayesian-ceiling", to := "equal-reality-weights", type := .assumes },
  { id := "finite-bayesian-ceiling-supports-bostrom-not-proof",
    «from» := "finite-bayesian-ceiling", to := "bostrom-not-proof", type := .supports },
  { id := "averaged-counting-error-depends-on-unequal-ancestors",
    «from» := "averaged-counting-error", to := "unequal-ancestors", type := .«depends-on» },
  { id := "averaged-counting-error-explains-bostrom-not-proof",
    «from» := "averaged-counting-error", to := "bostrom-not-proof", type := .explains },
  { id := "finite-descendant-share-explains-recursive-observer-reproduction",
    «from» := "finite-descendant-share", to := "recursive-observer-reproduction", type := .explains },
  { id := "weighted-descendant-ceiling-depends-on-finite-descendant-share",
    «from» := "weighted-descendant-ceiling", to := "finite-descendant-share", type := .«depends-on» },
  { id := "weighted-descendant-ceiling-explains-multiplicity-not-probability",
    «from» := "weighted-descendant-ceiling", to := "multiplicity-not-probability", type := .explains },
  { id := "checkpoint-savings-explains-physical-reproduction-cost",
    «from» := "checkpoint-savings", to := "physical-reproduction-cost", type := .explains },
  { id := "cost-frequency-premise-explains-simulation-replication-advantage",
    «from» := "cost-frequency-premise", to := "simulation-replication-advantage", type := .explains },
  { id := "checkpoint-savings-supports-branch-allocation",
    «from» := "checkpoint-savings", to := "branch-allocation", type := .explains,
    note? := some "Saving work changes what a builder can afford. Inferring a shift in observer measure requires an allocation policy and a rule for shared histories." },
  { id := "branch-allocation-assumes-cost-frequency-premise",
    «from» := "branch-allocation", to := "cost-frequency-premise", type := .assumes },
  { id := "branch-allocation-depends-on-multiplicity-not-probability",
    «from» := "branch-allocation", to := "multiplicity-not-probability", type := .«depends-on» },
  { id := "repeating-pasts-supports-observer-multiplicity",
    «from» := "repeating-pasts", to := "observer-multiplicity", type := .explains,
    note? := some "The counting proof guarantees a repeated label. Whether that label captures an observer and the observer’s evidence depends on the model." },
  { id := "designated-history-limit-supports-multiplicity-not-probability",
    «from» := "designated-history-limit", to := "multiplicity-not-probability", type := .supports },
  { id := "alternative-futures-depends-on-repeating-pasts",
    «from» := "alternative-futures", to := "repeating-pasts", type := .«depends-on» },
  { id := "alternative-futures-explains-branch-allocation",
    «from» := "alternative-futures", to := "branch-allocation", type := .explains },
  { id := "self-simulation-prerequisites-explains-description-execution-distinction",
    «from» := "self-simulation-prerequisites", to := "description-execution-distinction", type := .explains }
]

def views : List View := [
  { id := "population-and-models", title := "Civilizations, observers and model uncertainty",
    description := "Which population is sampled, and what changes when the model itself is uncertain?",
    nodes := ["simulation-argument", "two-class-replication", "neutral-multiplicity",
      "common-population-estimate", "unequal-ancestors", "ancestral-disparity",
      "patched-fractions", "bostrom-disjunction", "equal-reality-weights",
      "finite-bayesian-ceiling", "posterior-weight", "averaged-counting-error", "bostrom-not-proof",
      "finite-descendant-share", "weighted-descendant-ceiling", "execution-efficiency-bound",
      "multiplicity-not-probability"] },
  { id := "history-and-work", title := "Spatial repetition and computational reuse",
    description := "When do repeated histories save work, and what else would connect work to measure?",
    nodes := ["observer-multiplicity", "repeating-pasts", "designated-history-limit",
      "multiplicity-not-probability", "alternative-futures", "checkpoint-savings",
      "physical-reproduction-cost", "cost-frequency-premise", "branch-allocation",
      "self-simulation-prerequisites", "description-execution-distinction"] }
]

end Research.Literature
