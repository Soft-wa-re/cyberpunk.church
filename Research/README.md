# Computational cosmology research notes

Start with [Multiplicity](Multiplicity.lean), then [Simulation](Simulation.lean) and [Averaging](Averaging.lean). [Histories](Histories.lean) is independent. All declarations below are in `Research`. Run `lake build` from the repository root. [Map](Map.lean) records the arguments and citations. The notes below review how the proofs correspond to the sources. Graph edges remain editorial.

The two questions start from different inputs. For construction, specify the resources and dynamics of the builder and the fidelity needed in the descendant world. For origins, specify the observations available to inhabitants, rival accounts that predict them, and any observer-selection rule. [Simulation Is a Relationship](../_posts/2026-08-19-simulation-is-a-relationship.md) gives the shared vocabulary.

## Inference from inside a world

[What can a civilization infer about the architecture of its own reality from inside it?](Identifiability.md) compares an isolated line with a relay, characterizes exact endpoint checkpoints, and distinguishes inference about effective dynamics from inference about upstream implementation. [Identifiability.lean](Identifiability.lean) reuses the existing locality and label-factorization results.

## Current architectural research

[The Creators and the Created](EverettianSimulation.md) connects operational fidelity, the thousand-brain workload, gravitational constraints, and observer-history measure to the adaptive checkpoint model.

[The Branching Universe](BranchingUniverse.md) reviews the physics, maps four architectures, and documents the original results in [Architecture](Architecture.lean). The Everettian note above frames a joint test of checkpoint accuracy and feedback under restricted access. The product-record and residual-interference results give a separate way to test how correlations affect a coarse model.

## Reading the mathematics

`share part total` is rational division. Use positive totals and parts between zero and the total for population shares. For a probability interpretation, specify the sampled unit, reference class, selection weights and evidence. Running a computation twice, instantiating two conscious observers and doubling probability mass are three separate claims. The proofs establish none of those identifications.

`shareComparison` reduces comparisons of s/(s+b) and t/(t+c) to comparing sc and tb for positive denominators. Our `differentialReplication` uses it to show that the first of two positive masses gains share exactly when its positive multiplier exceeds the other's. Equal factors recover the situation of `uniformReplication`. `shareEquality` gives the corresponding test for unchanged shares. Independence is sufficient for neutrality under direct reweighting, while a fixed event only requires equal effective multipliers for the class and its complement. The article guide below includes replication after conditioning on an observation.

## Source-fidelity review and declaration index

Page references use the linked author copies. Equation numbers use the indicated versions. A theorem name below means the Lean statement has been proved. Scope qualifications are part of the translation.

### Civilizations and people

