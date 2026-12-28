---
layout: post
title: "In Defense of Simulating with Quantum Mechanics"
description: "What observed quantum physics would require of a simulation, and where an implementation might be able to save work."
section: "Computational Cosmology"
order: 9
argument_graph: epistemic-map
argument_graph_view: in-defense-of-simulating-with-quantum-mechanics
tags:
  - Quantum Mechanics
  - Simulation
---

Interference, quantum correlations, and stable records are features of the world we observe. Any proposed origin of that world has to account for them. A civilization trying to reproduce such a world has a related engineering question. Which parts of the quantum evolution can it approximate while keeping those observations intact?

Suppose an island civilization has looked at a planet through telescopes for centuries. Now it sends a probe. The probe drills into a rock, brings home a sample, and lets two laboratories date its crystals.

In one proposed implementation, the host spends centuries tracking the planet at lower fidelity than the island. The challenge comes when the crystals have to agree with the planet's atmosphere, the light that reached the old telescopes, and the geological history the laboratories can piece together. The operator can choose where to spend its resources. The physics still has to connect what the inhabitants do next with what has already happened.

There's a plausible architecture here. [Use the same physics throughout the world, and represent distant or weakly coupled regions only as precisely as their influence requires.](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} Quantum mechanics makes this idea more interesting than a policy of filling in detail when someone looks. A quantum implementation can carry phase and correlations forward, including those that matter to experiments the inhabitants have yet to choose.

## What do two paths cost?

