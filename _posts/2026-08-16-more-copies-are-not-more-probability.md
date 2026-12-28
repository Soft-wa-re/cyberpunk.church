---
layout: post
title: "More Copies Are Not More Probability"
date: "2026-08-16"
section: "Foundations"
order: 1
argument_graph: epistemic-map
argument_graph_view: more-copies-are-not-more-probability
tags:
  - Anthropics
  - Measure
---

[Bostrom's Simulation Argument]({{ '/are-you-living-in-a-computer-simulation/' | relative_url }}) asks what follows if simulated observers outnumber their originals. To turn that count into odds, we need a rule for sampling or weighting observers.

> [More copies do not by themselves determine self-location.](#argument-map?node=multiplicity-not-probability){:.mapped-claim}

## Reality may make copies in many ways

An enormous universe may contain spatially separated observers with the same local evidence. Quantum theories may contain multiple future outcomes. Cosmological processes may produce multiple universes. Biological reproduction produces related observers. Constructed worlds may produce artificial observers. Some mathematical ontologies contain every suitable structure without requiring any one of them to be generated from another.

[Reality may therefore generate observers compatible with our evidence through several different mechanisms.](#argument-map?node=observer-multiplicity){:.mapped-claim}

That creates a self-location problem:

> Given all observer-instantiations compatible with what I know, where should I expect to be?

Saying "where there are more copies" only postpones the question. More according to which unit? Physical bodies? Conscious moments? Computations? Branch weight? Persistent lives? Perfect duplicates? Similar observers? How are short lives compared with long ones? How are biological and artificial implementations compared?

A raw count silently answers all of those questions at once.

## Every count contains a measure

Suppose a model contains one biological observer and one thousand artificial observer processes. The statement does not yet imply odds of one thousand to one.

We still need to know:

- whether the artificial processes are conscious;
- whether simultaneous processes are distinct observers;
- whether they persist long enough to count as histories rather than isolated states;
- whether unlike implementations belong in the same reference class;
- whether all qualifying instances receive equal weight.

The same lesson appears in Everettian quantum mechanics. The existence of multiple branches does not license naive equal branch counting. Work on self-locating uncertainty in Everettian theories treats the weighting rule—rather than branch existence—as the central probability problem.[^everett-measure]

Call that measure `mu`. If `H` is a candidate observer-history and `E` is our evidence, the structure we eventually need looks like:

```text
P(H | E, model) ∝ mu_model(H) × P(E | H, model)
```

Here `mu_model` supplies the pre-evidence weights. The likelihood controls how much of each weight survives conditioning. A probability from this formula requires a finite, positive total surviving weight.

## When copies change the odds

Copying every class by the same factor preserves its share. Giving one class more weight per original can shift the odds. The [Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}) gives the exact test for a specified class. The research library explains [what Lean checks]({{ '/research/' | relative_url }}#what-lean-checks). First we need to decide [what receives measure]({{ '/what-receives-measure/' | relative_url }}).

[^everett-measure]: Charles T. Sebens and Sean M. Carroll, [“Self-Locating Uncertainty and the Origin of Probability in Everettian Quantum Mechanics”](https://arxiv.org/abs/1405.7577) (2014), argue for a particular Everettian probability rule.
