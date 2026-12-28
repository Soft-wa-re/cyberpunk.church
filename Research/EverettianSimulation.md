# The Creators and the Created

## Everettian histories and resource allocation

**The Creators.** What realities, intelligences, and histories could a civilization like ours bring into existence? An Earth-sized AI nursery with 1,000 detailed minds is one test workload. An ensemble forecast of another civilization, whose next signal takes decades to arrive, is another.

**The Created.** What processes could have produced the reality available to us? A candidate world could evolve without upstream implementation, have a causal ancestor, or depend on another process to realize its dynamics. Intentional design and control are further questions. The possibilities can overlap, and an implemented world could produce worlds of its own. To infer our origins from a feasible construction, specify why it would be realized and how its inhabitants’ records would compare with what competing models predict. [Simulation Is a Relationship](../_posts/2026-08-19-simulation-is-a-relationship.md)

## What it means to keep the world coarse

Interference and quantum correlations are observations a candidate origin model needs to account for. For the construction test below, assume unitary target dynamics, including the instruments, observers, and physical records. In an Everett reading, a measurement correlates physical systems with different records. Conditioning on a record describes the corresponding continuation. A simulator can aim to reproduce the joint record law seen by inhabitants under a specified class of interventions. Preserving coherent access to the full branching state is a stronger target and may require a different representation. [Branching Universe research notes](BranchingUniverse.md)

For a fixed horizon and admissible policies `Π`, compare two initial descriptions by the largest total variation distance between their transcript laws.