Send a photon into an ideal, balanced interferometer. It can reach the final beam splitter by either of two paths. Halfway through, a path measurement would give each route with probability one half. If the paths stay coherent, changing their relative phase can send the photon to a different output detector. The probabilities halfway through were identical in both cases. [The part that mattered later was the relative phase.](#argument-map?node=phase-memory){:.mapped-claim}

Now let a small quantum memory record which route the photon took. For a perfect record, the two paths become correlated with orthogonal memory states. Leave that record in place and the photon alone loses its interference. A partial record can leave some interference intact. Undo the recording coherently before recombining the paths and the interference can return. That last step works if the memory held the only record. Once the route has also been written elsewhere, reversing the local memory leaves the other records intact. The credit for suppressing interference belongs to the physical interaction that made the record. A person reading it is optional. [Englert's treatment of interference and path information](https://doi.org/10.1103/PhysRevLett.77.2154)

| What the experiment allows | What the simulator must reproduce |
| --- | --- |
| Read the route and stop | The two route probabilities |
| Recombine coherent paths | The dependence of the output on relative phase |
| Undo a path record and then recombine | The joint evolution of photon and memory, including any remaining records |

The linked examples illustrate phase and residual interference using real rational amplitudes and product-form records. A quantum device can let the photon and memory interact as one joint system. It can carry the phase through the calculation without listing each path as a separate run. This is the engineering case Feynman made for simulating quantum physics with quantum systems. Lloyd showed how a programmable quantum device could approximate the evolution of systems governed by local interactions. That result concerns a specified model and accuracy. Preparing the state, implementing its evolution, controlling errors, and reading out what matters all still cost resources. [Feynman](https://doi.org/10.1007/BF02650179) · [Lloyd](https://doi.org/10.1126/science.273.5278.1073)

A hundred independent interferometers already have a huge number of joint route combinations. A conventional computer can still describe them compactly by tracking a hundred independent devices. [The important question is which correlations the model has to carry together.](#argument-map?node=coefficient-sign){:.mapped-claim} Vidal, for example, gives an efficient classical method for pure-state dynamics when the relevant entanglement remains sufficiently restricted throughout the evolution. That is a useful regime for a hybrid simulator. The size of an explicit list of possibilities would be a poor estimate of its actual bill. [Vidal](https://arxiv.org/abs/quant-ph/0301063)

## Where the detail goes

A superposition can be a fully specified quantum state. Lowering the resolution is a separate decision the simulator makes about which degrees of freedom to track. It has to preserve the joint effects those degrees of freedom can still have on the part of the world it keeps in detail.

Return to the island and its planet. While the inhabitants have telescopes, the exterior model must deliver the right light and gravitational effects, with records consistent across nights, instruments, and observers. The probe opens up another way for the exterior to affect the island. A useful approximation must now supply a sample whose properties agree with the observations that are already in the archives.

There is a small-scale precedent for deciding where to spend the work. In some quantum lattice models, a local disturbance has a limited reach over a finite time, up to a controlled error. A simulator predicting a local measurement can sometimes omit distant parts of the lattice and still meet a specified error tolerance. [Local propagation makes that sort of approximation possible.](#argument-map?node=record-cone){:.mapped-claim} It comes with a time horizon and a particular set of measurements. A prediction for one local observable gives much less assurance about tomorrow's joint experiment. [Childs and colleagues on local quantum simulation](https://arxiv.org/abs/1912.08854)

The distinction matters for the island. A coarse exterior may be able to stand in for the distant planet by carrying the correlations that can still reach the inhabitants. If the simulator throws away information that a later sample can reveal, it has to recover it from a retained state, reconstruct it from other records, or accept an error. **The cost of a region depends on what it can still do to the rest of the world.** A remote object can matter through a record that left it long ago. A small apparatus can be demanding if the inhabitants can reverse interactions and recover coherence that a simpler model discarded. [Pollock and colleagues on detectable quantum memory](https://arxiv.org/abs/1801.09811)

## What changes when the inhabitants choose the next experiment?

Take two Bell states that differ only by a relative sign. Each lab sees the same fair outcomes in the X basis. [When the labs compare their records, agreement or disagreement reveals the sign.](#argument-map?node=joint-record-access){:.mapped-claim} If the simulator merged the two states into one checkpoint, its one prediction for agreement would miss by at least one half for one of the preparations. It matters what the labs can do together.

There is a stronger test for separate processors. [In CHSH, two classical labs sharing a seed win at most three quarters of uniformly chosen setting pairs unless they get further access.](#argument-map?node=bell-coordination){:.mapped-claim} If a classical host grants itself joint access on a fraction of trials chosen independently of the settings, it needs at least about 41% of trials in that mode to reproduce the ideal score. This is a bound on one architecture. Shared entanglement provides a different resource with no live messages between the labs. [Experimental Bell violation](https://www.nature.com/articles/nature15759) · [Toner and Bacon on communication cost](https://arxiv.org/abs/quant-ph/0304076)

Feedback changes which probes are used. Imagine three readable bits. The first selects which of the other two you need. [Reading the selector first lets you finish in two reads, while a fixed schedule needs all three.](#argument-map?node=feedback-probe-budget){:.mapped-claim} A particular run uses fewer probes, even though a checkpoint that must serve every later query may have to retain both possible answers. In any world these inhabitants can investigate, they can remember earlier results and use them to choose later experiments or build better instruments. That is why a [budget for the minds]({{ '/can-a-solar-system-simulate-a-planet/#a-thousand-minds-and-a-shared-world' | relative_url }}) needs a separate budget for their access to the world.

## Can the operator choose which history to follow?

Suppose the operator cares about one island at the point when it can begin building autonomous machines. It might prepare a state near that transition, work backward to generate candidate pasts, or run several continuations forward. Unitary evolution is reversible given the full state. A description of a civilization at a transition is far less specific. Many underlying states fit the description, and the operator still needs a way to find ones with credible origins and futures. [Conditioning trajectories on an endpoint]({{ '/can-you-simulate-a-world-backward/' | relative_url }}) is a useful mathematical analogy. It leaves the cost of generating and checking a faithful history open. [Léonard on endpoint-conditioned histories](https://arxiv.org/abs/1308.0215)

In an Everettian picture, [records help alternatives become effectively separate histories](#argument-map?node=emergent-branches){:.mapped-claim}. A quantum host could simply let those correlations evolve in its hardware. Alternatively, a host that represents decohered alternatives separately might spend more on the histories it wants to follow. Those are different engineering choices. The second could save work when later interactions cannot recover the discarded coherence. If the operator favors particular outcomes when choosing what to continue, the resulting population of histories may also differ from the one predicted by ordinary quantum weights. An origin model that uses this policy would have to show how it changes the distribution of records available to inhabitants. An operator's choice of which runs to keep is a separate mechanism from decoherence in the modeled world. [Wallace on emergent branching]({{ '/research/wallace-2012/' | relative_url }}) · [Gell-Mann and Hartle on persistent records](https://arxiv.org/abs/gr-qc/9509054)

## Is branching a more general architecture?

One conjecture is that the quantum description points to a more general architecture of alternative possible histories, of which our observed history would be one instance. Everett gives an interpretation of how alternatives emerge under unitary dynamics. Extending that picture beyond the physics we observe, or making it an account of our origin, would require additional assumptions. The conjecture leaves open whether the alternatives arise in a world with an upstream implementation.

## What a builder could use

Quantum mechanics lets a model carry the correlations that give future interactions their answers. Locality and decoherence can make some of those correlations safe to approximate for a while. Together they make a world of uneven fidelity an intelligible engineering proposal. The advantage depends on the host, the accuracy required, and how much work the inhabitants can demand as they extend their reach. In the other direction, a specific implementation could fail if it loses a correlation inhabitants can test. An implementation and an unimplemented world that agree on the available joint experiments cannot be distinguished by those experiments alone.

The question I'd want to price is the probe's return. **How much of a planet's history can the simulator leave unresolved and still give its inhabitants a rock they can study in ways the operator never anticipated?** A convincing answer would tell us how much work a quantum world can defer while preserving the freedom of its inhabitants to find things out.

[Next — When Two Labs Compare Notes →]({{ '/when-two-labs-compare-notes/' | relative_url }})
