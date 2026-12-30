---
layout: post
title: "In Defense of Simulating with Quantum Mechanics"
description: "What observed quantum physics would require of a simulation, and where an implementation might be able to save work."
section: "What Has to Exist?"
order: 4
argument_graph: epistemic-map
argument_graph_view: in-defense-of-simulating-with-quantum-mechanics
tags:
  - Quantum Mechanics
  - Simulation
---

An island civilization has looked at another planet through telescopes for centuries. A probe finally drills into a rock, brings back a sample, and gives two laboratories crystals to date. For most of that history the planet only reaches the island through effects such as light and gravity. The rock gives its inhabitants another way to check the planet's past.

How much of a quantum world can be left uncalculated without any available experiment noticing? The same tests apply to the world we observe and to a world we might build.

## One point of view

Suppose we had the complete quantum state of the world. How much of it would we need to give one physicist her morning?

For a measurement confined to her laboratory **now**, there is a precise answer. Combine everything outside it into what physicists call the environment. The *reduced state* of the lab gives the probabilities of all measurements she can make there. Many different states of the world give exactly the same reduced state. [Preskill on subsystems](https://www.preskill.caltech.edu/ph219/chap2_15.pdf)

Here is the catch. Let one particle leave the lab, reflect off a mirror and return. It may be correlated with the apparatus it left behind. Two identical descriptions of the lab at noon can now predict different results at one o’clock once we supply the different correlations outside it. A complete account of what she can see now can be a very poor account of what she can do next.

## Follow the experiment backward

Suppose the planet runs on a quantum circuit. Draw a line back from the first reading to the last operation that touched it. Follow every input of that operation back to its source. Keep going until we reach a state we know how to prepare.

That gives us a recipe. Run those operations forward in order. An operation on a separate wire with no route back into the reading can wait. Quantum systems can be *entangled*, so that even a complete description of each part on its own leaves out facts about the pair. Even then, an ordinary reversible operation on the other wire alone leaves the odds here exactly unchanged. We still need the earlier work that entangled them. And we may need that other wire tomorrow. In a reversible calculation [even a record we erased can survive elsewhere]({{ '/where-does-erased-information-go/' | relative_url }}).

This is one way to do [just-in-time calculation]({{ '/the-island-universe/' | relative_url }}). The [local rule in the argument map](#argument-map?node=record-cone){:.mapped-claim} shows how far an influence can travel in a fixed number of steps. [Evenbly and Vidal]({{ '/research/evenbly-vidal-2009/' | relative_url }}) show operations outside a calculation dropping out exactly in a particular quantum network. Some continuous quantum models give only [a small error beyond a certain distance](https://arxiv.org/abs/1912.08854). That weaker result won’t buy us exact answers.

### Let the clock run

There’s a working version of this idea in [NetSquid]({{ '/research/coopmans-et-al-2021/' | relative_url }}), a simulator of quantum networks. Put a qubit in memory. Leave it there while a message crosses town. When the program next uses the qubit it can apply the noise accumulated during the wait. The longer the trip, the worse the memory can be, even though the computer left it alone.

This saves repeated updates if the whole wait has a cheap description. Now let the same wandering magnetic field affect two memories. Draw the disturbance independently for each and both may pass every check in isolation. Bring them together and we might discover that the disturbances were supposed to cancel in the difference. We could retain a common description of the field, or calculate its joint effect on both memories. The right unit to put aside for later has grown.

## The third reading

If we did the calculation frame by frame we could update the whole state between successive readings. For a closed system that update is reversible. For *n* quantum bits, or qubits, a full description of a pure state uses 2<sup>n</sup> complex amplitudes in the usual basis. Updating an explicit list, evolving a physical quantum register and finding a shorter calculation for one experiment are three different jobs. We chose the frames. Continuous physics does not owe us a clock tick.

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

### Who set the switches?

There is a loophole big enough to swallow the entire calculation.

Suppose the simulation itself is supposed to generate the settings as independent fair bits, and their **only** accessible consequence is whether the total is even or odd. Exactly half the patterns give each answer. One fair bit buys the correct distribution for the parity. With two more fair bits we can supply the entire row of lamp readings, without ever generating a million settings.

Even a later inspection of the switches need not defeat this particular shortcut. On first inspection of each new switch, draw a fair bit and remember it. When only one remains, its value is forced by the parity. Every complete pattern of the required parity has probability 1/2<sup>999,999</sup>, just as in the original conditional distribution. As the readers check more switches, the saving disappears one bit at a time.

Try that with settings fixed independently by another lab that kept its own record. We would have to agree with **their particular pattern**. And even in the first case, exactly sampling what a witness can check leaves a question about existence. If somebody spent the night setting those switches, where in the three coin tosses did that person live?

## What if a hundred people are watching?

Go back to the lab with a fixed pattern and no way to read it except one switch at a time. Give a hundred people the same two readings. If they all use the first lamp to decide whether to check the third, the average stays at half a million. They all ask or nobody does.

Now let each person independently flip a fair coin and ask for the third reading on heads. The only way to skip the work is for all hundred coins to come up tails. The chance of that is one in 2<sup>100</sup>. A hundred people still need only one calculation of the switches between them. They have all but guaranteed that somebody will need it.

Wire the [night alarm]({{ '/the-island-universe/' | relative_url }}) to ring for an odd total of lit lamps and we need all million before breakfast, even if the reader never checks a lamp.

In each case we get the exact odds for every combination of lamps the readers see. A classical lottery with the same table would give it too. What quantum mechanics supplies here is a physical way for a change in a shared state to escape every pair of readings. We counted only reads of the settings. Preparing and keeping them, running the observers and delivering the answers all cost extra.

## What has to survive?

A perfect record of which route a photon took removes interference from the screen alone. A partial record may leave some. [The relative phase still matters](#argument-map?node=phase-memory){:.mapped-claim} if we can undo the recording and recombine the paths. Undoing one copy leaves any others in place. [Englert](https://doi.org/10.1103/PhysRevLett.77.2154)

A hundred independent interferometers can be described one device at a time. When parts are entangled, the description may need to carry [correlations shared across those parts](#argument-map?node=coefficient-sign){:.mapped-claim}. Vidal shows how to do certain quantum calculations efficiently on an ordinary computer when the entanglement across each cut in a chain stays sufficiently limited throughout. Leaving something in superposition tells us very little about the cost of carrying it forward. [Vidal](https://arxiv.org/abs/quant-ph/0301063)

Prepare two qubits as an equal sum of 00 and 11, or as their difference. Send one out to the mirror and keep the other in the lab. When the traveler returns, use the same splitters and lamps as before. Now the even row is 00 and 11, and the odd row is 01 and 10. Each lamp looks equally random either way. [For these two preparations the paired readings tell us which state we had](#argument-map?node=joint-record-access){:.mapped-claim}. If a shortcut merges the two states, it has to give one probability for agreement. The true probabilities are zero and one, so that shortcut misses by at least one half for one of the states. [When Two Labs Compare Notes]({{ '/when-two-labs-compare-notes/' | relative_url }}) shows how the Delft team used paired records to test a concrete account of our world.

## How often must we get the sign back?

Send the travelling qubit down a delay line past eight switches. Each can reverse the sign, just as in the three-lamp experiment. Start with the plus pair. Another laboratory keeps the settings. Our computer can read them one at a time.

The physicist measures the first qubit with the splitter and copies the lamp reading into a permanent log. A controller reads the copy. Only now does it tell the returning instrument what to do.

* **Stop.** Let the partner disappear into a sealed absorber.
* **Read directly.** Leave out the splitter. Either answer is equally likely, whatever the first lamp showed.
* **Mix and read.** Put in the splitter. An even number of reversals means the lamps agree. An odd number means they disagree.

Two people each get a copy of the second answer if there is one. Nobody needs to retrieve the photon absorbed at the first lamp. The returning particle is its partner.

Here’s a way to run the experiment. Toss a fair coin for the first lamp and commit the result. Wait for the command. For a direct reading toss a fresh coin. For a mixed reading fetch the settings, work out whether the number of reversals is odd and use the first log to finish the pair. Send the **same** answer to both readers.

[We checked all nine rules](#argument-map?node=returning-pair){:.mapped-claim} the controller could use, three choices after dark and three after light. The computer can respond without knowing the rule. Always using a second coin looks convincing until the readers compare notes. With even parity and a mixed reading only after light, both lamps should light in half of all trials. Two coins give a quarter.

### The cost of waiting

Let the controller mix after light and read directly after dark. Give the computer twelve units per trial for setup, keeping the archive available, checking when signals can arrive, running the controller and delivering the records. Charge one more per switch. A computer that works out the sign in advance can do it in a single pass with one running bit. Both readers together cost **twenty**.

Suppose suspending the calculation costs two extra units and reopening it costs one. With time to fetch all eight switches after the call, a direct reading costs fourteen and a mixed reading costs twenty-three. That averages **eighteen and a half**. A computer that already waits for the call can do just as well.

Now give the computer time for only three switch reads after the call. Any unread switch could reverse the answer. It has to read five before it knows what the physicist will ask. Even the direct reading now costs nineteen. The average rises to twenty-one. We’d do better to calculate the sign in advance.

What if we tolerate mistakes? Keep the first coin fair. On calls where we have no clue to the sign, a fair guess splits the risk evenly between the two preparations. To keep the chance of two lights within one percentage point of the right value for **either** sign, we can guess on at most two trials in a hundred. [We need the sign on at least 96% of calls.](#argument-map?node=quantum-demand){:.mapped-claim} Anyone checking only the calls sees twice the error quoted for all trials.

These prices buy a sequence of records. To sustain [both versions of the laboratory]({{ '/the-architecture-of-many-worlds/' | relative_url }}#who-sees-the-result), carry the first lamp, its copy and the controller through the evolution together. In one history the apparatus mixes the returning qubit. In the other it reads directly. The half of the trials on which our program got to skip the switches has no obvious counterpart in the cost of evolving that whole state.

## Which machine would we use?

A quantum computer can keep the two qubits together in one state and carry out the actual measurement when asked. A classical computer could use the coin and file for this experiment. Give the labs more settings and that little recipe can fail. We could then calculate the required amplitudes from the circuit. [Bravyi, Gosset and Liu]({{ '/research/bravyi-et-al-2022/' | relative_url }}) give a way to draw a sample by revising bits as each gate is added. Those bits can change during the calculation. A number already written into a physicist’s notebook has to be treated as part of the experiment.

Even a small remaining circuit can be costly to calculate. Summing over the internal wires can leave a large table of possibilities along the cut between the part we’ve done and the part still to come. [Markov and Shi]({{ '/research/markov-shi-2008/' | relative_url }}) relate the cost to how narrow we can keep those cuts. And [Evenbly and Vidal]({{ '/research/evenbly-vidal-2014/' | relative_url }}) give a striking exception to the intuition that heavy entanglement always makes the job hard. In their branching network a local prediction can be cheap because the same smaller calculations recur. There is no reason for a pair of distant experimenters to confine themselves to that cheap question.

## An island with two shores

Send the second laboratory to another star. For fifty years a result recorded fifty light-years away cannot reach us by any ordinary signal. If the scientists there are among the people whose lives are being run, their measurements already matter to them. Local work on their side has its own deadlines. A radio transmission can later bring the two archives together. Any correlations required by their common preparation must survive the separation.

A civilization expands its reach in another way every time it builds an instrument that can decide for itself what to examine next. There can be far more active inquiries than conscious investigators. In a computation that follows actual causes, several inquiries can share earlier work. What matters is the union of the histories they call on, including the cost of keeping correlations available.

Back on the island, the first date might prompt a second assay. Suppose an unusual date is precisely what prompts the test. A method that almost always gets the first date right could still get nearly every follow-up wrong. To vary the detail safely, we could bound the chance of a mistake at each step **given what the scientists have seen**, and add those allowances over the investigation. Before they try a finer test, recover the relevant state from a saved preparation and the choices since then. Once an inaccurate date has persuaded them to throw a crystal away, extra precision tomorrow comes too late.

[What the experimenters can do next]({{ '/research/pollock-et-al-2018/' | relative_url }}) decides which correlations the calculation must preserve. [Varying the accuracy from place to place](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} is a separate proposal. The [Solar System calculation]({{ '/can-a-solar-system-simulate-a-planet/' | relative_url }}#ten-milliseconds) compares two ways of doing an exact calculation for a region of a model world.

If our world works this way, we can bring a great deal of its past into the calculation by deciding to compare two samples. How much of a planet’s history did we just ask for when we brought home a rock?

[^lamps]: Each splitter sends 0 to an equal sum of 0 and 1, and 1 to their equal difference (the Hadamard operation). For an output with *k* lit lamps, the contribution from 000 is ¼ and the one from 111 is ¼ times (−1)<sup>k + r</sup>, where *r* counts reversals. They cancel or add to ½. Squaring gives probability zero or ¼. This assumes ideal, isolated operations until the final measurements and access only to the resulting records.
