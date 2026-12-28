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

Copy every world a thousand times and its class retains the same share. Preferentially copy worlds in one class and that class can gain share. The test depends on the class we are trying to infer.

## When is reweighting neutral?

Start with a finite distribution `q` after conditioning on the chosen evidence. Let `M` be a nonnegative multiplier with positive overall mean. Reweight each case by `M` and normalize.

For an event `A` with positive mass and positive complement mass, the new probability of `A` is its old probability times `mean(M | A) / mean(M)`. [Its share is unchanged exactly when both classes have the same mean multiplier](#argument-map?node=neutral-multiplicity){:.mapped-claim}. It grows exactly when the average multiplier inside `A` exceeds the average outside it. The [two-class comparison in Lean]({{ '/research/bostrom-2003/' | relative_url }}#Research.shareEquality) gives the underlying cross-product equality and ordering tests. The formulas using conditional means and covariance express this reweighting in probabilistic terms.

**Differential Multiplicity Principle.** [Multiplicity matters when it changes the relative weights relevant to the inference.](#argument-map?node=differential-multiplicity){:.mapped-claim}

Uniform multiplication and independence are sufficient for neutrality. Independence is stronger than needed. Take four equally weighted cases with multipliers 1 and 3 inside `A`, and 2 and 2 outside. The multiplier tells us which class a case belongs to, yet each class keeps half the mass.

For a numerical quantity `F`, its mean is preserved under direct reweighting exactly when `Cov_q(M, F) = 0`. To preserve its whole distribution, the conditional mean of `M` must be constant across the supported values of `F`.

## From host abundance to descendant measure

[Different laws may affect the production of observer histories](#argument-map?node=variable-law-fertility){:.mapped-claim} through habitability, usable resources, and the cost of implementation. The [reproduction kernel]({{ '/when-worlds-make-worlds/' | relative_url }}) also allows a host to implement children with different laws. To predict an observer-weighted share, we need both the host weights and the amount of matching child measure each host sends to each class.

[Repeated construction can favor some laws among descendants](#argument-map?node=observer-weighted-law-selection){:.mapped-claim} while leaving the starting distribution fixed. To connect that shift to the laws we observe, specify how observers are sampled from parents and descendants and what other evidence they carry. [Smolin's cosmological natural selection](#argument-map?node=smolin-reproduction-analogy){:.mapped-claim} proposes a different population and mechanism in which black holes produce daughter universes that inherit parameters.[^smolin]

[^smolin]: Lee Smolin, [“The Status of Cosmological Natural Selection”](https://arxiv.org/abs/hep-th/0612185) (2006), reviews the proposal and its possible observational tests. The analogy here concerns differential reproduction, not a claim that black-hole offspring are simulations.
