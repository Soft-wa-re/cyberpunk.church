---
---
What would we have to know about the experiments possible in a world to recover its quantum rules? Chiribella, D’Ariano and Perinotti [start from preparations, transformations, measurements and their probabilities](#argument-map?node=quantum-reconstruction){:.mapped-claim}. They specify how experiments can be combined in sequence or side by side. They work with finite-dimensional state spaces. They leave the use of complex quantum amplitudes to be derived.

## What goes into the derivation?

Here a *state* specifies the statistics of every available test on a system. Two recipes that give identical statistics for all those tests prepare the same state. A state is *pure* if it cannot be obtained by randomly mixing distinct states.

The authors give [five axioms](https://arxiv.org/pdf/1011.6451#page=8). Ordinary finite classical probability satisfies all five.

1. **Causality.** Changing a later measurement leaves earlier outcome probabilities alone.
2. **Perfect distinguishability.** Suppose some state could never occur with positive weight as an ingredient of a given mixture, however we prepare it. Then there is at least one state a single test can distinguish from the mixture with certainty. The state the test singles out need not be the excluded ingredient.
3. **Ideal compression.** The states that can occur in a source’s mixture can be encoded and recovered without error. A suitable encoding system has no unused states. This says nothing about how much work the encoding takes.
4. **Local distinguishability.** Any two different joint states differ in the statistics of some combination of measurements on the separate parts. The observers can compare paired results over many trials. Just comparing the two averages could miss the difference.
5. **Pure conditioning.** Start with a pure joint state. Measure one part with a test whose outcomes admit no finer informative subdivision. For each outcome of positive probability, the conditional state of the other part is pure.

[Purification](https://arxiv.org/pdf/1011.6451#page=11) runs in the other direction. Start with any state of one system. There must be a pure state of a larger pair that gives exactly those statistics on the first system. With the partner system fixed, any two such pure states must be connected by a reversible operation on the partner alone.

In this framework the authors [recover the states and operations of finite-dimensional complex quantum theory](https://arxiv.org/pdf/1011.6451#page=46). A theory of a particular world still has to supply its systems, interactions and initial conditions.

## Which requirements do the work?

**Remove purification.** A completely specified classical pair fixes the value of each part. Classical mixtures therefore supply a counterexample to deriving quantum theory from the other five alone.

**Keep purification.** [Quantum theory over the real numbers also satisfies it](https://www.mdpi.com/1099-4300/19/6/253). But in that theory some pairs of states can be told apart only with a joint measurement. Here is the smallest example of the counting in [Hardy and Wootters](https://arxiv.org/pdf/1005.4870#page=9).

A real two-level system uses a symmetric two-by-two matrix, with three independent entries before normalization. Products of separate tests on two such systems can probe at most 3 × 3 = 9 independent directions. The full four-by-four symmetric matrix has 10. Fixing normalization removes one from each count. Even unlimited repetitions of separate tests leave a direction unexamined.

**Choose a different starting point.** [Masanes and Müller](https://arxiv.org/pdf/1004.1483#page=5) use finiteness for a two-level system, local tomography, equivalence of certain subspaces, symmetry between pure states and a condition on allowed measurements. Requiring continuous reversible connections between pure states singles out quantum theory over classical probability in their derivation. Purification can be a property of the resulting theory without being an independent starting demand in every reconstruction.

## What would carry across worlds?

These comparisons separate a sufficient set of premises from a claim that each must be assumed independently. They suggest a question for [the “What If?” conjecture](#argument-map?node=quantum-architecture-conjecture){:.mapped-claim}. Could a world have stable records and observers able to compare them while some properties of a pair remain inaccessible until the observers reunite the systems? A physical reason to exclude that possibility would do more for the conjecture than another example of changing the forces inside quantum theory.
