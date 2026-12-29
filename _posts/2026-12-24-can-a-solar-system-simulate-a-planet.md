---
layout: post
title: "Can a Solar System Simulate a Planet?"
description: "How much of a world could one solar system compute exactly, just in time for a single reader?"
section: "The Physics of Creation"
order: 21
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

What fits? Take a world built out of qubits. Each step, a qubit can take part in one gate, by itself or with a neighbor. Start with independent qubits set to zero. All control signals travel through the same grid. Count the steps that prepare the scene as part of the calculation.

Mark one qubit whose reading we want. Go back one step and a neighbor could have affected it. Go back two and we have to allow for the neighbor’s neighbor. After *D* steps, [a box 2D + 1 sites across covers every possible influence on that reading](#argument-map?node=local-circuit-budget){:.mapped-claim}. Run the gates inside that box for all *D* steps. Even if we skip every gate crossing its boundary, we get the exact odds at the center. [How the calculation works]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }})

Give this world one step per femtosecond, or 10<sup>13</sup> steps in our ten milliseconds. Charge one gate per site per step, even for idle sites.

| Shape of the grid | Gates budgeted for the box | Fits the gate budget? |
| --- | ---: | --- |
| A line | 2 × 10<sup>26</sup> | Yes |
| A square grid | 4 × 10<sup>39</sup> | Yes |
| A cubic grid | 8 × 10<sup>52</sup> | No |

In all three cases the answer is one bit. In the last case even spending all the sunlight on that one bit leaves us short by a factor of about 21 billion for this schedule. [One experiment can sometimes skip much of what’s inside it]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }}#the-third-reading).

## A reader gets to act

Now ask for the exact behavior of a cube *b* sites across throughout the experiment. Suppose it contains the processes by which someone reads and decides what to do next. Allow any interactions the local rules permit inside it. In three dimensions we can cover the whole interval with **D × (b + 2D)³** gate slots. All the reader’s choices during that interval can play out inside the calculation.

Try a different world, with a trillion steps per second. Give its reader a region 10<sup>10</sup> sites across. We picked these numbers to see where the calculation breaks. We don’t know what size or step rate a human life requires. A change of step rate changes the physics we’ve specified. We can’t take the first world and skip 999 steps out of every thousand.

In ten milliseconds the calculation takes 10<sup>10</sup> steps. The box is three times as wide as the reader’s region. It holds 2.7 × 10<sup>31</sup> qubits and costs at most 2.7 × 10<sup>41</sup> gates. Both fit.

### Can we do it again?

At thirty milliseconds this same calculation still fits. At forty the reservation is over budget. Why can’t we just run the ten-millisecond calculation four times?

The box we ran was big enough to get its **center** right. At its edges we left out neighbors whose influence couldn’t reach the reader in time. Now they can. Starting afresh would quietly give us [a new exact starting state]({{ '/the-price-of-another-world/' | relative_url }}) for free.

Forty milliseconds takes four times as many steps in a box nine times as wide as the reader’s region. Compared with ten milliseconds that’s **108 times the gate slots for four times the sunlight**. A host could follow just the connections each decision actually uses and keep what it has already calculated. Whether that saves enough depends on how much new history each decision brings in.

Can the cost per second stay level? Imagine a stream of fresh particles passing through a lab. Each arrives independently, interacts once and leaves forever. The lab carries the effects forward. In [this quantum model](https://arxiv.org/pdf/2106.11974#page=25) we can stop following each departing particle and still get exact predictions for the lab, even if the particle leaves entangled with it. With fixed work per encounter, twice the time costs twice the work. Put a mirror in the path and we may need the particle back.

## Two prices for Earth

For comparison, a thousand brain models at 10<sup>18</sup> useful operations per mind per second and 10<sup>−15</sup> joules per operation would draw **one megawatt**. The rate is an assumption. It buys no guarantee of consciousness and includes none of the surroundings. [Sandberg and Bostrom on brain emulation](https://ora.ox.ac.uk/objects/uuid%3Aa6880196-34c7-47a0-80f1-74d32ab98788)

For a **coarse Earth** with ten billion inhabitants and a grid covering [Earth’s surface](https://www.nasa.gov/pdf/200173main_Lunar_Nautics_Guide.pdf#page=75), allow 10<sup>30</sup> classical operations per second and 10<sup>27</sup> live bits. At a cheaper 10<sup>−18</sup> joules per operation it draws 1 TW. It fits with sunlight and 10<sup>30</sup> bits of storage. How much of our experience it would miss is open.

For a **direct quantum calculation**, assign 100 logical qubits per atom and 100 gates per atom per femtosecond. At roughly 10<sup>50</sup> atoms that’s 10<sup>52</sup> qubits and 10<sup>67</sup> gates per second. [The host falls short](#argument-map?node=solar-simulation-capacity){:.mapped-claim} by about seven orders of magnitude in memory and 22 in gate rate. That prices a particular way of stepping through the planet. [Lloyd on local quantum simulation](https://doi.org/10.1126/science.273.5278.1073)

What would it cost to add a gold bar to the calculation? For its weight in a uniform gravitational field, mass times field strength gives the exact answer in Newtonian physics. No calculation of the motion of atoms inside the bar enters that answer. Ask how a crack will spread through it and the same mass tells us very little. There’s no price per kilogram we can read off from the planet calculation.

## What the host has to deliver

Capturing all sunlight gives us 3.83 × 10<sup>26</sup> watts. Spending 10% of the system’s mass over a millennium could instead supply about 5.7 × 10<sup>35</sup> watts at perfect conversion, with the remaining matter available for hardware. At the same gate cost even that scenario falls short of the chosen direct calculation. Lloyd’s physical ceiling lies above the workload, so this comparison leaves open whether some radically better architecture could deliver it. [NASA solar luminosity](https://nssdc.gsfc.nasa.gov/planetary/factsheet/sunfact.html) · [Lloyd on physical limits](https://arxiv.org/abs/quant-ph/9908043)

At 300 K, ideal radiators would need about **2,200 km²** to reject a coarse world’s 1 TW and **1.2 × 10<sup>33</sup> m²** to reject all the assumed power from the 10% mass-conversion scenario.

At 300 K the energy needed to erase one unknown independent bit is at least about 2.9 × 10<sup>−21</sup> joules, so the direct model’s mass-conversion power target would demand almost entirely reversible operations, much colder erasures, or some combination before other costs enter. [Bérut et al. on Landauer’s limit](https://www.nature.com/articles/nature10872)

A computer spread across a solar system also has a timing problem. If the host sends a question to a distant processor and needs the answer back within ten milliseconds, even light can travel only about 1,500 kilometres each way in that round trip. Slowing the whole simulation would give the host more time and energy per page. We would read at the same pace by our clocks.

An exact piece of a larger world fits the two budgets in our example. To put ourselves in it, we would need a calculation that can keep up with a reader who closes the page, goes away for ten years and comes back to check a claim. What did the host have to keep all that time? What can it work out when we return?
