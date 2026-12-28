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

Light that travels along two paths can interfere when the paths meet. A detector that leaves a reliable record of the route changes what appears on the screen.

How much of a quantum world can be left uncalculated without any available experiment noticing? The same tests apply to the world we observe and to a world we might build.

An island civilization has looked at another planet through telescopes for centuries. A probe finally drills into a rock, brings back a sample, and gives two laboratories crystals to date. For most of that history the planet only reaches the island through effects such as light and gravity. The rock gives its inhabitants another way to check the planet's past.

An approximation of the planet could keep enough detail to predict what the telescopes see while omitting features those instruments cannot resolve. That is an approximation to the same physics throughout the world. The practical difficulty is that the inhabitants can build a new instrument. The dated crystals might reveal a geological history that has to fit not only a new measurement but also centuries of old light.

## What can be left out?

**Locality limits what can arrive in time.** In the [discrete illustration checked in Lean](#argument-map?node=record-cone){:.mapped-claim}, a change at one site has to travel through neighboring sites before it can affect a distant reader. In some quantum lattice models the effect outside a similar region is small rather than exactly zero. A calculation can omit distant parts while keeping the error in a local reading below a stated tolerance. A model of the island could start with the light and gravity the inhabitants can measure. The relevant distances and time horizon change as the probe gets closer. [Childs and colleagues](https://arxiv.org/abs/1912.08854)

**Records can make alternatives safe to treat separately.** When the two paths leave perfectly distinguishable records, the screen alone shows no interference. A partial record can leave some interference intact. [The relative phase still matters](#argument-map?node=phase-memory){:.mapped-claim} if an experiment can undo the recording and recombine the paths. Undoing the only path record can restore the pattern. Undoing one copy leaves the others in place. Treating the routes separately works for experiments that cannot access that interference. The record matters because the photon interacted with the recording device, even if nobody ever reads it. [Englert](https://doi.org/10.1103/PhysRevLett.77.2154)

**Limited entanglement can make a state compact.** A hundred independent interferometers have a huge number of possible combined readings. Their independent states can still be described one device at a time. When parts are entangled, the description may need to carry [correlations shared across those parts](#argument-map?node=coefficient-sign){:.mapped-claim}. Vidal gives an efficient classical method for pure-state computations whose entanglement, in the sense his method requires, stays sufficiently limited throughout. A superposition can itself be fully specified. Keeping alternatives unresolved can take substantial work if an experiment may later bring them back together. Savings come from what need not be stored or evolved separately. [Vidal](https://arxiv.org/abs/quant-ph/0301063)

These are conditions for saving work under stated dynamics, available experiments, and an error tolerance. They give no general minimum cost for a quantum world.

## What can a joint experiment notice?

Two entangled states can give each lab the same random-looking readings. In one choice of experiment, the two readings always match for the first state and always differ for the second. [The paired readings can reveal which state the labs had](#argument-map?node=joint-record-access){:.mapped-claim}. If a shortcut merges the two states, it has to give one probability for agreement. The true probabilities are zero and one, so that shortcut misses by at least one half for one of the states. [When Two Labs Compare Notes]({{ '/when-two-labs-compare-notes/' | relative_url }}) shows how the Delft team used paired records to test a concrete account of our world.

Records can also change [which experiments inhabitants choose next](#argument-map?node=feedback-probe-budget){:.mapped-claim}. A crystal date could prompt a second assay, and a surprising result could be passed to a lab with better instruments. A model might recover missing detail from a saved state, or work with a compact description that predicts the new tests directly. Either way, what it predicts about the sample has to fit the older records as well as the new measurements. [Pollock and colleagues on accessible experiments and detectable memory](https://arxiv.org/abs/1801.09811)

**For the Created.** Our experiments can expose a missing correlation. Two accounts of our world that give the same odds to every experiment we can do leave us with the same evidence.

**For the Creators.** [An implementation can vary the detail it tracks](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} wherever it can still reproduce the effects inhabitants can test. For the island, that means carrying enough of the planet's past to support the probe as well as the telescope. The practical question is how much of that past can remain uncalculated and still give the inhabitants a rock they can study in ways the operator never anticipated.
