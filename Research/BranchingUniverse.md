# The Branching Universe

Research checkpoint behind the computational cosmology essays. [Architecture.lean](Architecture.lean) contains the proofs. [BranchingUniverse.lean](BranchingUniverse.lean) supplies citations, attribution and the shared `branching-universe` view. Open the map beneath any of the seven new Existing Research entries. The citations below identify the relevant passages. The outline at the end records the earlier proposed sequence.

## What could we infer from branching?

Begin with the correlations, interference, and persistent records observed in our world. An Everettian interpretation asks how effectively separate histories emerge under unitary dynamics. The conjecture that quantum structure reflects a more general architecture of alternative histories goes further and leaves the origin of our world open. A builder has a separate test: whether inputs it merges into one description can give different answers to a later experiment available to inhabitants.

[Everettian simulation, resource bounds, and feedback](EverettianSimulation.md) develops that test using joint Bell records, adaptive probes, and a shared resource budget for 1,000 minds.

### Starting points in the repository

- [Simulation Is a Relationship](../_posts/2026-08-19-simulation-is-a-relationship.md) separates implementation, containment, ancestry, design and control. A local law gives none of these external relations by itself. [When Worlds Make Worlds](../_posts/2026-08-20-when-worlds-make-worlds.md) motivates treating constructed worlds as possible descendants.
- [Histories](Histories.lean) and [Branching](Branching.lean) develop Schwitzgebel’s snapshot scenario. `checkpointBudget`, `checkpointCriterion` and `separatingBudget` use one list of continuation costs for both schedules. Pieri’s `weakSimplicity` calculation in [Averaging](Averaging.lean) assumes an allocation ratio. Savings do not determine how machines will be used.
- The finite Garriga–Vilenkin models `repeatedPast`, `somePastRecurs`, `uniqueFirstPast` and `divergentContinuations` separate label collision, recurrence of some label, recurrence of a designated label and diversity under an extra uniqueness assumption. They establish no cosmological independence or infinite spatial extent.
- [Islands](Islands.lean) proves `islandFactorization` and `islandEvolution` on the full product. `diagonalBlindSpot` shows how correlated inputs can mask a wire. `insufficientCheckpoint` rejects deterministic replay from a label with distinct futures. A locally evolving lattice can have wires everywhere.
- Bibeau-Delisle and Brassard’s finite hierarchy in `recursiveBound` assumes a common population ratio. `efficiencyBound` models environmental load. [Selection](Selection.lean) permits off-diagonal reproduction through `offspring`. Its `equalFertilitySwitch` already cautions against predicting type composition from total output. Wolpert’s stronger questions about universal simulation remain outside this model.

## One state, multiple records

