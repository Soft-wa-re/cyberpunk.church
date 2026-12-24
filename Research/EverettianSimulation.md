# Everettian simulation, resource bounds, and feedback

This note develops the mixed-resolution proposal in [In Defense of Simulating with Quantum Mechanics](../_posts/2026-12-23-in-defense-of-simulating-with-quantum-mechanics.md). The working question is how much of a world a simulator must keep available as its inhabitants learn to ask new questions. The motivating case is an Earth-sized AI nursery with 1,000 detailed minds, instruments they can improve, and a surrounding environment they can increasingly probe. The same model could price forecasts of a competitor whose next signal takes decades to arrive. Those purposes define which outcomes the host might value. The dynamics and the fidelity requirement determine whether it can supply them.

## What it means to keep the world coarse

Assume unitary target dynamics, including the instruments, observers, and physical records. In an Everett reading, a measurement correlates physical systems with different records. Conditioning on a record describes the corresponding continuation. A simulator can aim to reproduce the joint record law seen by inhabitants under a specified class of interventions. Preserving coherent access to the full branching state is a stronger target and may require a different representation. [Branching Universe research notes](BranchingUniverse.md)

For a fixed horizon and admissible policies `Π`, compare two initial descriptions by the largest total variation distance between their transcript laws.

\[
d_{\Pi}(s,s')=\sup_{\pi\in\Pi}d_{\rm TV}
  \big(P_s(R_{1:T}\mid\pi),P_{s'}(R_{1:T}\mid\pi)\big).
\]

Here a record can be a joint readout from several observers. Each policy can choose a new probe using records received so far. A coarse implementation must approximate these joint laws with one consistent decoding scheme. If two states share a saved label and an allowed event has respective probabilities 0 and 1, the decoder's common probability has error at least 1/2 for one of the states.

**A worked quantum test.** For the Bell states (|00⟩ ± |11⟩)/√2, two Z readouts have the same joint law for both phases. In X, either observer alone still sees a fair bit. Comparing the two X records reveals the phase through their parity. A label that forgets the phase therefore works for the Z experiment and fails for joint X at uniform error below 1/2. Mixing the two joint X distributions in equal proportions attains 1/2 for that setting. [Architecture.lean](Architecture.lean) checks the Born weights for these settings and the sharp parity error. The experiment makes access to a correlation decisive. [Pollock et al. on detectable memory under quantum interventions](https://arxiv.org/abs/1801.09811)

Deferred resolution and compact evolution are separate requirements. An unresolved alternative may need its phase preserved, and evolving the state that retains those phases can be expensive. Locality can justify an approximation for a finite horizon. Restricted entanglement can justify a compact representation in some regimes. Both claims depend on the dynamics and on what inhabitants can bring into causal contact. A coarse exterior also needs enough memory to stay consistent with light, samples, and records that already entered the detailed region. [Vidal on restricted-entanglement simulation](https://arxiv.org/abs/quant-ph/0301063) · [Childs et al. on simulation of local observables](https://arxiv.org/abs/1912.08854)

Working backward is one possible way to propose a detailed state. Reversing a specified full state under a unitary gives a past state. A known observer record leaves many possible full states, with different histories and relative weights. A backward proposal followed by forward checks is useful if it reproduces the right continuation law at lower cost after validation and any reweighting. An operator who runs only selected branches changes the retained ensemble whenever selection varies across branches. [Endpoint conditioning and correction](../_posts/2026-12-23-can-you-simulate-a-world-backward.md)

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

Gravity constrains both worlds. In the target, agreement on local acceleration at one point can leave a tidal difference detectable by two neighboring probes. A coarse gravitational description must reproduce the clock and motion records actually accessible to its inhabitants. In the host, finite signal speed gives a communication floor of about D/c over a weak-field distance D, and 2GM/c² sets a horizon scale for a spherical, nonrotating, uncharged host. These constrain possible layouts and schedules. Deriving gravitational dynamics from a rule for what gets processed remains a separate conjecture. [Donoghue on low-energy quantum gravity](https://arxiv.org/abs/gr-qc/9405057)

## What receives measure

For finite observer histories h, assign a Born weight w_h to the decoherent alternative containing each h. Let m_h be a separate observer-sampling weight within that alternative. One explicit conditioning rule is

\[
P(A\mid E)=
\frac{\sum_{h\in A\cap E}w_hm_h}{\sum_{h\in E}w_hm_h},
\qquad \sum_{h\in E}w_hm_h>0.
\]

If equally Born-weighted alternatives contain one and 1,000 eligible histories, assigning equal m_h to each gives the second alternative a sampled share of 1,000/1,001. Normalizing the m_h within each alternative gives 1/2 before further evidence. Either calculation requires deciding which histories count and why. When a later event merely refines a history, preserving its earlier weight requires summing the weights of the refinements. Operator allocation, physically running additional histories, and conditioning on records can each affect a different part of the model. [Observer-history measure and refinement](../_posts/2026-12-23-can-observer-measure-survive-optimization.md)

## A joint test worth running

Give an observer two independently prepared Bell pairs and a selector record. Its task is to predict or report the joint X parity of the pair identified by the selector. Declare which measurements are available, when the two labs can compare records, and whether trials can be re-prepared. Compare a fixed schedule with a feedback schedule for the same task. Then widen the allowed policies to let the observer query either pair later, and price the extra checkpoint information. This separates two effects that can pull in different directions. Feedback can save probes on one task, while promising flexibility across tasks can raise the minimum state retained. The present results establish the ingredients under their respective assumptions. The combined probabilistic protocol, its optimal checkpoint under a specified error tolerance, and its host cost remain to be worked out.