1. Nick Bostrom, [Are You Living in a Computer Simulation?](https://simulation-argument.com/simulation.pdf), *The Philosophical Quarterly* 53(211), 243–255 (2003), §IV. In `originalFraction`, p is the fraction reaching posthumanity and runs averages over those civilizations, including zeros. Substituting interested fraction times conditional mean for runs gives the paper's second expression if uninterested civilizations run none. `originalCancellation` uses `uniformReplication` to cancel the same positive H on both sides. The algebra is valid. Applying the same H to both groups needs justification. The indifference step in §V is a separate philosophical premise.
2. Nick Bostrom and Marcin Kulczycki, [A Patch for the Simulation Argument](https://www.simulation-argument.com/patch.pdf), *Analysis* 71(1), 54–61 (2011), [DOI](https://doi.org/10.1093/analys/anq107). Page 2 gives the counterexample. A nonproducer has 3X people and a producer has X before running N full copies. `patchCounterexample` proves that NX/(NX+4X) is strictly below the old estimate N/(N+2) for every positive N, X and common H. This is the authors' example, generalized to rational weights.

The first patch (appendix pp. 5–7) counts s heavy producers and n others with mean ancestral sizes Hs and Hn. `patchLowerBound` uses S ≥ N s Hs and actual source population n Hn + s Hs. `patchThreshold` proves that for N > 9,900 and 1,000,000 Hn ≤ N Hs a simulated share below 99% forces n > 10,000 s. The appendix formula depends on N. A fixed million-fold allowance from the prose needs a sufficiently large N. `patchWitness` checks consistent low-share inputs.

`patchedDisjunction` splits n into a failures and b posthuman light producers. Either at most 1% reach posthumanity, at most 1% of those reaching it run at least N copies, or at least 99% of people are simulated. The first two ratios are cross multiplied, with s positive. Counts are finite rational aggregates, so the result covers integer counts with rational means. The lower bound on S assumes faithful copies. For the second patch (pp. 3–5), see the finite matching model below. The no-defeater premise remains external.

### Changing the sampling unit

3. David Kipping, [A Bayesian Approach to the Simulation Argument](https://arxiv.org/abs/2008.12254v1), [Universe 6(8), 109 (2020)](https://doi.org/10.3390/universe6080109), eqs. 2, 13–22. Under existence evidence alone (CES), both likelihoods are one. `equalPosterior` normalizes equal positive prior masses with equal positive likelihoods using uniform replication. `averagedShare w s b` implements the simulated component of the two-model mixture. The model with no simulated realities contributes zero. For probability use 0 ≤ w ≤ 1.

With N equal-weight simulated realities and one unsimulated root in Kipping’s model, `kippingBase` proves eq. 22 as the complement of that mixture at w = 1/2. `averageCeiling` gives a strict bound below any fixed positive w with positive base mass. `kippingGrowth` proves strict growth below half for increasing finite N. No limiting theorem or nulliparity update is claimed. Equal prior odds are a choice. `equalWeightBridge` reuses Bostrom's cancellation to identify the same algebra when N = p × runs. A mean per civilization can be fractional and need not count Kipping's realities. Our `averagedCounterexample` reuses the 2011 counterexample to prove that positive fixed weighting preserves the overestimate. Recomputing model weights from new evidence is a different question.

4. Alexandre Bibeau-Delisle and Gilles Brassard, [Probability and consequences of living inside a computer simulation](https://arxiv.org/abs/2008.09275v1) (2020 preprint), [Proc. R. Soc. A 477, 20200658 (2021)](https://doi.org/10.1098/rspa.2020.0658), preprint eqs. 11–15. `descendants` unrolls rB + … + r^d B using a constant adjacent-level population ratio r and positive starting population B. `recursiveBound` proves the simulated fraction is strictly below r by induction at every finite depth. It works for all positive rational r, though the bound is informative for r < 1. At r = 0 the strict inequality fails. We do not need the infinite-series comparison or derive r from hardware. Our `recursiveAverage` applies that proof inside a Kipping-style two-model mixture, giving a strict wr ceiling at positive w. This changes Kipping's sampling unit to population mass.

   Equations 9, 11 and 16 add a physical premise. Write L = fCiv × fDed × RCal, C = CEnv and e = fEff. For positive L and e with C ≥ L, `efficiencyBound` proves 0 < Le/(1+C) < e. Our `averagedEfficiency` composes this with `recursiveAverage` to bound the simulated mixture below we. Setting w = 1 recovers the one-model ceiling. The algebra does not imply that e is below half. Example consistent inputs are L = C = 1, e = w = 1/2 and base = 1, giving r = 1/4.

5. Lorenzo Pieri, [The Simplicity Assumption and Some Implications of the Simulation Argument for our Civilization](https://philpapers.org/archive/PIETSA-6.pdf), manuscript dated 15 May 2021, §2 eqs. 2, 4–5. `weakSimplicity` reuses uniform replication by the reciprocal total. Given n times as many cheap runs as expensive runs and positive expensive count and total, normalized shares have ratio n. This verifies the normalization step only. The cost-to-frequency law is a heuristic assumption. The strong model would require an allocation distribution and partition asymptotics.

### Work and histories

6. Eric Schwitzgebel, [Skepticism, Godzilla, and the Artificial Computerized Many-Branching You](https://schwitzsplinters.blogspot.com/2013/11/skepticism-godzilla-and-artificial.html), *The Splintered Mind*, 15 November 2013, root simulation and snapshot paragraphs. “Many-Branching Sim” names the scenario. The following cost model is ours. Both schedules take the same list of continuation costs. For N continuations of total work F, `independentCost` charges NP+F and `checkpointCost` charges P+F+O. Overhead O includes storage, copying, and scheduling. `checkpointBudget` prices additional work for N ≥ 1. `checkpointCriterion` gives strict savings iff O < (N−1)P with natural subtraction. `separatingBudget` identifies when a budget admits only checkpointing. Latency, identity and subjective measure remain open.

7. Jaume Garriga and Alexander Vilenkin, [Many worlds in one](https://arxiv.org/abs/gr-qc/0102010v2), [Phys. Rev. D 64, 043511 (2001)](https://doi.org/10.1103/PhysRevD.64.043511), §§II–IV. `repeatedPast` proves a finite pigeonhole result for distinct region indices with fewer coarse labels. Our `divergentContinuations` additionally assumes distinct complete pairs to force a future difference. For a countable sequence, `somePastRecurs` gives arbitrarily late occurrences of some label. Our `uniqueFirstPast` shows the designated first label can occur only once. These results isolate a gap between counting and typicality. They do not refute a cosmology with stronger premises. Recurrence of each allowed history needs support and sampling conditions such as independent draws with a common positive probability, plus an almost-sure argument. Spatial duplication provides no computer checkpoint by itself.

8. David H. Wolpert, [What computer science has to say about the simulation hypothesis](https://doi.org/10.1088/2632-072X/ae1e50), *J. Phys. Complex.* 6, 045010 (2025). The revised [arXiv:2404.16050v5](https://arxiv.org/abs/2404.16050v5) (19 March 2026) is titled *Implications of computer science theory for the simulation hypothesis*. Reviewed the simulation and self-simulation program, especially §4 and Appendix B. Deferred. Encoding, universal evaluation, a recursion theorem and explicit physical Church–Turing assumptions must precede any claim about self-simulation. Our checkpoint calculation presupposes an executable history.

### Prior formalization search

Searched the public web and GitHub-indexed results by author, title, simulation hypothesis, Lean 4 and formalization, and inspected the pinned Init/Std API for finite counting and rational cancellation. An adjacent [Lean project](https://recognitionphysics.org/encyclopedia/information-simulation-hypothesis-structure-simulation-implies-church-turing/) discusses Church–Turing implications. No exact translation of the results above surfaced. This search cannot establish priority. “Our” identifies modeling or proof choices here.

## Proofs across the book

[Can a Solar System Simulate a Planet?](../_posts/2026-12-24-can-a-solar-system-simulate-a-planet.md) uses [SolarCompute](SolarCompute.lean) to compare a capped millennium projection, classical and quantum state budgets, and checkpointing against independent physical trials. The workload and efficiency figures are scenario inputs.

The [book outline](../outline.md) gives the chapter sequence. Several chapters share results from the views in [Cosmology](Cosmology.lean). Read the graph for attribution and the declarations for exact hypotheses.

- **Who Counts as a Witness?** and **When Evidence Beats Multiplicity** use [Evidence](Evidence.lean). For Bostrom and Kulczycki’s second patch, `matchingHistoryBound` reuses `patchLowerBound` on matching subpopulations. Interpret f as an occurrence fraction and assume faithful replay of the chosen evidence. `matchingMajority` gives a sufficient threshold. `finerEvidenceWitness` changes 2/3 to 1/6 when finer matches vary. `conditionalShare` rejects impossible observations. `replicationAfterEvidence` reuses differential replication. `posteriorCeiling` applies the averaging bound after updating model weights, with supplied likelihoods. The witness changes 3/8 to 3/5. No likelihood is inferred from headcounts alone.
- **How Many Times Did Yesterday Happen?**, **The Price of Another World** and **Can Observer Measure Survive Optimization?** use [Branching](Branching.lean). `cheaperButDisputed` uses the checkpoint cost model and budget separation from Histories. `sharingConflict` equates any positive number of independent pasts with one under sharing and future independence. `pathCharacterization` forces path mass given sharing and normalized copies. `mergeOrDuplicate` assumes disjoint represented positions. `positionAmbiguity` explains why executions and paths cannot identify them.
- **The Island Universe** and **The Price of Another World** use [Islands](Islands.lean). `islandFactorization` tests local dependence on a full product, `islandEvolution` iterates it, and `diagonalBlindSpot` shows why correlated observations are insufficient. `islandFactorization` and `insufficientCheckpoint` both use `labelFactorization`. The latter obtains conflicting outputs from `divergentContinuations`. These are deterministic finite-time statements without a physical isolation or cosmological recurrence claim.
- **The Reproductive Advantage of Physical Laws** uses [Selection](Selection.lean). `selectionCriterion` compares two types under a fixed offspring matrix. `diagonalSelection` reduces to differential replication. `equalFertilitySwitch` isolates conversion, and `threeGenerations` and `crossoverThreshold` check one example. The matrix is hypothetical.

### Matching histories and finer evidence

Let *P* be the number of producer histories, *f* the fraction containing a match, and *A* the average matching weight among those that contain any. Let *Q* other matching histories average *C* matching weight each. With *PfA* positive and at least *N* faithful copies per producer, the original matching weight is *PfA + QC* and the replayed weight is at least *NPfA*. A strict replay majority follows if *(N − 1)PfA > QC*. The condition is necessary too if the replayed weight equals its lower bound. Extra copies may give a majority even if that lower bound falls short.

For starting simulated and original weights *S* and *B*, and fractions *x* and *y* that match a finer observation, the new simulated share is *Sx / (Sx + By)* when the denominator is positive. The example checked in `selectionWitness` starts with a trillion simulated observers and a billion originals. Keeping one in ten thousand of the simulated group and every original leaves one simulated observer in eleven. The groups tie at one in a thousand, and the simulated group still leads at one in a hundred.

### Reproductive depth and work

For one kind of world, write `R_sim` for the direct descendant observer weight divided by the parent observer weight, with positive parent weight. Use the same rule for counting lives at both levels. For several types, `K_ij` is the expected weight of direct descendants of type `j` per unit of parent weight of type `i`. With a fixed linear reproduction rule and a row vector `m_n` of weights in generation `n`, the next vector is `m_(n+1) = m_n K`. These weights track observers rather than runs, running instances, or operations. [When Worlds Make Worlds](../_posts/2026-08-20-when-worlds-make-worlds.md)

For a finite stationary reproduction matrix *K*, the full series *I + K + K² + …* converges when the spectral radius is below one, and diverges at or above one. For a particular starting population, restrict the nonnegative matrix to the world types reachable from that population. An accessible reproductive mode at or above one prevents the undiscounted descendant mass from converging. A cutoff or a different weighting rule changes that census. The book's Lean proofs cover finite generations and finite-depth bounds.

A machine can host one generation at a time using the same capacity, while each generation adds to the cumulative work. If the first generation spends ten work units and the next spends at most four fifths as much at each step, the total through any finite depth stays below fifty units. In the two-type model, strict slack in the cross-type budget lets us choose positive rational weights with a common contraction factor. A capacity weight becomes a work weight only after accounting for the duration and resource use of each generation.

### Which hosts supply the worlds?

[How Would We Keep Score?](../how-would-we-keep-score.md) asks a different question from which laws gain share in [Selection](Selection.lean). Retain the parent label when counting descendants. The following is a finite sensitivity calculation, with illustrative inputs only. It uses the existing arithmetic of shares and offspring. The cost and choice assumptions are additional modeling choices, not Lean results or measurements.

**Fix a service before comparing costs.** For target *j*, specify a preparation, elapsed time on the target clock, allowed interventions, records and tolerance. A terminal sample, an interactive history and a conscious life are three different specifications. Even for a finite grid, require one encoding and decoding rule for all allowed inputs, and charge for preparation and readout. Otherwise the decoder could do the whole simulation. Compare finite families up to a stated equivalence (for example relabeling cells and states), and check sensitivity to the size cutoff and weighting. No uniform distribution over all mathematics follows.

For each host *i*, compare ways of providing that service. Count host clock ticks, peak storage, traffic across bottlenecks, energy and entropy disposal where applicable, each against a local allowance. [Lloyd](https://arxiv.org/pdf/quant-ph/9908043) discusses limits under our laws. [Cubitt, Montanaro and Piddock](https://arxiv.org/pdf/1701.05182#page=9) distinguish system size and energy overhead for specific quantum simulations. In the complete interaction graph example, the construction uses polynomial overhead in system size but exponential overhead in energy scale. An exponential overhead in a construction is not a lower bound on all implementations. A complexity class gives no price for a finite job.

In the simplest additive model let *cᵢⱼ* be the fraction of a specified host budget needed for one target run. Compare costs within a row. Across rows compare target completions under stated endowments and deadlines, or the change relative to a common benchmark task on each host. The former includes wealth, the latter depends on the benchmark. If time, memory and work trade off, keep the feasible combinations of runs instead of a single price. For shared work, price the schedule jointly. An infeasible target has zero capacity.

**From costs to births.** With probability *pᵢ* intelligence arises, and conditional on that, with probability *qᵢ* it builds. Among builders let *sᵢⱼ* be the share of the budget used on *j*, summing to at most one. With divisible, constant costs, expected completed runs per initial world are

    Fᵢⱼ = pᵢ qᵢ E[sᵢⱼ / cᵢⱼ | builds, i].

Use zero for nonbuilders, round down within each realized plan for indivisible runs, and include the cost of failed attempts. Keep correlated inputs together. If *nᵢ* worlds start, sum *nᵢ Fᵢⱼ* across a row for a producer's contribution or down a column for a target's abundance. To count inhabited runs require an inhabitant. To count experience weight each run by its contribution before taking expectations. An empty forecast can cost as much as a lived one.

In the article, these are capacities of independently endowed civilizations. The rows cannot be reused as capacity exchange rates between active programs on a single machine.

If parent weight per world is fixed at *wᵢ > 0* and every child of type *j* carries fixed weight *wⱼ*, the existing kernel is *Kᵢⱼ = Fᵢⱼ wⱼ / wᵢ*. With variable yields use expected total child weight per specified unit of parent weight. Counts cannot in general be recovered from that kernel. A parent with zero observer weight that can still give rise to inhabited worlds needs separate world counts or a source term. If the host, remaining budget or policy changes future production, include it in the type or abandon stationary iteration.

**When does a minority dominate?** With initial share *f* strictly between zero and one and positive mean outputs *a, b* including nonbuilders, its share of expected output exceeds half exactly when *a/b > (1−f)/f*. This is the two-class comparison in [Multiplicity](Multiplicity.lean). For fixed output bounds, the lead survives every permitted choice if the lower bound on *fa* exceeds the upper bound on *(1−f)b*. If total production vanishes the share is undefined. Count comparable target completions, not a fraction of all operations performed across unlike physics.

- One A and 99 Bs, each B producing one B. A builds 1,000 Bs with probability *q* and otherwise none. Its expected output leads for *q > 99/1000*. At *q = 1/10*, its share of expected totals is 100/199, its expected share in a single census is 100/1099, and its chance of leading is 1/10. A tenfold reduction in either emergence or willingness can use up almost the entire advantage. If each B made by A supplies half as much observer-time, the expected comparison becomes 50 to 99.
- Vary the target while holding the hosts fixed. A can deliver 10 A runs or 1,000 B runs per budget. Each B can deliver one of either. All build. With fraction *x* of A's budget going to B, A supplies *10 + 990x* runs against 99. The winner changes at *x = 89/990*. Even an advantage for every target fails to determine who supplies most worlds.
- Give the two root groups separate rows and apply [offspring](Selection.lean) twice. If A makes 1,000 Bs and each B makes one A, the first generation favors the A lineage 1,000 to 99. The second favors the B lineage 99,000 to 1,000. Each two-step cycle multiplies both starting rows by 1,000. The lead alternates indefinitely in this unconstrained model. Under fixed positive capacity prices with parents replaced, [mutualReproductionBudget](ReproductionBudget.lean) requires the two cross rates to have product at most one when direct rates vanish. The example fails. Independently endowed daughters would require a physical account of their resources. Reusing capacity also leaves [cumulative work](CumulativeBudget.lean) to pay.

**Concentration and the cutoff.** Rank 10,000 hosts by hypothetical productivity. Sum the first 100 outputs and divide by the sum of all outputs. A finite rank curve illustrates sensitivity to extreme producers without assuming a probability law for actual universes. For background see [Newman on power laws and rank](https://arxiv.org/abs/cond-mat/0412004).

    from math import fsum
    for s in (0.5, 1, 1.5):
        for cap in (1000, 1):
            y = [min(cap, 1000 / r**s) for r in range(1, 10001)]
            print(s, cap, fsum(y[:100]) / fsum(y))

The top one percent supply 9.36%, 53.00% and 93.08% respectively. Cap each producer at one unit of expected output and those shares fall to 1.00%, 3.03% and 35.78%. Even the steepest example loses its majority. The cap could represent a common limit on access to a necessary input. A tail fitted to computing capacity alone says little if the most capable hosts rarely build.

### Two world types and capacity

[The Reproductive Advantage of Physical Laws](../_posts/2026-12-23-the-reproductive-advantage-of-physical-laws.md) starts with an example at equal fertility. This example uses [Selection](Selection.lean) for the crossover and [ReproductionBudget](ReproductionBudget.lean) for capacity accounting.

Each row gives expected descendant mass per unit of parent mass.

| Parent | A children | B children |
|---|---:|---:|
| A | 0.8 | 0.1 |
| B | 0.2 | 3.0 |

With current masses *a* and *b*, the next masses are

    A′ = 0.8a + 0.2b
    B′ = 0.1a + 3.0b

B leads in the next generation exactly when **a < 4b**. Starting from 100 units of A and one of B, we can watch the crossing.

| Generation | A | B |
|---|---:|---:|
| 0 | 100 | 1 |
| 1 | 80.2 | 13 |
| 2 | 66.76 | 47.02 |
| 3 | 62.812 | 147.736 |

B gains share well before it takes the lead. The general share criterion compares B’s next share with its current share. The threshold above compares B’s next mass with A’s next mass.

#### Can the children fit?

For a capacity calculation, take the same coefficients as a separate example mapping active units to active units. Price one active A unit at four and one B unit at one. A parent of type B would need 0.2 × 4 + 3 = 3.8 units for output where it had one before. Its row fails the per-parent budget test.

For a fixed nonnegative matrix, checking both pure parent types is necessary and sufficient to bound every generation by its starting capacity for every mixture. This assumes parents release their capacity. With expected active counts the bound is on expected demand. Applying it to observer-history weights requires a justified cost per unit of that measure. [Architecture.lean](Architecture.lean) · [Proof of the finite generation bound](https://cyberpunk.church/the-reproductive-advantage-of-physical-laws/#Research.generationBudget)

#### Can any capacity weights work?

Give each type 0.8 same-type children per parent. Let A produce 0.1 B children and B produce 0.5 A children. Each type replaces less than one unit of itself. Could a suitable choice of costs keep the combined process within a fixed budget?

Write *u* for the cost of an active A unit and *v* for the cost of an active B unit. An A parent reserves 0.8 × *u* for its own type, so 0.1 × *v* must fit in the remaining 0.2 × *u*. This requires *v* to cost at most twice *u*. A B parent has 0.2 × *v* left to pay for 0.5 × *u*, so *v* must cost at least two and a half times *u*. No positive costs satisfy both demands. Reduce the B-to-A coefficient to 0.4 and the two bounds meet at *v* = 2 × *u*.

For two types that each produce the other, both direct coefficients must be below one, and the product of the two cross-type coefficients must fit within the product of the two remaining fractions. This tests whether **any** positive linear capacity accounting can work. If a weighting exists, a physical application still needs the actual costs to satisfy the test. If none exists, changing the relative price of the two types cannot make the assumed reproduction schedule feasible for every starting mixture. [Existence of positive weights](https://cyberpunk.church/the-reproductive-advantage-of-physical-laws/#Research.mutualReproductionBudget) · [Composition with the generation bound](https://cyberpunk.church/the-reproductive-advantage-of-physical-laws/#Research.mutualGenerationBudget)

At the boundary, even a one-way flow can matter. If both types exactly replace themselves and A also produces any B, the A budget already goes entirely to A replacement. Each generation creates an additional B burden. The matrix is triangular with unit diagonal, so its spectral radius is one, yet its powers grow in the off-diagonal entry. A spectral radius of one can also describe a process with constant capacity, such as exact replacement with no cross-type flow. The difference is whether one persistent type keeps feeding another. [One-way budget counterexample](https://cyberpunk.church/the-reproductive-advantage-of-physical-laws/#Research.oneWayCriticalBudget) · [Exact finite growth](https://cyberpunk.church/the-reproductive-advantage-of-physical-laws/#Research.oneWayCriticalGrowth)

### Counting a repeating record

The [unpublished recurrence draft](FiniteReversibleRecurrence.md) shows why a finite reversible world returns to its starting state. Suppose a census gives one ticket to each time step and a visible result matches our evidence on two steps of a five-step cycle. Counting 1,000 complete cycles gives 2,000 matches among 5,000 tickets. Only the last partial cycle can shift the fraction away from the cycle average.

With report weights between zero and one and a period of *P* steps, the deviation from the cycle average after *T* steps is less than *P/T* for positive *T*. Full cycles contribute their exact average. The partial cycle has fewer than *P* steps and contributes at most one unit per step. This gives a stable frequency with equal step weights and a fixed matching rule. A census of distinct histories, unequal experienced durations, or clock-dependent eligibility needs a separate sampling rule. [PeriodicCensus.lean](PeriodicCensus.lean) · [Checked finite readout census](https://cyberpunk.church/where-does-erased-information-go/#Research.finiteReadoutCensus)

## Foundations and the branching result

[What Receives Measure?](../_posts/2026-08-17-what-receives-measure.md) distinguishes census at a time, accumulated experience over an interval and temporally connected histories. Two different states need not be two histories. [Simulation Is a Relationship](../_posts/2026-08-19-simulation-is-a-relationship.md) makes implementation a relation, without an implied multiplier. In [Branching](Branching.lean), `sharingConflict` uses one natural-valued function of executions and delivered paths throughout. Its two equalities also conflict with strict copy sensitivity regardless of the scale used. They say nothing about whether a hardware merge preserves weighted histories. The graph's logical positions remain a hypothesis.

[More Copies](../_posts/2026-08-16-more-copies-are-not-more-probability.md) weights a history by μ(H) times its evidence likelihood. `prefixRefinement` tests the unnormalized sum for every finite group and every old likelihood. Sufficiency distributes each prefix likelihood across its child weights. Necessity uses singleton groups with likelihood one. Rational arithmetic includes signed inputs algebraically. The measure interpretation requires nonnegative weights, likelihoods in [0,1] and disjoint exhaustive alternatives including termination where applicable. Labels, the partition and weights are supplied. No personal identity or existence of a probability measure on infinite paths is proved.

`shareEquality` reuses `shareComparison` in both directions. With positive starting masses a,b and positive final total, a new pair x,y preserves the share iff xb = ay. `fixedReferenceRefinement` applies this with y = b. [Differential Multiplicity](../_posts/2026-08-21-the-differential-multiplicity-principle.md) concerns relative changes. Equal scaling can conceal absolute growth.

For [continued coherence](../_posts/2026-08-18-continued-coherence-and-the-snapshot-problem.md), let `E<=t` stand for the observations through time `t`, and let `E(t+1)` be the next interval of orderly experience. Apply `evidenceDirection` to the current masses and the two conditional likelihoods of `E(t+1)` given `E<=t` under the same observation and selection protocol. Higher likelihood favors that model given a defined update. If both models assign positive likelihood to the full observed sequence, their successive conditional likelihood ratios multiply. Each update uses all evidence so far, so independence across days is unnecessary. In a census of false-history states and continuing lives, `mu(H)` is the assigned weight of history `H`. How that weight depends on duration, implementation, or causal continuity remains open.

For a numerical quantity *F*, direct reweighting by a nonnegative multiplier *M* of positive mean under *q* preserves the mean of *F* exactly when `Cov_q(M, F) = 0`. It preserves the full distribution of *F* exactly when the conditional mean of *M* is the same at every supported value of *F*.

## Research priorities

The [research checkpoint](../otherQuestions.md) consolidates the unresolved questions and the order in which to revisit them. The proof and source guides above record the technical baseline.

## Verification and maintenance

The default Lake target imports all proof modules through `Main.lean`. The compiler checks proofs independently of graph validation. For a transitive trust check, put `import Research.Map` and a line such as `#print axioms Research.averagedEfficiency` in a temporary Lean file and run `lake env lean path/to/file.lean`. The automated audit checks all project declarations, including unmapped results. Its dependency allowlist consists of `propext`, `Classical.choice` and `Quot.sound`. No project axioms, proof placeholders or native decision oracles were used.

For nonvacuity, the first patch includes a checked witness. Other domains include two unit masses with multipliers 2 and 1, a producer and nonproducer with X = N = H = 1, equal prior masses with unit likelihood, and N = 0 and 1 realities for the growth comparison. Two runs with P = 2, F = 1 and O = 1 cost 6 independently and 5 together. Two regions with one past and different Boolean futures witness the distinct-pair premise.

The canonical graph adds [Literature](Literature.lean) to the existing lists and keeps all prior records intact. Use the `population-and-models` and `history-and-work` views for future posts. Sources attach papers directly to nodes. The existing depends-on, assumes, attacks and supports edges distinguish reuse, premises, objections and conjectural motivation. The compiler checks mathematical dependencies. Editorial node text and citation accuracy still require review.

The original literature increment added 25 proved theorems and five definitions across the mathematical modules, 18 nodes, 26 edges and two views. It reuses the rational share, moves the general comparison lemmas alongside it and replaces the direct proof import with transitive imports. No existing research was removed. No new dependencies, graph schema, ingestion scripts, generated formats or frontend code were needed. Remaining maintenance costs include manually matching theorem names in prose, preserving equation numbers across paper versions and checking model assumptions when changing sampling units.
