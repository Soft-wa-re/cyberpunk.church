---
layout: post
title: "The Island Universe"
section: "Computational Cosmology"
order: 6
argument_graph: epistemic-map
argument_graph_view: the-island-universe
---

Every morning two islands raise the same flag. Both fly red on Monday, blue on Tuesday, and red again on Wednesday.

They might be following identical calendars. They might also be exchanging instructions by radio. Watching them agree tells us very little about the radio.

## Two bits and a hidden wire

Give each island one bit. Consider two possible laws for tomorrow.

* Keep your own bit.
* Take the other island’s bit.

Start with equal bits and the two laws agree forever. Start with different bits and the first law leaves them alone while the second swaps them. [Even an unlimited record of equal inputs misses the difference.](#argument-map?node=correlated-islands){:.mapped-claim}

## When can we unplug the wire?

Suppose a deterministic rule updates the two islands together. Allow every combination of local states. Hold the first island fixed and vary the second through all its possible states. Does the first island’s next state ever change? Repeat the experiment in reverse.

[Two independent update functions exist exactly when both answers are no.](#argument-map?node=island-factorization){:.mapped-claim}

To construct the first function, supply a fixed dummy state for the other island. The insensitivity test guarantees that any dummy state works. Repeat on the second island. Applying the resulting pair of functions step by step reproduces the joint evolution at every finite time.

This result allows the islands to start with matching calendars. It says nothing about how likely matching calendars are. It also gives no bound on how expensive the two functions are to evaluate.

A real cosmology may constrain which combinations of states are possible. The dummy input might then describe an impossible universe. Before using this test on physical regions we need to specify the allowed states and what each region is given at the start.

[Next — The Architecture of Many Worlds →]({{ '/the-architecture-of-many-worlds/' | relative_url }})
