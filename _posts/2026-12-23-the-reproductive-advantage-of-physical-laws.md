---
layout: post
title: "The Reproductive Advantage of Physical Laws"
section: "Computational Cosmology"
order: 8
argument_graph: epistemic-map
argument_graph_view: the-reproductive-advantage-of-physical-laws
---

Imagine 99 units of observer measure in worlds of type A and one in worlds of type B. Every unit produces exactly one unit of descendant measure.

Can B become the majority in a single generation?

Suppose A sends three quarters of its output to B, while B produces only B. The next generation contains 24.75 units of A and 75.25 units of B. [The minority wins even though neither type produces more in total.](#argument-map?node=type-selection){:.mapped-claim}

## The destination matters

Our earlier [Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}) asks when multiplying worlds changes the balance of observer measure. If every child inherits its parent’s type, the type with the larger multiplier gains share.

Constructed worlds complicate that picture. A host could implement laws unlike its own. The [reproduction kernel](#argument-map?node=reproduction-kernel){:.mapped-claim} records how much mass each parent sends to each destination.

Here is a second example. Each row gives expected descendant mass per unit of parent mass.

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

## Can the children fit?

For a capacity calculation, take the same coefficients as a separate example mapping active units to active units. Price one active A unit at four and one B unit at one. A parent of type B would need 0.2 × 4 + 3 = 3.8 units for output where it had one before. Its row fails the per-parent budget test.

For a fixed nonnegative matrix, [checking both pure parent types is necessary and sufficient to bound every generation by its starting capacity for every mixture](#argument-map?node=architecture-budget){:.mapped-claim}. This assumes parents release their capacity. With expected active counts the bound is on expected demand. Applying it to observer-history weights requires a justified cost per unit of that measure.

## Can any capacity weights work?

Give each type 0.8 same-type children per parent. Let A produce 0.1 B children and B produce 0.5 A children. Each type replaces less than one unit of itself. Could a suitable choice of costs keep the combined process within a fixed budget?

Write *u* for the cost of an active A unit and *v* for the cost of an active B unit. An A parent reserves 0.8*u* for its own type, so 0.1*v* must fit in the remaining 0.2*u*. This requires *v* to cost at most twice *u*. A B parent has 0.2*v* left to pay for 0.5*u*, so *v* must cost at least two and a half times *u*. No positive costs satisfy both demands. Reduce the B-to-A coefficient to 0.4 and the two bounds meet at *v* = 2*u*.

[Lean checks the general criterion for two types that each produce the other.](#argument-map?node=mutual-reproduction-capacity){:.mapped-claim} Both direct coefficients must be below one. The product of the two cross-type coefficients must fit within the product of the two remaining fractions. This tests whether **any** positive linear capacity accounting can work. If a weighting exists, a physical application still needs the actual costs to satisfy the test. If none exists, changing the relative price of the two types cannot make the assumed reproduction schedule feasible for every starting mixture.

At the boundary, even a one-way flow can matter. If both types exactly replace themselves and A also produces any B, the A budget already goes entirely to A replacement. Each generation creates an additional B burden. The matrix is triangular with unit diagonal, so its spectral radius is one, yet its powers grow in the off-diagonal entry. A spectral radius of one can also describe a process with constant capacity, such as exact replacement with no cross-type flow. The difference is whether one persistent type keeps feeding another. [Swart on multitype branching processes](https://staff.utia.cas.cz/swart/lecture_notes/chain23_10_30.pdf#page=92)

## Which generation are we sampling?

Each row counts just one generation. A census that includes parents and grandparents answers a different question. A census conditioned on evidence about our own physics could change the answer again.

These numbers are chosen examples. We have no measured transition rates for universes. The useful result is a constraint on what we would need to learn. Total fertility alone cannot tell us which laws we should expect to see when parents can produce worlds unlike themselves.

[Return to the sampling question →]({{ '/which-observers-count/' | relative_url }})

[Next — In Defense of Simulating with Quantum Mechanics →]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }})
