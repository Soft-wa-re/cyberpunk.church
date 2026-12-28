---
layout: post
title: "The Island Universe"
section: "Computational Cosmology"
order: 6
argument_graph: epistemic-map
argument_graph_view: the-island-universe
---

Every morning two islands raise the same flag. Both fly red on Monday, blue on Tuesday, and red again on Wednesday.

They might be following identical calendars. They might also be exchanging instructions by radio. To someone who sees only the flags, both stories fit. The question is what further observation would tell an inhabitant whether the islands are causally coupled.

## Two bits and a hidden wire

Give each island one bit. Consider two possible laws for tomorrow.

* Keep your own bit.
* Take the other island’s bit.

Start with equal bits and the two laws agree forever. Start with different bits and the first law leaves them alone while the second swaps them. [Even an unlimited record of equal inputs misses the difference.](#argument-map?node=correlated-islands){:.mapped-claim}

The same blind spot can persist across a line of sites. Start with every bit off. A line whose bits stay put and a line that relays each bit one site toward the reader per step both look quiet. Set a distant bit at site *d*. An observer who reads only site zero can distinguish the two at step *d*, when the relay first delivers the pulse.

## When can we unplug the wire?

Suppose a deterministic rule updates the two islands together. Allow every combination of local states. Hold the first island fixed and vary the second through all its possible states. Does the first island’s next state ever change? Repeat the experiment in reverse.

[Two separate update functions exist exactly when neither output changes with the remote input.](#argument-map?node=island-factorization){:.mapped-claim} Each local input labels a set of joint states, and the local output must agree throughout that set. The [same criterion tests whether a checkpoint suffices]({{ '/the-price-of-another-world/#what-a-checkpoint-has-to-remember' | relative_url }}).

Applying the resulting functions step by step reproduces the joint evolution at every finite time. An engineer could use that factorization to represent the regions separately. An inhabitant with access only to the equal-state records could still miss a real connection.

This result allows the islands to start with matching calendars. It says nothing about how likely matching calendars are. It also gives no bound on how expensive the two functions are to evaluate.

A real cosmology may constrain which combinations of states are possible. The dummy input might then describe an impossible universe. Before using this test on physical regions we need to specify the allowed states and what each region is given at the start.

## When more islands repeat the same history

[Garriga and Vilenkin]({{ '/research/garriga-vilenkin-2001/' | relative_url }}) consider how histories might repeat in spatially separated regions. A finite model makes one route to repetition precise. Give every island the same deterministic rule and let each evolve independently from a complete local starting state. If there are more islands than possible starting states, [some pair has the same local trajectory at every finite time](#argument-map?node=spatial-seed-limit){:.mapped-claim}. Equal coarse records alone give no such result. An incoming signal, for example, can make two initially identical regions evolve differently.

An observer who can access only a projection of a world's state faces a related limit. If every available action gives the same projected update in two models, and they start from the same visible state, every sequence of those actions gives the same visible record. A new kind of observation or intervention would be needed to distinguish them. Repeated records, exact [replay]({{ '/the-price-of-another-world/' | relative_url }}), and additional [observer measure]({{ '/can-observer-measure-survive-optimization/' | relative_url }}) are separate questions.

[Next — The Architecture of Many Worlds →]({{ '/the-architecture-of-many-worlds/' | relative_url }})