\[
d_{\Pi}(s,s')=\sup_{\pi\in\Pi}d_{\rm TV}
  \big(P_s(R_{1:T}\mid\pi),P_{s'}(R_{1:T}\mid\pi)\big).
\]

Here a record can be a joint readout from several observers. Each policy can choose a new probe using records received so far. A coarse implementation must approximate these joint laws with one consistent decoding scheme. If two states share a saved label and an allowed event has respective probabilities 0 and 1, the decoder's common probability has error at least 1/2 for one of the states.

**A worked quantum test.** For the Bell states (|00⟩ ± |11⟩)/√2, two Z readouts have the same joint law for both phases. In X, either observer alone still sees a fair bit. Comparing the two X records reveals the phase through their parity. A label that forgets the phase therefore works for the Z experiment and fails for joint X at uniform error below 1/2. Mixing the two joint X distributions in equal proportions attains 1/2 for that setting. [Architecture.lean](Architecture.lean) checks the Born weights for these settings and the sharp parity error. The experiment makes access to a correlation decisive. [Pollock et al. on detectable memory under quantum interventions](https://arxiv.org/abs/1801.09811)

Deferred resolution and compact evolution are separate requirements. An unresolved alternative may need its phase preserved, and evolving the state that retains those phases can be expensive. Locality can justify an approximation for a finite horizon. Restricted entanglement can justify a compact representation in some regimes. Both claims depend on the dynamics and on what inhabitants can bring into causal contact. A coarse exterior also needs enough memory to stay consistent with light, samples, and records that already entered the detailed region. [Vidal on restricted-entanglement simulation](https://arxiv.org/abs/quant-ph/0301063) · [Childs et al. on simulation of local observables](https://arxiv.org/abs/1912.08854)

Working backward is one possible way to propose a detailed state. Reversing a specified full state under a unitary gives a past state. A known observer record leaves many possible full states, with different histories and relative weights. A backward proposal followed by forward checks is useful if it reproduces the right continuation law at lower cost after validation and any reweighting. An operator who runs only selected branches changes the retained ensemble whenever selection varies across branches. [Endpoint conditioning and correction](../_posts/2026-12-23-can-you-simulate-a-world-backward.md)

## A coherent representation and the origins question

[The Architecture of Many Worlds](../_posts/2026-12-23-the-architecture-of-many-worlds.md) develops the conjecture about the scope of quantum structure. The finite representation here addresses a construction question. Given a finite stochastic transition matrix P(y|x), the map

\[
|x\rangle|0\rangle \longmapsto
|x\rangle\sum_y\sqrt{P(y|x)}|y\rangle
\]

takes the allowed input basis vectors to orthonormal vectors. Each output has unit norm by row normalization and different x retain orthogonal labels. Extend the isometry to a unitary by completing bases on the finite joint space. Measuring y in the chosen basis recovers P by the Born rule. A deterministic non-injective map is the special case that must preserve its preimage information elsewhere if it is implemented reversibly. This construction assumes complex Hilbert spaces and the Born rule. It establishes representability in a chosen basis with extra degrees of freedom. It leaves efficient circuit synthesis, local coupling, and reusable storage to be priced. [Bennett on reversible computation](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html) · [Existing reset analysis](../_posts/2026-12-23-where-does-erased-information-go.md)

A consistent tree of classical histories also exists without an interference experiment. The same transition probabilities admit different phase choices and different unitaries outside the initialized subspace. To give those choices physical meaning, specify which preparations and recombinations are actually available. For example, if coherent contributions from both routes reach the same measured outcome, amplitudes add before squaring. Replacing each alternative by a separately normalized classical run can lose the cross term. Conversely, treating every label as an extra accessible computer double counts resources unless the host can prepare, manipulate, and extract the desired joint result. In Everett, Born weights concern measurements within a dynamics; the size of an informal branch count sets no gate budget.

Locality further restricts the extension. A unitary realization on a joint space supplies no causal schedule for separated agents. In a CHSH test, classical local response tables with a shared seed win at most 3/4 under independent uniform settings. In a model that switches to joint access on a fraction q of trials independently of those settings, the total win rate p satisfies q ≥ 4p − 3. The ideal quantum score requires q ≥ √2 − 1 in this architecture. An entangled preparation can attain the score without live messaging. Host signal paths and record deadlines matter if the host substitutes live classical coordination. The bound prices the trial fraction, leaving bit, energy, and setup costs to a separate model. If all trials use local classical decoding, the difference in win probabilities alone gives a total-variation lower bound of about 0.104 on the full transcript law with uniform settings. A checkpoint can therefore satisfy local marginals while failing an explicit joint-law tolerance. [Checked CHSH bounds](Architecture.lean) · [Hensen et al.](https://www.nature.com/articles/nature15759) · [Toner and Bacon on communication cost](https://arxiv.org/abs/quant-ph/0304076)

A constructor might choose quantum dynamics to expose coherent experiments, use native quantum hardware, or satisfy a larger symmetry or composition requirement. Each is a conditional design reason. The embedding above also allows an exterior to present quantum dynamics without sharing its internal representation. Deriving quantum structure from general requirements needs stronger premises than admitting many possible histories. For example, Chiribella, D’Ariano, and Perinotti use purification together with separate operational axioms. An explanation of the quantum physics we observe would have to identify which proposed constraints exclude classical stochastic histories and recover the distinctive composition, interference, and probabilities of quantum theory. [Informational derivation of quantum theory](https://arxiv.org/abs/1011.6451)

## Feedback and a lower bound on what must be kept

The loop is **state → record → memory and confidence → chosen probe → updated state**. The step can act on the world as well as read it. For example, choosing a measurement basis changes which correlations the record exposes. A simulator that drops a distinction from a person's memory may also change the experiments they choose.

[AdaptiveCheckpoint.lean](AdaptiveCheckpoint.lean) checks exact deterministic replay for bounded policies. Its hidden-bit example isolates **which probes are available**. Repeated readouts of one bit fit a checkpoint that loses the other bit. Admitting a single hidden-bit probe breaks it. A separate selector experiment isolates **how probes are chosen**. Read the first of three bits and use it to choose which of the other two to read. This takes two adaptive probes. Every fixed pair leaves a bit unread whose value can change the answer in a suitable input. Reading all three suffices for the fixed schedule. These are query counts. A simulator that promises every possible later experiment may have to keep both candidate answers even when a particular observer only reads one.

The distinction scales. If every one of N independently variable phase signs can later be queried by its joint X parity, all 2^N sign patterns must be distinguishable by the checkpoint. Even a randomized decoder that gets every sign right with probability strictly above 1/2 for every input still needs N classical label bits when the label and query are its only inputs. Two patterns sharing a label would give the same prediction for a sign on which they differ. [IndependentRecords.lean](IndependentRecords.lean) verifies this extension of the exact readback bound. A common sign available at N addresses can use one label bit. The number of observers or addresses alone supplies no such storage lower bound.

## The thousand-mind budget and gravity

At one simulated second per host second, let r be useful operations per mind per second, e the effective host joules per operation, and P_shared the power to run the shared exterior, instruments, recovery from checkpoints, and overhead. Let f be the fraction of solar luminosity delivered as useful power to the workload. Under the linear resident cost assumption,

\[
Nre + P_{\rm shared} \le fL_\odot,\qquad
N \le \left\lfloor\frac{fL_\odot-P_{\rm shared}}{re}\right\rfloor
\quad(fL_\odot\ge P_{\rm shared},\ re>0).
\]

The reference workload is brain information processing. With N = 1,000, r = 10^18 useful ops/s per mind, and e = 10^−15 J per useful operation, the resident load is 1 MW. A 1 GW host would leave 999 MW for the shared workload under those assumptions. Earth-sized here describes the environment the minds can encounter. Its effective representation can include coarse dynamics, clocks, records, and localized experiments as their access demands. The arithmetic cannot establish that r is sufficient for a mind. It also cannot price a new probe simply from the number of records it yields.

One way to price the added work is an average term Σ_j λ_j E_j, where λ_j is the rate of new probes of kind j and E_j is the extra energy needed per probe, including computation to recover earlier detail if needed. A real-time schedule also has to meet deadlines and fit its peak live state. Lean checks the joint rate and storage cap after reserving a shared environment. [SolarCompute.lean](SolarCompute.lean) · [Solar-system scenarios](../_posts/2026-12-24-can-a-solar-system-simulate-a-planet.md)

For an ideal reset of independent unknown bits at temperature T, erasing B bits per host second incurs at least B k_B T ln 2 in heat per second under the standard Landauer assumptions. For record novelty, a useful separate quantity is the conditional entropy of the next record given the past records and chosen probe. A shared fair bit written to 1,000 places adds one bit to the joint record. Independent fair results could add 1,000. Work, stored information, and entropy erased can have very different values in either case. [Bérut et al. on the erasure bound](https://www.nature.com/articles/nature10872)

The workload must account for gravity on each side under the laws assumed for that side. In the target, agreement on local acceleration at one point can leave a tidal difference detectable by two neighboring probes. A coarse gravitational description must reproduce the clock and motion records actually accessible to its inhabitants. In the host, finite signal speed gives a communication floor of about D/c over a weak-field distance D, and 2GM/c² sets a horizon scale for a spherical, nonrotating, uncharged host. These constrain possible layouts and schedules. Deriving gravitational dynamics from a rule for what gets processed remains a separate conjecture.

For background on treating general relativity as a low-energy quantum effective field theory, see [Donoghue](https://arxiv.org/abs/gr-qc/9405057).

## Allocation between expansion, computation, and intelligence

Use a finite host schedule. At epoch t, let the available resources be a vector A_t of energy, critical hardware, and other scarce inputs. Choose allocations x_t to physical expansion and experiments, c_t to internal computation, and i_t to intelligence improvements, with

\[
x_t+c_t+i_t\le A_t \quad\text{componentwise}.
\]

Carry geographic reach R_t, installed compute K_t, and intelligence or algorithmic capability I_t in the state. The next state depends on the investments that finish by t+1 and on losses. Expansion can open later energy and material supplies. Internal computation consumes installed throughput and live storage. Intelligence work can improve forecasting or reduce later operations per useful result. Write those transitions as explicit functions F_t(R_t,K_t,I_t;x_t,c_t,i_t), with deployment times and signal paths in their inputs. There is no presumption of a common growth rate, free conversion between resources, or returns available before a frontier deadline. A scalar work budget below is a projection of this model after reserving everything the decision requires. Feasibility still depends on peak memory, communication, and actual deliveries. For example, price an intelligence improvement at i work units and assume it changes a fixed task from w to w/(1+αi) work for α > 0. Under equal fidelity and timely delivery, running n such tasks pays for the investment when n w α/(1+αi) > 1 for i > 0. The response curve is an input. This makes intelligence improvement an alternative to buying more processors, with an explicit workload scale at which it is worthwhile.

Compare policies by expected payoff at the relevant commitments, counting only evidence actually available then. For an exclusive choice among simulation, physical experimentation, expansion, and intelligence investment, express each policy's expected benefit and all opportunity costs in the same payoff units. Maximize B_j − C_j over policies that meet the resource and deadline constraints. With those estimates supplied, simulation wins strictly exactly when its net value exceeds the best feasible alternative. If investments are complementary, evaluate portfolios by their joint payoff; comparing their stand-alone returns can miss a portfolio that dominates both. Use the two-action forecast refinement result to price decision value; a forecast that leaves the action unchanged can have zero incremental decision value even at high stakes. If simulation and a physical trial supply the same decision-relevant law before the deadline, compare their all-in work. Expansion goes in the same comparison with its distinct payoff: physical access or territorial control may be valuable even when forecast value is zero. If spending the same resources on expansion or intelligence yields higher expected benefit, beating the cost of a native experiment is insufficient to choose simulation. [Competition and forecast refinement](../_posts/2026-12-23-how-much-of-a-civilization-must-we-simulate.md)

In the simplest batch, let B be the work left after those reservations, S the shared setup and checkpoint cost, c > 0 the cost per replay, and d ≥ c the cost per comparable fresh trial. Let E and M be early and mature observer mass in the source histories, and y count *new eligible* early mass per replay under a fixed rule. Assuming integer work and mass units and constant costs and yield, define N = floor((B − S)/c) when B ≥ S. Lean checks that **some** batch fits, beats fresh trials, and makes the early population a strict majority exactly when the maximum batch meets both tests

\[
S < N(d-c),\qquad M < E+Ny.
\]

For example, S = 250, c = 40, d = 100 pay off at five runs. If M − E = 7 and y = 1, the census requires eight runs and residual budget of at least 570. A host left with 500 can profit from this comparison without explaining early typicality. For a simple allocation comparison, start with 750 units, reserve 200 for expansion, and leave 550 for internal work. At the original prices up to seven replays fit, so that portfolio misses the majority. Suppose 30 units of intelligence work would cut marginal cost to 30 without reducing fidelity or yield and could finish in time. The same expansion reserve would then leave 520 for replay and support nine runs. Foregoing expansion instead funds up to twelve at the original cost. These are feasibility comparisons. A rational host's choice needs the payoff of expansion, the value of the forecasts, and any continuing benefits of the intelligence improvement. Counting forecast branches as y would assume the very conversion the model is meant to test. The finite-depth contraction model gives a separate exclusion when replay is recursive. [Joint budget certificate](ReplayYield.lean) · [Existing earliness article](../_posts/2026-12-23-why-arent-we-in-the-populated-era.md)

## What receives measure

For finite observer histories h, assign a Born weight w_h to the decoherent alternative containing each h. Let m_h be a separate observer-sampling weight within that alternative. One explicit conditioning rule is

\[
P(A\mid E)=
\frac{\sum_{h\in A\cap E}w_hm_h}{\sum_{h\in E}w_hm_h},
\qquad \sum_{h\in E}w_hm_h>0.
\]

If equally Born-weighted alternatives contain one and 1,000 eligible histories, assigning equal m_h to each gives the second alternative a sampled share of 1,000/1,001. Normalizing the m_h within each alternative gives 1/2 before further evidence. Either calculation requires deciding which histories count and why. When a later event merely refines a history, preserving its earlier weight requires summing the weights of the refinements. Operator allocation, physically running additional histories, and conditioning on records can each affect a different part of the model. [Observer-history measure and refinement](../_posts/2026-12-23-can-observer-measure-survive-optimization.md)

## What the two perspectives now constrain

- **Stronger under stated assumptions.** A cheap exterior can be defined by intervention-relative fidelity. Separate local classical processing with a shared seed has a checked CHSH limit. The resource model gives an exact exclusion for a class of economically favorable but census-insufficient replay schedules.
- **Weaker.** A large incentive to forecast, or even a useful and cheap ensemble, gives little reason by itself to expect the billions of eligible histories an earliness account might need. A fully reversible realization does not grant cheap, repeatable access to arbitrary coherent checkpoints. A coherent extension of classical dynamics does not explain why complex amplitudes, the Born rule, or a particular causal geometry govern the world.
- **Underdetermined.** Two specified quantum-world models, one implemented and one without upstream implementation, assign the same likelihoods in this test when their accessible joint transcript laws and observer-selection rules agree. A proposed host that forces local classical processing under the Bell assumptions, prevents an accessible recombination, or misses a conserved-record or timing constraint can be ruled out on those assumptions. Matching these observations leaves the specific relation between a possible host and the observed world underdetermined. [Inference from inside the world](Identifiability.md)

The longer-term target is to bound the **eligible-history yield of an operationally faithful schedule**. The [research checkpoint](../otherQuestions.md) starts with a smaller comparison of accessible records. For the resource problem, consider a finite process in which an observer uses a selector record to choose which Bell pair to probe. Declare which measurements and communications fit the deadlines, whether trials can be re-prepared, and the allowed error in the joint transcript law. Compare a live-state strategy with a smaller checkpoint plus recovery. Charge for keeping recovery available, and report both expected recovery work and worst-case deadlines over the allowed probes. Then widen the allowed policies and ask when the extra fidelity erases the savings. Publish a sharp threshold or impossibility result only after comparing it with known process-memory and communication bounds. Moving from that result to a census requires a separate eligibility and observer-measure rule.
