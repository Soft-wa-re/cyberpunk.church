---
layout: post
title: "The Differential Multiplicity Principle"
date: "2026-08-21"
section: "When Realities Reproduce"
argument_graph: epistemic-map
argument_graph_view: differential-multiplicity
tags:
  - Anthropics
  - Simulation
  - Cosmology
---

There are two equally represented kinds of world, A and B. Only A produces civilizations that build worlds. If each A world makes one child of its own kind and the census counts parents and children equally, A goes from half the census to two thirds.

**Differential Multiplicity Principle.** [A group gains share when its average multiplier exceeds that of everything outside the group.](#argument-map?node=differential-multiplicity){:.mapped-claim}

## When is reweighting neutral?

Start with a finite distribution `q` after conditioning on the chosen evidence. Let `M` be a nonnegative multiplier with positive overall mean. Reweight each case by `M` and normalize.

When `A` and its complement both have positive mass, the share of `A` is multiplied by `mean(M | A) / mean(M)`. [Its share stays fixed exactly when both sides have the same mean multiplier.](#argument-map?node=neutral-multiplicity){:.mapped-claim} Equal scaling and independence both suffice. The [two-class comparison in Lean]({{ '/research/bostrom-2003/' | relative_url }}#Research.shareEquality) gives the underlying equality and ordering tests.

Independence is stronger than needed. Take four equally weighted cases with multipliers 1 and 3 inside `A`, and 2 and 2 outside. The multiplier tells us which side a case belongs to, yet each side keeps half the mass.

For readers familiar with evolutionary biology, take membership in *A* as a zero-or-one trait. Its change under faithful copying is the covariance of that trait with the multiplier, divided by the mean multiplier. This is the selection term in the [Price equation](https://gardner.wp.st-andrews.ac.uk/files/2015/05/Gardner_2008.pdf#page=2). The application here concerns the laws experienced by observers. If the children can have different laws, transmission enters the comparison too.

Consider the [two laboratory budgets]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}#could-a-cheap-law-make-itself-common). Start with eleven runs of each kind. A cheaper way of supplying the records raises one side to twenty. Its multiplier is 20/11 if each run contributes the same eligible observer weight. If all nine extra runs are calculations of the same empty room, its observer multiplier is one. [The distinction matters before we normalize.](#argument-map?node=schedule-yield){:.mapped-claim}

Try charging the [returning laboratory]({{ '/the-price-of-another-world/' | relative_url }}#can-two-histories-share-tomorrow) ten extra units per trial on the assumption that this buys one new conscious investigator. The same 740 units now buy 24 full passes or about 25.53 lives on average if the operator chooses schedules to maximize completions. Put 24 other people in each census. Draw a batch first, then a person uniformly inside it. Averaging the laboratory’s share over the possible batches raises its chance from 50% to about 51.53%. Spend the saving on better instruments for the original people instead and the headcount advantage disappears. The price of a life and the operator’s aim were both guesses.

## What changes when worlds reproduce?

[Different laws may affect which worlds can produce observers.](#argument-map?node=variable-law-fertility){:.mapped-claim} A builder can also choose to make worlds unlike its own. The [reproduction kernel]({{ '/when-worlds-make-worlds/' | relative_url }}) tracks where those new lives appear.

[Reproduction can change which laws are common among descendants](#argument-map?node=observer-weighted-law-selection){:.mapped-claim} while leaving the starting mix fixed. The [comparison of physical laws]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}) compares construction with [Smolin’s natural analogue](#argument-map?node=smolin-reproduction-analogy){:.mapped-claim}. Even a universe full of descendants could leave our odds of seeing particular laws unchanged if the histories matching our evidence grow by the same factor under every set of laws.