[Wallace, chapter 2](https://academic.oup.com/book/25622/chapter-abstract/193004385) supplies the interpretive premise. Only the publisher’s chapter synopsis was used here. On this reading, a measurement interaction correlates alternatives with distinct apparatus and environmental states. For example, linear evolution can take a superposition with a ready apparatus to

    a |0⟩ |A₀⟩ |E₀⟩ + b |1⟩ |A₁⟩ |E₁⟩.

For a local measurement ignoring the environment the off-diagonal coefficient carries the factor ⟨E₁|E₀⟩. Scattering can distribute distinguishing information through many fragments. When overlaps are tiny, the alternatives evolve approximately autonomously for observables that cannot coherently manipulate those records. Persistence also requires later interactions to preserve the information. Relative phases between alternatives remain relevant to sufficiently controlled recombination. There is no unique integer branch count in this argument.

- [Touil et al., theorem around Eq. 11](https://arxiv.org/pdf/2208.05497) start with a pure system–fragment–remainder state. Small discord measured on the fragment and mutual information near the system entropy yield high squared overlap with a branching state. This conditional structure theorem does not imply that arbitrary dynamics produce the required correlations. A low-entanglement conditional branch need not mean low global rank throughout time.
- [Blume-Kohout and Zurek](https://arxiv.org/abs/quant-ph/0505031) compare generic and singly branching ensembles. Many fragments revealing one stable label can improve accessibility without increasing the number of outcomes. [Gell-Mann and Hartle](https://arxiv.org/abs/gr-qc/9509054) impose restrictions on future alternatives and generalized records to retain a past. In the histories formalism the real part of the cross term controls additivity for a pair of alternatives. Approximate medium decoherence suppresses the whole off-diagonal element. A diagonal reduced state at one instant does not settle every later history question.
- [Vidal, Eq. 4, Lemmas 1–2, Theorem 1](https://arxiv.org/pdf/quant-ph/0301063) gives a sufficient classical simulation regime. In the chain representation, about (2χ² + χ)n parameters and order χ³ arithmetic per neighboring two-site update depend on the rank bound along the evolution. Gate count, chosen ordering, precision and update costs matter. This is no general lower bound or a cost estimate for implementing the quantum dynamics we observe.
- [Arrighi and Dowek, §§2 onward](https://arxiv.org/pdf/1102.1612) connect bounded propagation with other postulates including uniformity, bounded local information, quiescence and restrictions on coefficients. Our causal cone uses one premise in a deterministic model. No conclusion about efficient computability follows from it alone.

### What Lean checks

These are our finite abstractions, counterexamples and syntheses. None proves Everett, the discord theorem, the emergence of a preferred basis, a general no-cloning result or the classical simulability of quantum mechanics.

| Declarations | Result and scope |
|---|---|
| `reversibleSplitter`, `phaseWitness` | A rational orthogonal reflection preserves squared norm and undoes itself. After a relative sign change, identical intermediate intensities give final second amplitudes 0 and 24/25. A discarded sign can matter even in a two-mode experiment. |
| `signObstruction` | Changing one sign of an all-ones 2×2 table obstructs product form via a nonzero minor. The coefficient support, even with entry magnitudes, misses this change. |
| `productRecordCriterion` | Assuming real nonzero contributions and product conditional records, the cross term vanishes exactly when a fragment overlap vanishes. With complex phases its real part could vanish for other reasons. Correlated fragments need no such factorization. |
| `residualInterference` | For m product fragments with each squared overlap ≤ q, the squared cross term is at most (2ab)² qᵐ. Taking q = 1/4 and m = 10 gives at most 1/1,024 of the original magnitude. No monotone suppression is claimed under later joint operations. |
| `survivingRecord`, `fragmentCapacity` | One surviving exact decoder distinguishes global states even if visible components agree. A fragment reading all N labels needs at least N symbols by `repeatedPast`. This is a zero-error alphabet bound. |
| `propagationCone`, `shiftBoundary`, `recordFront` | On a half-line, a radius-r rule applied n times depends only on inputs within nr. A left shift attains the speed limit. A bit initially differing at only one site cannot be locally decoded outside the cone. |
| `redundancyFront` | Combine `recordFront` and `repeatedPast`. At most nr + 1 distinct single sites can each recover an endpoint bit. This counts sites, including the source. A preexisting broadcast violates the preparation assumption. No arbitrary quantum state is copied. |
| `spatialDiversityLimit` | `repeatedPast` plus `islandEvolution` yields a single pair of regions agreeing at all finite times if complete local seeds are fewer than regions under isolated common deterministic dynamics. No comparable inference follows from coarse agreement. |
| `archivedExpansion` | `fragmentCapacity` and `checkpointBudget` give a necessary and sufficient test. With N ≥ 1 alternatives and k extra jobs of cost C, need at least N archive symbols and O + kC ≤ (N−1)P. The decoder is unrestricted and I/O is included in O. |
| `generationBudget` | For a fixed nonnegative two-type matrix K and cost column c, Kc ≤ c componentwise iff all nonnegative initial mixtures stay within starting capacity at every finite generation. Necessity tests pure parents at one step. Sufficiency iterates the linear bound using `offspring` and `evolve`. Use positive costs physically. |

## Compare the architectures on the same task

Specify an initial state, allowed perturbations, a horizon, an acceptable error and a readout. A task that needs all final labels is harder in a different way from a task that asks only for one local observable.

| Architecture | What may be shared | Constraint on evolution | What can be read |
|---|---|---|---|
| Independent classical runs | Program and laws | N(P+F) work for equal prefix P and continuation F. Parallel hardware may reduce elapsed time. | Separate outputs if stored and routed |
| Checkpoint forks | Exact prefix state | P+NF+O work. Coarse checkpoints can lose hidden inputs. | An operator may compare branches with paid storage and communication |
| Local distributed computation | Uniform update rule and some common input | Boundary signals travel through a finite cone. Isolated identical seeds can waste trials. | A local agent sees only accessible records |
| Unitary evolution | One global state with correlated alternatives | Phase and entanglement constrain a faithful representation. Decohered alternatives need no explicit classical fork operation. | Separate local records can agree. Coherent recombination differs from collecting classical outcome files. |

A short program for an n-site shift can require n explicit writes per round in a materialized array, while an indexed representation may defer the work. A product of n equal superpositions has 2ⁿ nonzero basis coefficients and an elementary product description. That support is basis dependent. Neither example counts persistent worlds. Keep law and initial-data description, evolving state storage, cumulative operations, distinguishable histories and local access separate.

Spatial variation, historical alternatives and artificial simulations can coexist. A spatial civilization can run checkpoint experiments in a quantum world. They compete only under a shared constraint and objective. A spatial ensemble can sample different initial conditions. Reused histories efficiently vary late interventions but can miss every trajectory requiring a different early event. Identical isolated starts produce no new deterministic local trajectories. A coherent experiment can exploit interference for a joint observable that classical independent paths fail to reproduce. These are distinct failure modes for claims of universal substitution.

## Constraints on reproduction and cosmic silence

With a four-unit parent and one-unit child, four children can replace the parent within concurrent capacity. If ancestors remain active, that same production needs extra capacity. With positive minimum cost and a closed fixed budget the number of simultaneous units is bounded by budget divided by minimum cost. This last interpretation is an elementary corollary, outside the Lean statement. A child count says nothing about complexity or useful diversity until we specify a distinguishable outcome, fidelity, duration and communication requirement. A larger transition coefficient may just produce redundant states.

For an objective like covering possible evolutionary endpoints, historical variation could replace some sites if the relevant perturbations are available, results are recoverable by whoever needs them, and meeting the objective reduces the marginal value of expansion. An external experimenter with a checkpoint archive could satisfy those conditions. A goal of merely realizing outcomes could dispense with readout but would still need a reason to suppress spatial expansion. An inhabitant seeking energy or another star cannot generally obtain it from a decohered alternative.

A Fermi explanation additionally needs the tradeoff to operate across nearly all potential expansionists, persist over astronomical times and suppress detectable signals, artifacts and waste heat in our region. More branching might equally include more expansionist trajectories. [Carroll-Nellenback et al.](https://arxiv.org/abs/1902.04450) provide a competing spatial account with stellar motion and finite settlement lifetimes. Lack of a local visit does not amount to an absence of technosignatures. A useful comparison would predict occupancy, remnant ages and emission signatures under matched source populations and survey coverage. No measured substitution rate or unique signal of design has been identified.

## Earlier outline for the branching essays

1. **Where is the fork instruction?** Follow an apparatus interaction into the environment. Use the relative-sign experiment to show what a classical tree drops.
2. **How far has the news travelled?** Compare record redundancy with diversity. Start from the eleven possible readers after ten radius-one steps.
3. **A short law can describe a costly world.** Compare a shift, two sign tables and Vidal’s evolving rank bound. Separate representation from execution.
4. **A thousand islands, one experiment.** Pair identical isolated seeds with the insufficiency of coarse checkpoints. Ask what variation a trial actually introduces.
5. **What can a saved past buy?** Price a replay archive and new jobs, then test whether their children can fit in the same capacity.
6. **Would a branching galaxy be quiet?** Contrast a readout objective with mere realization, resource gathering and partial settlement. End with the missing empirical discriminator.

### Open model comparison

Compare genuinely separate fragments with many correlated readouts of one noisy record. Start with two conditional states of a single record, append blank registers and apply the same reversible copying circuit to both states. The joint inner product should stay fixed even as the number of readable locations grows. Contrast that prediction with the product bound in `residualInterference`. A useful extension must specify the allowed later operations, since coherent erasure can invalidate an earlier local approximation. Defer full Hilbert-space, entropy and cosmological limit arguments.
