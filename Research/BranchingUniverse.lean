import Research.Model
import Research.CumulativeBudget

namespace Research.BranchingUniverse

private def wallace : Paper :=
  { id := "wallace-2012", title := "The Emergent Multiverse", authors := ["David Wallace"],
    year := 2012, venue := "Oxford University Press · Chapter 2, The Emergence of Multiplicity",
    url := "https://academic.oup.com/book/25622/chapter-abstract/193004385",
    note := "Chapter 2, publisher’s synopsis. Interpretive framework.",
    topic := "The branching universe", view := "branching-universe",
    question := "Can large-scale histories emerge from a single dynamical law?",
    anchors := ["checkpoint-sufficiency"] }

private def touil : Paper :=
  { id := "touil-2024", title := "Branching States as The Emergent Structure of a Quantum Universe",
    authors := ["Akram Touil", "Fabio Anza", "Sebastian Deffner", "James P. Crutchfield"],
    year := 2024, venue := "Quantum 8, 1494 · 10 October",
    url := "https://quantum-journal.org/papers/q-2024-10-10-1494/",
    note := "Theorem around Eq. (11), arXiv:2208.05497. The global state is pure.",
    topic := "The branching universe", view := "branching-universe",
    question := "Which correlations constrain a state to lie near branching form?",
    anchors := ["checkpoint-sufficiency"] }

private def darwin : Paper :=
  { id := "blume-kohout-zurek-2006",
    title := "Quantum Darwinism: Entanglement, Branches, and the Emergent Classicality of Redundantly Stored Quantum Information",
    authors := ["Robin Blume-Kohout", "Wojciech H. Zurek"], year := 2006,
    venue := "Physical Review A 73, 062310", url := "https://arxiv.org/abs/quant-ph/0505031",
    note := "The random and singly branching ensembles. Our decoder requires perfect recovery.",
    topic := "The branching universe", view := "branching-universe",
    question := "How many fragments independently carry the same information?",
    anchors := ["island-factorization"] }

private def histories : Paper :=
  { id := "gell-mann-hartle-1998", title := "Strong Decoherence",
    authors := ["Murray Gell-Mann", "James B. Hartle"], year := 1998,
    venue := "Fourth Drexel Conference proceedings · preprint 1995",
    url := "https://arxiv.org/abs/gr-qc/9509054",
    note := "Conditions (1) and (2) in the abstract concern allowable extensions and persistence of records.",
    topic := "The branching universe", view := "branching-universe",
    question := "When does a later description preserve records of an earlier alternative?",
    anchors := ["checkpoint-sufficiency"] }

private def vidal : Paper :=
  { id := "vidal-2003", title := "Efficient Classical Simulation of Slightly Entangled Quantum Computations",
    authors := ["Guifré Vidal"], year := 2003, venue := "Physical Review Letters 91, 147902",
    url := "https://arxiv.org/abs/quant-ph/0301063",
    note := "Preprint Eq. (4), Lemmas 1–2 and Theorem 1. The bound concerns a whole computation.",
    topic := "The branching universe", view := "branching-universe",
    question := "What makes a quantum evolution cheap to represent classically?",
    anchors := ["work-without-measure"] }

private def arrighi : Paper :=
  { id := "arrighi-dowek-2011", title := "The physical Church-Turing thesis and the principles of quantum theory",
    authors := ["Pablo Arrighi", "Gilles Dowek"], year := 2011, venue := "arXiv:1102.1612",
    url := "https://arxiv.org/abs/1102.1612",
    note := "§2, Gandy’s conditions, and the quantum generalization. We isolate the propagation premise.",
    topic := "The branching universe", view := "branching-universe",
    question := "How far can locally stored information travel in a fixed time?",
    anchors := ["island-factorization"] }

private def aurora : Paper :=
  { id := "carroll-nellenback-2019", title := "The Fermi Paradox and the Aurora Effect: Exo-civilization Settlement, Expansion and Steady States",
    authors := ["Jonathan Carroll-Nellenback", "Adam Frank", "Jason Wright", "Caleb Scharf"],
    year := 2019, venue := "The Astronomical Journal 158, 117", url := "https://arxiv.org/abs/1902.04450",
    note := "Finite settlement lifetimes and partial occupancy in the steady-state model.",
    topic := "The branching universe", view := "branching-universe",
    question := "Can an inhabited galaxy leave some systems unvisited?",
    anchors := ["fermi-question"] }

def papers := [wallace, touil, darwin, histories, vidal, arrighi, aurora]

