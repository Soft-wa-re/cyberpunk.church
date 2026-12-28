---
layout: post
title: "More Copies Are Not More Probability"
date: "2026-08-16"
section: "Existence, Measure and Evidence"
order: 6
argument_graph: epistemic-map
argument_graph_view: more-copies-are-not-more-probability
tags:
  - Anthropics
  - Measure
---

[Bostrom's Simulation Argument]({{ '/are-you-living-in-a-computer-simulation/' | relative_url }}) asks what follows if simulated observers outnumber their originals. To turn that count into odds, we need a rule for sampling or weighting observers.

> [More copies do not by themselves determine self-location.](#argument-map?node=multiplicity-not-probability){:.mapped-claim}

## Reality may make copies in many ways

[Several mechanisms could produce observers compatible with our evidence](#argument-map?node=observer-multiplicity){:.mapped-claim}. They might arise in distant regions, Everettian alternatives, biological or cosmological lineages, constructed worlds, or mathematical structures with no causal relation. That creates a self-location problem.

> Given all observer-instantiations compatible with what I know, where should I expect to be?

## Every count contains a measure

Suppose a model contains one biological observer and a thousand artificial processes. A simple count gives odds of a thousand to one if each process supplies one distinct conscious observer of the stipulated kind and every such observer gets the same weight. The choice of unit matters when lives differ in duration or when processes represent only isolated moments.

The same lesson appears in Everettian quantum mechanics. The existence of multiple branches does not license naive equal branch counting. Work on self-locating uncertainty in Everettian theories treats the weighting rule—rather than branch existence—as the central probability problem.[^everett-measure]

Call that measure `mu`. If `H` is a candidate observer-history and `E` is our evidence, the structure we eventually need looks like:

```text
P(H | E, model) ∝ mu_model(H) × P(E | H, model)
```

Here `mu_model` supplies the pre-evidence weights. The likelihood controls how much of each weight survives conditioning. A probability from this formula requires a finite, positive total surviving weight.

## When copies change the odds

Copying every class by the same factor preserves its share. Giving one class more weight per original can shift the odds. The [Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}) gives the exact test for a specified class. First we need to decide [what receives measure]({{ '/what-receives-measure/' | relative_url }}).

[^everett-measure]: Charles T. Sebens and Sean M. Carroll, [“Self-Locating Uncertainty and the Origin of Probability in Everettian Quantum Mechanics”](https://arxiv.org/abs/1405.7577) (2014), argue for a particular Everettian probability rule.
