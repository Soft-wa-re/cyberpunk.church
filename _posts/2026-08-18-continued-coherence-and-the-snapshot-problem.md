---
layout: post
title: "Continued Coherence and the Snapshot Problem"
date: "2026-08-18"
section: "Foundations"
order: 4
argument_graph: epistemic-map
argument_graph_view: continued-coherence
tags:
  - Anthropics
  - Measure
---

Imagine an observer instantiated for one instant with your present perceptions and apparent memories.

That state could be produced without producing the life it remembers. A designer could construct only the final frame. A fluctuation could assemble a mind with a false past. If a sampling rule counts compatible observer-moments, either snapshot can qualify wherever a matching moment from a coherent life would.

> [A snapshot observer can match present evidence without possessing the history that evidence appears to record.](#argument-map?node=snapshot-observers){:.mapped-claim}

## Tomorrow is new evidence

At this moment, a sufficiently exact snapshot and a persistent observer can be observationally identical. The models differ in what happens next.

Let `E<=t` be everything observed through today, and let `E(t+1)` be another ordinary interval in which memories remain connected, records agree, and the same physical regularities continue.

[A coherent continuation favors the model that made it more likely](#argument-map?node=coherence-discriminates-snapshots){:.mapped-claim}. Compare the two models' conditional probabilities for `E(t+1)` given `E<=t`, under the same observation and selection protocol. A snapshot model can lose by predicting little continuation. A model that also produces orderly successors may fare differently.

While both models give the observed sequence positive likelihood, the successive likelihood ratios multiply. Each is conditioned on the evidence so far, so this update needs no assumption that different days are independent.

## Two ways to get a persistent history

Compare a persistent world with no upstream implementation in its model to a persistent simulation. If both assign nearly the same likelihood to orderly continuation under the same observation protocol, then normal physics tomorrow is about equally likely under either.

```text
P(E(t+1) | E<=t, persistent simulation)
    approximately equals
    P(E(t+1) | E<=t, persistent non-simulated world)
```

> [Continued coherence can strongly disfavor snapshots that predict little chance of continuation while doing little to distinguish two persistent models with matching predictions.](#argument-map?node=coherence-neutral-persistent){:.mapped-claim}

A simulated life may persist. A cosmology with no upstream implementation may produce momentary observers. Persistence and implementation vary independently in this comparison.

## The Boltzmann-brain stress test

Boltzmann brains sharpen the same problem. In some cosmological models, random fluctuations can produce isolated observers with apparently ordinary memories. If those observers dominate the relevant measure, the theory predicts that our orderly observations are profoundly atypical. That is generally treated as a pathology of the cosmological model or its measure, not as an attractive explanation of our evidence.[^boltzmann]

[Any proposed observer measure must explain why coherent histories are not overwhelmed by cheap, false-history observer-states.](#argument-map?node=boltzmann-snapshot-problem){:.mapped-claim}

Counting histories instead of moments may help, but it does not solve the problem automatically. We still need a rule that determines how duration, likelihood, implementation, and causal continuity contribute to `mu(H)`.

[Observer-history measure is a framework for stating the problem, not a finished answer.](#argument-map?node=measure-rule-unsettled){:.mapped-claim}

The same [evidence comparison]({{ '/when-evidence-beats-multiplicity/' | relative_url }}) applies regardless of whether the candidates were produced by a simulator or a natural fluctuation.

[^boltzmann]: Sean M. Carroll, [“Why Boltzmann Brains Are Bad”](https://arxiv.org/abs/1702.00850) (2017), develops the case that a cosmology dominated by observers arising from fluctuations fails as a successful account of our orderly data.
