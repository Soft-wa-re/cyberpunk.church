---
layout: post
title: "Can a Solar System Simulate a Planet?"
description: "How much of a world could one solar system compute exactly, just in time for a single reader?"
section: "What Has to Exist?"
order: 5
argument_graph: epistemic-map
argument_graph_view: can-a-solar-system-simulate-a-planet
tags:
  - Worked model
---

How much of Earth would have to run for one person to read this page?

Imagine a civilization a thousand years ahead of us with the resources of a solar system. Give it our physics for the sake of putting numbers on the question. If we’re [the people inside]({{ '/the-island-universe/' | relative_url }}), its computer has to run whatever makes us conscious, right down to the consequences of deciding to follow a link or close the page.

## Ten milliseconds

Give the computer ten milliseconds of its time for ten milliseconds of ours. That’s a choice of clock speed. Nothing here assumes that consciousness comes in frames.

In ten milliseconds [the Sun](https://arxiv.org/pdf/1510.07674#page=3) radiates about 3.83 × 10<sup>24</sup> joules. Suppose the computer can use every joule and pays 10<sup>−18</sup> joules for one reliable quantum operation, or gate. That gives it **3.83 × 10<sup>42</sup> gates**. Give it room to hold 10<sup>45</sup> quantum bits, or qubits, at once. These are generous assumptions about the host.

There is a temptation to divide that allowance by the number of atoms in a person. Add a gold bar. For its weight in a uniform Newtonian field, mass times field strength gives the exact answer. Ask where a crack will spread through that same bar and its mass tells us very little. Before pricing the reader we need to say what the reader can do.

## A reader gets to act

Take a cubic grid of qubits, all initially zero. In one step each can participate in a single gate, alone or with a neighbor. Include preparation of the scene and every control signal in the calculation. Choose a region *b* sites across and ask for its exact behavior throughout an interval. Let it contain the reader, including whatever makes the next decision. Every interaction allowed by the local rules inside that region is fair game.

Look backward from the last reading. In one step an influence can reach us from the next site. In two steps it can reach us from two sites away. After *D* steps [a box of width b + 2D covers every possible influence](#argument-map?node=local-circuit-budget){:.mapped-claim}. Run the entire box for *D* steps, reserving one gate slot per site per step. That costs *D* × (*b* + 2*D*)³ slots.

Now **change the schedule and keep the physics**. By the last step only gates touching the reader’s region can still matter. One step earlier, add a layer of neighbors. Two steps earlier, add two. Working forward, the part we need shrinks. Count every gate touching the required outputs, even if its other output falls outside the shrinking box. The same boxes cover all the reader’s intermediate decisions.

    Full box     D × (b + 2D)³
    Shrinking    b³ + (b + 2)³ + … + (b + 2D − 2)³

For a concrete comparison use a trillion steps a second and a central cube 10<sup>10</sup> sites across. These are parameters of an imaginary world. We have no estimate of either number for a human being. The point of holding them fixed is to see whether the same physical experiment can move from one side of a resource limit to the other.

| Interval | Whole box | Shrinking boxes | Solar gate budget |
| --- | ---: | ---: | ---: |
| 10 ms | 2.70 × 10<sup>41</sup> | 1.00 × 10<sup>41</sup> | 3.83 × 10<sup>42</sup> |
| 40 ms | 2.92 × 10<sup>43</sup> | 8.20 × 10<sup>42</sup> | 1.53 × 10<sup>43</sup> |

At forty milliseconds the first reservation exceeds the total budget. The second fits. Both fit the memory allowance. Neither guarantees that hardware could deliver the early, busiest layers in time. Even the first reservation could overprice the gates actually used.

## Can we do it again?

Why not run the ten-millisecond calculation four times?

The box was big enough to get its **center** right. At the edges we left out neighbors whose influence couldn’t reach the reader in time. Now they can. Starting afresh would quietly give us [a new exact starting state]({{ '/the-price-of-another-world/' | relative_url }}) for free.

For a fixed region in an unbounded grid, both reservations eventually grow like the fourth power of the duration. Four times the sunlight will hardly help when the work increases by a factor approaching 256. The [third lamp]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }}#the-third-reading) gives one reason that counting everything inside a causal boundary can still overprice a particular task.

