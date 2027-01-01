# What can a civilization infer about the architecture of its own reality from inside it?

An observation can distinguish architectures only if those architectures give different responses to an experiment the observer can perform. A civilization may be able to establish that a distant intervention affects a local outcome, bound how fast the effect arrives, or rule out a class of causal explanations. Candidate accounts can agree on those responses even if they disagree about implementation or causal ancestry. The inference depends on which observable constraints follow from each proposed relationship.

Specify the quantity to infer, the candidate architectures, the preparations and actions available to the observer, the accessible records, and the horizon. In a stochastic model, two architectures are equivalent for that interface if every permitted experiment induces the same transcript law. A quantity is identifiable if it has the same value in every model with that law. This is the usual identification criterion applied to the observer's actual experimental access. [Pearl on causal inference](https://pmc.ncbi.nlm.nih.gov/articles/PMC2836213/) · [Shpitser and Pearl on identification](https://arxiv.org/abs/1302.4948)

## Three levels of inference

| Target | What an experiment can establish | What else the inference needs |
|---|---|---|
| Effective dynamics | A pulse prepared at one site changes a later readout at another. | A calibrated preparation and readout, and an account of what was held fixed. |
| Constraints on causal architecture | A class of isolated models cannot reproduce that response. A known locality bound gives a minimum arrival time. | A specified model class. Agreement with one relay model leaves open other mechanisms that produce the same response. |
| Origin, implementation, or intervention | A specific upstream model may predict a visible latency, failure, or access restriction. | A reason that the relation being tested produces the signature and that rivals would rarely do so. Inferring intentional design or continuing control needs further evidence. A comparison of observer counts also needs a sampling rule. |

