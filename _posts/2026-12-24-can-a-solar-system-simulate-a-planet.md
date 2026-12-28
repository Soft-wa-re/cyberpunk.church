---
layout: post
title: "Can a Solar System Simulate a Planet?"
description: "A thousand-year computing projection, two workloads for an Earth-sized world, and the value of a reusable checkpoint."
section: "The Physics of Creation"
order: 21
argument_graph: epistemic-map
argument_graph_view: can-a-solar-system-simulate-a-planet
tags:
  - Worked model
---

At the prices used here, something with our physics and one Solar System would have to approximate us to run an Earth-sized world in real time. A model of minds in a shared environment fits the illustrative budget. The atom-by-atom quantum calculation priced here misses it by many orders of magnitude. Those are comparisons for specified workloads and hardware. A different method or a host with different physics could change the result.

### A thousand minds and a shared world

A thousand brain models would draw **one megawatt** at 10<sup>18</sup> useful operations per mind per simulated second and 10<sup>−15</sup> joules per operation. A gigawatt installation would then have 999 MW for the surroundings, instruments, and overhead. The assumed work per mind is illustrative. Whether the resulting models would be conscious remains open. [Sandberg and Bostrom on the limits of brain-emulation estimates](https://ora.ox.ac.uk/objects/uuid%3Aa6880196-34c7-47a0-80f1-74d32ab98788)

A brain budget leaves the shared world to price. Its inhabitants have to see consistent surroundings and records, including when they build a new instrument. An illustrative grid with one square kilometre per horizontal cell, 100 layers, and 10<sup>4</sup> operations per cell every ten simulated seconds takes about 5 × 10<sup>13</sup> operations per simulated second. That covers an environmental model at the selected resolution. Chemistry, biology, and anything obtainable through a microscope need other calculations. [NASA surface area](https://science.nasa.gov/moon/by-the-numbers/)

## What fits at real time?

A **coarse world** with a modeled environment and ten billion inhabitants is priced at 10<sup>30</sup> useful operations per second and 10<sup>27</sup> live classical bits. At the illustrative brain rate, the ten billion minds account for 10<sup>28</sup> of those operations per second. The larger budget allows for other work and overhead. With 10<sup>30</sup> bits of host storage and solar power at the stated efficiency, one such world fits. Whether that model reproduces all the observations available to its inhabitants is a separate question.

A **direct quantum calculation** at the toy resolution costs 10<sup>52</sup> live logical qubits and 10<sup>67</sup> logical gates per second. The calculation assigns 100 qubits per atom and 100 gates per atom per femtosecond. A solar-powered host with the illustrative hardware density holds 10<sup>45</sup> qubits and, at 10<sup>−18</sup> joules per logical gate, supplies about 3.8 × 10<sup>44</sup> gates per second. That falls short by about seven orders of magnitude in memory and 22 in gate rate. [The model needs enough of both](#argument-map?node=solar-simulation-capacity){:.mapped-claim}. Its useful gates also have to reach the places that need them in time. [Lloyd on local quantum simulation](https://doi.org/10.1126/science.273.5278.1073)

## Energy is part of the price

A thousand years of improving hardware and algorithms could produce very different machines depending on the growth rate. Starting at 10<sup>18</sup> useful operations per second, a doubling every twenty years reaches roughly 10<sup>33</sup> before resource caps. A doubling every fifty years reaches only about 10<sup>24</sup> and falls short of the coarse workload. These extrapolations are scenarios. A benchmark floating-point operation and a logical quantum gate are different units, and the two workloads are priced separately.

A solar installation capturing all sunlight would collect about 3.83 × 10<sup>26</sup> watts. Spending 10% of the system’s mass over a millennium could instead supply about 5.7 × 10<sup>35</sup> watts at perfect conversion, with the remaining matter available for hardware. At the same hardware density and gate cost even that scenario falls short of the chosen direct calculation. Lloyd’s physical ceiling lies above the workload, so this comparison leaves open whether some radically better architecture could deliver it. [NASA solar luminosity](https://nssdc.gsfc.nasa.gov/planetary/factsheet/sunfact.html) · [Lloyd on physical limits](https://arxiv.org/abs/quant-ph/9908043)

At 300 K, ideal radiators would need about **2,200 km²** to reject a coarse world’s 1 TW and **1.2 × 10<sup>33</sup> m²** to reject all the assumed power from the 10% mass-conversion scenario.

At 300 K the energy needed to erase one unknown independent bit is at least about 2.9 × 10<sup>−21</sup> joules, so the direct model’s mass-conversion power target would demand almost entirely reversible operations, much colder erasures, or some combination before other costs enter. [Bérut et al. on Landauer’s limit](https://www.nature.com/articles/nature10872)

## When is it worth putting a civilization in software?

A researcher trying five variants could pay 100 work units for each fresh physical trial, or spend 250 once on a reusable setup and 40 per continuation. The virtual trials cost 450 versus 500. At four trials the decision reverses. [The break-even test](#argument-map?node=solar-checkpoint-native-comparison){:.mapped-claim} assumes comparable experimental results and a genuinely reusable checkpoint. An arbitrary unknown quantum state cannot be cloned, so preparing it again or otherwise supplying the required experiments belongs in the bill. [Wootters and Zurek](https://www.nature.com/articles/299802a0)

For our origins, the remaining question is what an approximation could leave out while still accounting for observations we can make. [The quantum comparison]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }}) asks what has to survive when inhabitants can combine records and choose their own experiments.