def nodes : List Node := [
  { id := "emergent-branches", type := .hypothesis,
    title := "One quantum state can support stable macroscopic histories",
    body := "Environmental correlations suppress accessible interference in the stated quantum models. In the Everett reading, persistent records help define effectively separate histories. For a pure tripartite state, small fragment discord and mutual information near system entropy bound proximity to branching form. The bound concerns the specified state and partition.",
    epistemics := { status := .tentative, confidence := .medium },
    sources? := some [wallace.cite, touil.cite] },
  { id := "phase-memory", type := .conclusion,
    title := "An intensity tree loses the relative sign",
    body := "Two real amplitudes with identical squared magnitudes can return different outputs after the same reversible mixing. Exact cancellation of a cross term also depends on the environment.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [histories.cite],
    proofs? := some [
      ⟨``Research.reversibleSplitter, .abstraction, "Check inversion and norm preservation"⟩,
      ⟨``Research.phaseWitness, .counterexample, "Recombine equal intensities with different signs"⟩,
      ⟨``Research.survivingRecord, .abstraction, "Test a proposed merger against one surviving record"⟩] },
  { id := "fragment-records", type := .conclusion,
    title := "A small fragment limits what can be recovered",
    body := "Every independently readable perfect record needs enough symbols for the labels. For real product records with two nonzero contributions, one zero overlap suffices for exact suppression. Readability and interference are distinct tests.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [darwin.cite],
    proofs? := some [
      ⟨``Research.productRecordCriterion, .abstraction, "Find when the product-record cross term vanishes"⟩,
      ⟨``Research.residualInterference, .extension, "Bound residual interference for imperfect product records"⟩,
      ⟨``Research.fragmentCapacity, .extension, "Bound alternatives recoverable from any single fragment"⟩] },
  { id := "coefficient-sign", type := .conclusion,
    title := "Support size alone misses representation cost",
    body := "Two tables of four nonzero coefficients have the same magnitudes. A sign change blocks a single product representation. This miniature rank test supplies no general runtime bound.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [vidal.cite],
    proofs? := some [⟨``Research.signObstruction, .counterexample, "Test a two-by-two product representation"⟩] },
  { id := "record-cone", type := .conclusion,
    title := "A local update limits the reach of new records",
    body := "From an initially localized difference, an independently readable bit at step n must be within n times the update radius. A nearest-neighbor shift reaches the boundary.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [arrighi.cite],
    proofs? := some [
      ⟨``Research.propagationCone, .abstraction, "Propagate agreement on the backwards cone"⟩,
      ⟨``Research.shiftBoundary, .counterexample, "Reach the cone boundary with one uniform rule"⟩,
      ⟨``Research.recordFront, .extension, "Constrain the position of a perfect local decoder"⟩] },
  { id := "redundancy-front", type := .conclusion,
    title := "Local propagation caps the number of readable copies",
    body := "A bit introduced at the endpoint of a deterministic half-line with radius r can have at most nr + 1 distinct perfect one-site readers after n steps, even if each decoder differs.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [arrighi.cite, darwin.cite],
    proofs? := some [⟨``Research.redundancyFront, .synthesis, "Combine a local cone with a count of distinct record locations"⟩] },
  { id := "spatial-seed-limit", type := .conclusion, article? := some "the-architecture-of-many-worlds",
    title := "More isolated regions can repeat the same trajectory",
    body := "Under one deterministic isolated dynamics, two equal complete local seeds agree forever, even with different remote environments. Counting sites can overstate experimental diversity.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [⟨``Research.spatialDiversityLimit, .synthesis, "Combine finite recurrence and island evolution"⟩] },
  { id := "archive-budget", type := .conclusion, article? := some "the-price-of-another-world",
    title := "Shared execution needs an adequate result archive",
    body := "To distinguish n outcomes and pay for k extra jobs from savings, the archive needs at least n symbols and avoided work must cover overhead plus those jobs.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [⟨``Research.archivedExpansion, .synthesis, "Test archive capacity and extra work together"⟩] },
  { id := "architecture-budget", type := .conclusion, article? := some "the-reproductive-advantage-of-physical-laws",
    title := "Two parent budgets control all generations",
    body := "For a fixed nonnegative matrix on active units, the two pure-parent tests characterize preservation of starting capacity in every mixture and finite generation. Expected counts bound expected demand. Observer measure needs a separate cost conversion.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [⟨``Research.generationBudget, .extension, "Characterize bounded concurrent demand"⟩] },
  { id := "cumulative-reproduction-work", type := .conclusion, article? := some "when-worlds-make-worlds",
    title := "A concurrent capacity bound can coexist with unbounded total work",
    body := "If each generation consumes a fresh work budget and demand contracts by at least a fixed factor q below one, total work through any finite depth is at most initial demand divided by one minus q. For two types with mutual reproduction, strict slack gives rational capacity weights and a common contraction factor. Constant per-generation work fits a concurrent cap and still adds up without bound.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.cumulativeDemandBound, .abstraction, "Bound all finite cumulative costs by telescoping the decrease in demand"⟩,
      ⟨``Research.cumulativeReproductionBudget, .extension, "Apply the bound using the two parent budgets"⟩,
      ⟨``Research.mutualReproductionContraction, .extension, "Construct rational contraction weights under strict cross-type slack"⟩,
      ⟨``Research.constantDemandAccumulation, .counterexample, "Exhibit unbounded cumulative demand under a constant concurrent cap"⟩] },
  { id := "mutual-reproduction-capacity", type := .conclusion, article? := some "the-reproductive-advantage-of-physical-laws",
    title := "Cross-type reproduction can exhaust every positive capacity weighting",
    body := "When each type produces the other and the reproduction matrix is nonnegative, some positive capacity weighting bounds every generation exactly when direct reproduction is below replacement in both types and the product of the cross-type coefficients is at most the product of the two direct-reproduction slacks. A one-way flow between types that both replace themselves already defeats such a bound.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.mutualReproductionBudget, .abstraction, "Characterize when both parent budgets admit positive weights"⟩,
      ⟨``Research.mutualGenerationBudget, .extension, "Compose the weight criterion with the finite generation bound"⟩,
      ⟨``Research.oneWayCriticalBudget, .counterexample, "Show a critical one-way flow defeats positive capacity weights"⟩,
      ⟨``Research.oneWayCriticalGrowth, .extension, "Compute the resulting linear growth at every finite generation"⟩] },
  { id := "historical-substitution", type := .hypothesis,
    title := "Could alternative histories substitute for other sites?",
    body := "Historical exploration can substitute for settlement if it serves the same objective and reduces the incentive to expand. Learning from alternative histories requires access to their outcomes. Explaining the quiet sky further requires that the tradeoff suppress detectable activity in the region we observe. Partial settlement offers a separate explanation.",
    epistemics := { status := .open, confidence := .low },
    sources? := some [aurora.cite] }
]

def edges : List Edge := [
  { id := "cumulative-work-uses-generation-budget",
    «from» := "cumulative-reproduction-work", to := "architecture-budget", type := .explains },
  { id := "cumulative-work-informs-reproduction-convergence",
    «from» := "cumulative-reproduction-work", to := "reproduction-convergence", type := .explains,
    note? := some "Finite partial sums of work are uniformly bounded under strict contraction. This is separate from a census of observer histories." },
  { id := "cumulative-work-uses-mutual-capacity",
    «from» := "cumulative-reproduction-work", to := "mutual-reproduction-capacity", type := .explains },
  { id := "mutual-budget-depends-on-generation-budget",
    «from» := "mutual-reproduction-capacity", to := "architecture-budget", type := .«depends-on» },
  { id := "redundancy-front-depends-on-record-cone",
    «from» := "redundancy-front", to := "record-cone", type := .«depends-on» },
  { id := "redundancy-front-explains-fragment-records",
    «from» := "redundancy-front", to := "fragment-records", type := .explains },
  { id := "fragment-records-explains-emergent-branches",
    «from» := "fragment-records", to := "emergent-branches", type := .explains },
  { id := "phase-memory-explains-emergent-branches",
    «from» := "phase-memory", to := "emergent-branches", type := .explains },
  { id := "coefficient-sign-explains-phase-memory",
    «from» := "coefficient-sign", to := "phase-memory", type := .explains },
  { id := "record-cone-explains-fragment-records",
    «from» := "record-cone", to := "fragment-records", type := .explains },
  { id := "spatial-seed-limit-depends-on-island-factorization",
    «from» := "spatial-seed-limit", to := "island-factorization", type := .«depends-on» },
  { id := "spatial-seed-limit-depends-on-repeating-pasts",
    «from» := "spatial-seed-limit", to := "repeating-pasts", type := .«depends-on» },
  { id := "archive-budget-depends-on-checkpoint-savings",
    «from» := "archive-budget", to := "checkpoint-savings", type := .«depends-on» },
  { id := "archive-budget-depends-on-fragment-records",
    «from» := "archive-budget", to := "fragment-records", type := .«depends-on» },
  { id := "architecture-budget-explains-type-selection",
    «from» := "architecture-budget", to := "type-selection", type := .explains },
  { id := "archive-budget-explains-work-without-measure",
    «from» := "archive-budget", to := "work-without-measure", type := .explains },
  { id := "spatial-seed-limit-explains-historical-substitution",
    «from» := "spatial-seed-limit", to := "historical-substitution", type := .explains },
  { id := "emergent-branches-explains-historical-substitution",
    «from» := "emergent-branches", to := "historical-substitution", type := .explains },
  { id := "archive-budget-explains-historical-substitution",
    «from» := "archive-budget", to := "historical-substitution", type := .explains },
  { id := "historical-substitution-explains-fermi-question",
    «from» := "historical-substitution", to := "fermi-question", type := .explains },
  { id := "architecture-budget-explains-historical-substitution",
    «from» := "architecture-budget", to := "historical-substitution", type := .explains }
]

def view : View :=
  { id := "branching-universe", title := "The Branching Universe",
    description := "Compare independent runs, shared checkpoints, local networks and coherent evolution.",
    nodes := nodes.map (·.id) ++ ["checkpoint-savings", "repeating-pasts", "island-factorization",
      "type-selection", "work-without-measure", "fermi-question"] }

end Research.BranchingUniverse