A real precedent for the middle row is a Bell experiment. Joint outcome statistics for different measurement settings constrain local hidden-variable models under explicit assumptions about locality and the settings. The conclusion applies to a class of explanations for accessible correlations. It does not supply a test of where the implementation resides. [Bell](https://inspirehep.net/literature/31657) · [Hensen et al.](https://www.nature.com/articles/nature15759)

## An exact separation with a causal horizon

### Two islands, two flags

Two islands both fly red on Monday, blue on Tuesday, and red on Wednesday. They could use matching calendars or exchange instructions. Give each island one bit. If the bits start equal, a rule that leaves each bit alone and a rule that swaps the bits produce identical records forever. Prepare unequal bits and the two rules disagree on the next step. A long record of agreement can therefore hide a real connection. [Checked equal-input counterexample](https://cyberpunk.church/the-island-universe/#Research.diagonalBlindSpot)

For a deterministic update with every combination of local states allowed, hold one island fixed and vary the other across its possible inputs. Repeat the test with the islands exchanged. Two local update functions exist exactly when neither output varies with the remote input. Composing them gives the joint evolution at every finite horizon. The result allows correlated initial states, gives no bound on the cost of evaluating the local functions, and needs the full input domain for the stated test. [Islands.lean](Islands.lean) · [Factorization proof](https://cyberpunk.church/the-island-universe/#Research.islandFactorization) · [Iteration proof](https://cyberpunk.church/the-island-universe/#Research.islandEvolution)

### The first test that sees a difference

Let sites on a half-line hold bits. The reader can see only site zero at integer times. Compare two laws. The stationary law leaves each site alone. The relay law replaces site *i* with the previous value at *i* + 1.

Allow two initial preparations. All sites can be zero, or a single pulse can be prepared at site *d* > 0 while every other site remains zero. Under the first preparation, the two laws agree forever at the endpoint. Under the pulse preparation they agree at every time before *d*. At time *d* the stationary law gives zero and the relay gives one. Lean verifies all three claims in `remotePulseComparison`. The comparison assumes access to the stated remote preparation and a timed endpoint readout. Any function of just the endpoint readings before *d* receives identical input in the two cases.

`propagationCone` explains why that horizon matters for both laws. For radius *r*, a change in only one initial site outside distance *hr* from the endpoint cannot affect any reading through time *h*. The relay reaches the corresponding bound for *r* = 1. The earliest successful test shows that a remote change matters. It cannot establish that the tested system is uniquely a shift.

### When more islands repeat a history

[Garriga and Vilenkin](../_research/garriga-vilenkin-2001.md) consider recurrence in spatially separated regions. In the finite model, give each island the same deterministic rule and a complete local starting state. Assume their updates are independent. If there are more islands than possible seeds, at least two have identical trajectories at every finite time. Equal coarse records alone do not give this result. An incoming signal can separate the trajectories of two initially identical islands when independence fails. Repetition does not by itself settle [checkpoint sufficiency](../_posts/2026-12-23-the-price-of-another-world.md) or [observer measure](../_posts/2026-12-23-can-observer-measure-survive-optimization.md). [Checked finite diversity bound](https://cyberpunk.church/the-island-universe/#Research.spatialDiversityLimit)

## The same experiment prices exact replay

`localCheckpoint` combines `propagationCone` with `labelFactorization`. It proves that the first *hr* + 1 sites suffice to replay the endpoint transcript from time zero through *h*. For the shift, `shiftCheckpointExact` proves that a checkpoint suffices **if and only if** equal checkpoint labels imply agreement at each of the first *h* + 1 sites.

For unrestricted binary preparations this yields exactly 2^(*h* + 1) necessary checkpoint symbols for the shift. Every pattern of *h* + 1 bits can be supplied, and the transcript recovers it. Storing the pattern attains the bound. Lean checks the exact factorization criterion. The symbol count is its finite counting consequence. The count concerns a deterministic decoder with only the checkpoint and the readout time as inputs. Extra side information, a restricted preparation set, allowable error, or a different readout can change it. The stationary law needs only the bit at site zero, even at arbitrarily long horizons.

Passive statistics alone would price both systems at one symbol for the sole all-zero preparation. Measuring which information can be discarded therefore requires a choice about the set of admissible experiments. This is closely related to predictive equivalence for input-output processes. The contribution here is a worked comparison joining the existing locality and checkpoint proofs, with an exact time of separation and different checkpoint costs. [Barnett and Crutchfield](https://arxiv.org/abs/1412.2690)

## Equivalence under all available actions

There is a complementary limit. Suppose a hidden implementation has states `s`, a visible state is `project s`, and every action sends the projection to the same next visible state that the visible law predicts. The implementation and visible law then agree after every action sequence from a shared visible initial state. Lean checks the statement in `interventionProjection`. Applying the result to every sequence prefix gives the full visible transcript. An observer who chooses each action from that transcript also sees the same sequence by induction. This implication needs the same action set and observations that depend only on the projection.

For example, a host can retain a hidden clock or log while exposing exactly the projected updates of a native process. A clock that affects an accessible timing measurement breaks the premise and may give a test. If every physically available timing and readout operation still commutes with the projection, those observations cannot distinguish the two specified implementations. This sufficient condition for underdetermination assumes the implementation, action set, and projection supplied by the model. The existence and cost of a physical host that meets it remain separate questions. Quantum process tensors provide a related precedent for defining detectable memory through the available interventions. [Pollock et al.](https://arxiv.org/abs/1801.09811)

## The sampling qualification

Equivalent laws for a designated experimenter do not by themselves identify the distribution of reports from a sampled observer. Suppose both architectures contain equally many reports of outcomes 0 and 1 before selection. If one selection protocol retains both equally, the sampled probability of 1 is one half. If another retains all the 1 reports and half the 0 reports, it becomes two thirds. The observable difference belongs to the combined model of dynamics and selection. [Which Reports Reach the Observer?](../_posts/2026-12-23-which-reports-reach-the-observer.md) gives a finite criterion for a shared report filter and a sharp limit when two models can lose different reports. Srednicki and Hartle make the analogous dependence on a self-location rule explicit in cosmology. [Srednicki and Hartle](https://arxiv.org/abs/0906.0042)

## Where the research could advance

The [research checkpoint](../otherQuestions.md) records the bounded record-access comparison as the first task to revisit after author review.

The pulse result gives a baseline with one intervention and one reader. [When Two Labs Compare Notes](../_posts/2026-12-23-when-two-labs-compare-notes.md) adds two equally weighted record laws with equal local marginals and opposite joint outcomes.

### When the records can meet

Put two labs *D* sites apart on an integer line. They read their cards simultaneously and send the results one site per step. A colleague who receives a record only through these signals can get both by time *h* exactly when *D ≤ 2h*. If the labs are eight sites apart, a midpoint receiver can compare the cards after four steps. Each lab has to wait eight steps to compare them at its own site. The result assumes that the signals are the receiver’s only information about the trial. [Joint-record meeting proof](https://cyberpunk.church/when-two-labs-compare-notes/#Research.jointRecordMeeting)

### Readout errors and joint tests

Hold the error law fixed across the two card preparations and assume the errors are independent of the true cards. If *s* is the probability of exactly one error, the matching preparation gives recorded agreement with probability *1 − s*. The opposing preparation gives agreement with probability *s*. Independent readout errors of probabilities *p* and *q* give a signed agreement contrast of *(1 − 2p)(1 − 2q)*.

Suppose each reader errs on a quarter of trials. Independent errors give agreement rates of 62.5% and 37.5%. If the readers always err together, shared flips preserve the full contrast. If they never err on the same trial, exactly half the trials have one error and both agreement rates are 50%. More trials can pin down the recorded agreement rate while leaving the dependence between instrument errors unresolved.

[RecordNoise](RecordNoise.lean) checks the independent-error formula and the range of *s* obtained from the Fréchet bounds on the probability of both errors. When *p* and *q* are each at most one half, an admissible joint error law can erase the agreement contrast exactly when *p + q* is at least one half. Thus reaching both records and calibrating the instruments separately can leave the underlying distinction unresolved. [Denuit and colleagues on Fréchet bounds](https://jandhaene.org/wp-content/uploads/2025/10/2001-denuit-dhaene-lebaillytilleghem-teghem.pdf)

### What a shared archive must keep

Imagine eight laboratories each leave a one-bit result for a later reader. We require the archive to answer a query at any of the eight addresses with no access to the original runs or to other records. Suppose all 256 joint result patterns are possible. Any two patterns that differ at one address must give different saved states, since the reader could ask for exactly that address. Eight storage bits are necessary and sufficient here. In general, the archive needs one bit per independently variable result.

If every laboratory always reports the same shared bit, the eight addresses can all read one saved bit. Even physically separate laboratory runs could produce perfectly correlated results. The count of admissible joint patterns, rather than the number of places that can read one, sets the bound here. This is the elementary counting interpretation of bits in information theory. [Shannon](https://www.princeton.edu/~wbialek/rome/refs/shannon_48.pdf)

This gives a conditional route from an [observer census to a resource constraint](../_posts/2026-12-23-why-arent-we-in-the-populated-era.md). If each counted history needs one additional, independently variable record and all those records must remain available at once, a fixed memory budget limits how many such histories the archive can support. We would still need to show that the records are required for those histories, and price their duration or the work of producing them before applying a lifetime yield ceiling.

[IndependentRecords.lean](IndependentRecords.lean) checks the exact and probabilistic storage bounds. [Existing archive proof anchors](https://cyberpunk.church/can-observer-measure-survive-optimization/#Research.independentRecordBits)

### Adaptive access

The next test is whether adaptive experiments or partial copies of several records can separate two models under a communication constraint. A useful answer needs to state what the parties can observe before they act, which messages can reach which readers, and which feature of a joint law the protocol recovers.

A publishable result would connect an exact access or resource threshold to a causal property that can be independently stated, then show which stronger property remains underdetermined. The initial constructions establish the vocabulary and a verified baseline. Their ingredients are familiar from locality, identification, and predictive sufficiency. Priority for a broader result remains open.

[Lean declarations](Identifiability.lean) · [Checkpoint criterion](Histories.lean) · [Causal propagation](Architecture.lean)
