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

B gains share well before it takes the lead. The proof distinguishes those two events.

## Which generation are we sampling?

Each row counts just one generation. A census that includes parents and grandparents answers a different question. A census conditioned on evidence about our own physics could change the answer again.

These numbers are chosen examples. We have no measured transition rates for universes. The useful result is a constraint on what we would need to learn. Total fertility alone cannot tell us which laws we should expect to see when parents can produce worlds unlike themselves.

[Return to the sampling question →]({{ '/which-observers-count/' | relative_url }})
