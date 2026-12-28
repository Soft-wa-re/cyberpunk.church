---
layout: post
title: "In Defense of Simulating with Quantum Mechanics"
description: "What observed quantum physics would require of a simulation, and where an implementation might be able to save work."
section: "The Physics of Creation"
order: 18
argument_graph: epistemic-map
argument_graph_view: in-defense-of-simulating-with-quantum-mechanics
tags:
  - Quantum Mechanics
  - Simulation
---

An island civilization has looked at another planet through telescopes for centuries. A probe finally drills into a rock, brings back a sample, and gives two laboratories crystals to date. For most of that history the planet only reaches the island through effects such as light and gravity. The rock gives its inhabitants another way to check the planet's past.

How much of a quantum world can be left uncalculated without any available experiment noticing? The same tests apply to the world we observe and to a world we might build.

## Follow the experiment backward

Suppose the planet runs on a quantum circuit. Draw a line back from the first reading to the last operation that touched it. Follow every input of that operation back to its source. Keep going until we reach a state we know how to prepare.

That gives us a recipe. Run those operations forward in order. An operation on a separate wire with no route back into the reading can wait. Even if the wires are entangled, an ordinary reversible operation on the other wire alone leaves the odds here exactly unchanged. We still need the earlier work that entangled them. And we may need that other wire tomorrow.

This is one way to do [just-in-time calculation]({{ '/the-island-universe/' | relative_url }}). The [local rule in the argument map](#argument-map?node=record-cone){:.mapped-claim} shows how far an influence can travel in a fixed number of steps. [Evenbly and Vidal](https://arxiv.org/pdf/0707.1454#page=9) show operations outside a calculation dropping out exactly in a particular quantum network. Some continuous quantum models give only [a small error beyond a certain distance](https://arxiv.org/abs/1912.08854). That weaker result won’t buy us exact answers.

## The third reading

Can we skip work even **inside** that boundary? Here’s a thought experiment where we can count the saving.

Prepare three quantum bits in a state called a GHZ state. It combines 000 and 111 with equal weight and the same sign. Pass one of the bits through a million switches overnight. Each switch that’s on reverses the sign of the 111 part of the shared state, like shifting one route by half a wavelength in [the interferometer]({{ '/the-architecture-of-many-worlds/' | relative_url }}). Two reversals cancel. Any pattern of switch settings is possible.

In the morning, mix the two alternatives on each bit with a balanced splitter, then read each output on a lamp.[^lamps]

A lit lamp is a 1. Each row lists four equally likely results.

| Number of reversals | Possible readings |
| --- | --- |
| Even | 000, 011, 101, 110 |
| Odd | 001, 010, 100, 111 |

[Monz and colleagues](https://arxiv.org/pdf/1009.6126#page=2) used the balance between even and odd outcomes to study how well the two parts of a shared state could still interfere in real trapped ions.

Ignore the last digit of each result. The first two give 00, 01, 10 and 11 once each in either row. The same holds for any pair. So we can calculate the first two readings with two fair coin tosses and **zero switch lookups**. Save the answers. It even works if the first reading decides [which lamp we check next](#argument-map?node=feedback-probe-budget){:.mapped-claim}.

Now uncover the third. If the first two were 01, the last must be 1 for an even number of reversals and 0 for an odd number. Leave any switch unchecked and flipping that switch changes the answer. If our only access to the settings is to read them one by one, [all million are necessary](#argument-map?node=third-reading){:.mapped-claim}. A running tally would do, but keeping it would have done the work earlier.

Suppose the reader stops at two unless the first lamp lights. With no other use for the readings, that costs half a million lookups on average.

## What if a hundred people are watching?

Give them all the same two readings. If they all use the first lamp to decide whether to check the third, the average stays at half a million. They all ask or nobody does.

Now let each person independently flip a fair coin and ask for the third reading on heads. The only way to skip the work is for all hundred coins to come up tails. The chance of that is one in 2<sup>100</sup>. A hundred people still need only one calculation of the switches between them. They have all but guaranteed that somebody will need it.

Wire the [night alarm]({{ '/the-island-universe/' | relative_url }}) to ring for an odd total of lit lamps and we need all million before breakfast, even if the reader never checks a lamp.

In each case we get the exact odds for every combination of lamps the readers see. A classical lottery with the same table would give it too. What quantum mechanics supplies here is a physical way for a change in a shared state to escape every pair of readings. We counted only reads of the settings. Preparing and keeping them, running the observers and delivering the answers all cost extra.

## What has to survive?

A perfect record of which route a photon took removes interference from the screen alone. A partial record may leave some. [The relative phase still matters](#argument-map?node=phase-memory){:.mapped-claim} if we can undo the recording and recombine the paths. Undoing one copy leaves any others in place. [Englert](https://doi.org/10.1103/PhysRevLett.77.2154)

A hundred independent interferometers can be described one device at a time. When parts are entangled, the description may need to carry [correlations shared across those parts](#argument-map?node=coefficient-sign){:.mapped-claim}. Vidal shows how to do certain quantum calculations efficiently on an ordinary computer when the entanglement across each cut in a chain stays sufficiently limited throughout. Leaving something in superposition tells us very little about the cost of carrying it forward. [Vidal](https://arxiv.org/abs/quant-ph/0301063)

Start the experiment over with only two quantum bits, combining 00 and 11. Now the even row is 00 and 11, and the odd row is 01 and 10. Each lamp looks equally random either way. [The paired readings tell us which state we had](#argument-map?node=joint-record-access){:.mapped-claim}. If a shortcut merges the two states, it has to give one probability for agreement. The true probabilities are zero and one, so that shortcut misses by at least one half for one of the states. [When Two Labs Compare Notes]({{ '/when-two-labs-compare-notes/' | relative_url }}) shows how the Delft team used paired records to test a concrete account of our world.

Back on the island, the first date might prompt a second assay. [What the experimenters can do next](https://arxiv.org/abs/1801.09811) decides which correlations the calculation must preserve. [Varying the accuracy from place to place](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} is a separate proposal. The [Solar System calculation]({{ '/can-a-solar-system-simulate-a-planet/' | relative_url }}#ten-milliseconds) prices a region we can run exactly.

If our world works this way, we can bring a great deal of its past into the calculation by deciding to compare two samples. How much of a planet’s history did we just ask for when we brought home a rock?

[^lamps]: Each splitter sends 0 to an equal sum of 0 and 1, and 1 to their equal difference (the Hadamard operation). For an output with *k* lit lamps, the contribution from 000 is ¼ and the one from 111 is ¼ times (−1)<sup>k + r</sup>, where *r* counts reversals. They cancel or add to ½. Squaring gives probability zero or ¼. This assumes ideal, isolated operations until the final measurements and access only to the resulting records.
