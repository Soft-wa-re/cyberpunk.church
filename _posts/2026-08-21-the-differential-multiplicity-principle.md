---
layout: post
title: "The Differential Multiplicity Principle"
date: "2026-08-21"
section: "Reproductive Reality"
order: 15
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

## What changes when worlds reproduce?

**For the Creators.** [Different laws may affect which worlds can produce observers.](#argument-map?node=variable-law-fertility){:.mapped-claim} When builders can make worlds unlike their own, their contribution to the census depends on which children they make. The [reproduction kernel]({{ '/when-worlds-make-worlds/' | relative_url }}) tracks those destinations.

**For the Created.** [Reproduction can change which laws are common among descendants](#argument-map?node=observer-weighted-law-selection){:.mapped-claim} while leaving the starting mix fixed. The [next essay]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}) takes up [Smolin’s natural analogue](#argument-map?node=smolin-reproduction-analogy){:.mapped-claim}. For our own odds, the comparison is between the extra weight reproduction gives to observers like us in each kind of world.