Can the cost per second stay level? Imagine a stream of fresh particles passing through a lab. Each arrives independently, interacts once and leaves forever. The lab carries the effects forward. In [this quantum model](https://arxiv.org/pdf/2106.11974#page=25) we can stop following each departing particle and still get exact predictions for the lab, even if the particle leaves entangled with it. With fixed work per encounter, twice the time costs twice the work. Put a mirror in the path and we may need the particle back.

### How much notice does the mirror give us?

Send the particle on a ten-millisecond round trip. Let a reader close a shutter to keep it out, or leave it open to admit it. Suppose a computer can recover the returning state from a known preparation and intervening controls in three milliseconds of host time. For this example the two clocks run at the same rate.

If the shutter setting is fixed four milliseconds before arrival, the computer can wait for that decision. If the reader can change it until the last millisecond, the computer has to begin recovery while the shutter may still close. A rare request can force work on every trial. Keeping the joint state live would avoid that scramble if the host can afford the memory.

What if the outgoing particle was entangled with a qubit the reader kept? A fresh particle with the right local odds may fail the [paired test]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }}#how-often-must-we-get-the-sign-back). The three milliseconds have to buy a recovery that also fits the reader’s intervening actions. In some preparations there may be no such recovery from the information left behind.

<details markdown="1">
<summary>How a thousand minds, a coarse Earth and a planet of atoms compare</summary>

## Two prices for Earth

For comparison, a thousand brain models at 10<sup>18</sup> useful operations per mind per second and 10<sup>−15</sup> joules per operation would draw **one megawatt**. The rate is an assumption. It buys no guarantee of consciousness and includes none of the surroundings. [Sandberg and Bostrom on brain emulation](https://ora.ox.ac.uk/objects/uuid%3Aa6880196-34c7-47a0-80f1-74d32ab98788)

For a **coarse Earth** with ten billion inhabitants and a grid covering [Earth’s surface](https://www.nasa.gov/pdf/200173main_Lunar_Nautics_Guide.pdf#page=75), allow 10<sup>30</sup> classical operations per second and 10<sup>27</sup> live bits. At a cheaper 10<sup>−18</sup> joules per operation it draws 1 TW. It fits with sunlight and 10<sup>30</sup> bits of storage. How much of our experience it would miss is open.

For a **direct quantum calculation**, assign 100 logical qubits per atom and 100 gates per atom per femtosecond. At roughly 10<sup>50</sup> atoms that’s 10<sup>52</sup> qubits and 10<sup>67</sup> gates per second. [The host falls short](#argument-map?node=solar-simulation-capacity){:.mapped-claim} by about seven orders of magnitude in memory and 22 in gate rate. That prices a particular way of stepping through the planet. [Lloyd on local quantum simulation](https://doi.org/10.1126/science.273.5278.1073)

## What the host has to deliver

Capturing all sunlight gives us 3.83 × 10<sup>26</sup> watts. Spending 10% of the system’s mass over a millennium could instead supply about 5.7 × 10<sup>35</sup> watts at perfect conversion, with the remaining matter available for hardware. At the same gate cost even that scenario falls short of the chosen direct calculation. Lloyd’s physical ceiling lies above the workload, so this comparison leaves open whether some radically better architecture could deliver it. [NASA solar luminosity](https://nssdc.gsfc.nasa.gov/planetary/factsheet/sunfact.html) · [Lloyd on physical limits](https://arxiv.org/abs/quant-ph/9908043)

At 300 K, ideal radiators would need about **2,200 km²** to reject a coarse world’s 1 TW and **1.2 × 10<sup>33</sup> m²** to reject all the assumed power from the 10% mass-conversion scenario.

At 300 K the energy needed to erase one unknown independent bit is at least about 2.9 × 10<sup>−21</sup> joules, so the direct model’s mass-conversion power target would demand almost entirely reversible operations, much colder erasures, or some combination before other costs enter. [Bérut et al. on Landauer’s limit](https://www.nature.com/articles/nature10872)

</details>

A computer spread across a solar system also has a timing problem. If the host sends a question to a distant processor and needs the answer back within ten milliseconds, even light can travel only about 1,500 kilometres each way in that round trip. Slowing the whole simulation would give the host more time and energy per page. We would read at the same pace by our clocks.

## The cost of being able to go back

There is one price we can put on a reader’s freedom. Give her an archive of *n* independently set bits. Let her come back in ten years and ask for any one of them. If a single classical saved state is the only source of the answer and every pattern is possible, [it needs at least n bits](#argument-map?node=independent-record-capacity){:.mapped-claim}. Otherwise two different archives would leave the same state. Ask for a bit on which they differ. The same state would have to give two answers.

A million copies of one message are a different proposition. So is a message the host can calculate again from a shorter description. The host can trade storage for work if it still has the inputs and the time.

We have a price for preserving a freedom to inquire, and a schedule for providing a bounded piece of a world. To price a life like ours we would need to know how much new history each inquiry can demand, which of those demands share causes and what physical activity makes the inquirer conscious. Nothing in the mass of a reader supplies those numbers.
