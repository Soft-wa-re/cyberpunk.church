---
layout: post
title: "The Architecture of Many Worlds"
description: "Could realities with different physical laws share the same quantum rules for combining possible histories?"
section: "What Has to Exist?"
order: 2
argument_graph: epistemic-map
argument_graph_view: the-architecture-of-many-worlds
---

Two ways for something to happen can give it **less** chance of happening than either way alone.

Send light through an instrument with two routes to the same detector. Block the upper route and the detector clicks about once in four trials. Block the lower one instead and it still clicks about once in four. Open both and the detector goes dark.

Where did the photons go?

## The missing photons

The instrument is an **interferometer**. Send in one photon, a single quantum of light, at a time. A half-silvered mirror gives it two routes. A second such mirror brings the routes together again. Put a detector at each exit, left and right. In our ideal experiment the left detector is dark. Every photon reaches the right one.

Quantum mechanics assigns each route to our detector a complex number called an *amplitude*. Picture it as an arrow. Its length tells us how large the contribution is. Its direction is called its *phase*.

When the routes leave no clue to tell them apart, add the arrows. The Born rule says to square the length of the result to get the probability of a click. In symbols, for amplitudes *a* and *b*,

    P = |a + b|²

Our two arrows each have length ½. Either alone gives ¼. Point them in opposite directions and they add to zero. Give the physicist a dial that adjusts the length of one route. Lengthen it by half a wavelength and its arrow turns around. Now the two add to one. The dark detector gets every photon.

That’s **interference**. We can see it with an ordinary beam of light. Send the photons through one at a time and the pattern builds up click by click.

Suppose we wanted to save work by flipping a coin at the first mirror and following only the winning route. Whichever route wins, a photon arriving by that route alone has even odds at the second mirror. Half the photons would reach the detector we know should be dark.

### When can we choose?

Remove the second mirror. Now a click identifies the route that led to it. Physicists call this *which-path information*. We can learn the route or bring the routes together to see interference. Could the photon have instructions at the entrance telling it which experiment to expect?

In a [delayed-choice experiment](https://arxiv.org/pdf/quant-ph/0610241#page=5), Vincent Jacques and colleagues used a random switch to choose between those arrangements. They placed and timed the switch so that even a light signal carrying the choice couldn’t reach the entrance in time for that photon. With the routes separate they saw an almost even split. With the routes recombined they saw the count swing from one detector to the other as they varied the phase.

An account that needs advance word of the switch setting at the entrance has a problem. The experiment gives us no reason to send a message into the past.

### What counts as a record?

Leave the second mirror in place. This time give the routes different tags. In [an experiment by Xiao-song Ma and colleagues](https://arxiv.org/pdf/1206.6578#page=4), the tag was the polarization of a second photon. Think of the horizontal and vertical directions selected by a polarizing filter. One went with the upper route, the other with the lower. The photons were **entangled**. Measuring the second photon one way could tell us which route the first took. Measuring it another way could reveal something a pair of matching labels would miss.

As long as the tags can be told apart perfectly, the first detector’s count no longer rises and falls as we change the phase. The route information can sit in the second photon unread.

The other measurement mixes the two tags. Either result leaves both routes equally possible. Sort the first detector’s clicks into two piles according to the second photon’s result. As we change the phase, the count in one pile rises just where the other falls. Put them back together and the pattern disappears.

That’s a **quantum eraser**. Erasing here means measuring the tag in a way that gives up the route information. Deleting a laboratory notebook afterward won’t do it. No earlier click changes. What we can see changes when we compare the two records.

A calculation could get every count right for the first detector alone and still fail this experiment. [The relative phase matters](#argument-map?node=phase-memory){:.mapped-claim} even when we have to look in the correlations to find it.

In an ordinary room, information about an event can spread into scattered light, air molecules and the apparatus. The loss of interference we can see locally as these records spread is an example of **decoherence**. Regaining access to all those correlations can become hopelessly difficult. That helps explain why we can usually treat recorded outcomes as separate possibilities. It leaves open which of them happen. [Schlosshauer on decoherence](https://arxiv.org/abs/quant-ph/0312059) · [Gell-Mann and Hartle on records]({{ '/research/gell-mann-hartle-1998/' | relative_url }})

## Change the physics

Take a free particle and attach it to a spring. We’ve changed the way it moves. We still add the arrows. In [Feynman’s sum over histories](https://doi.org/10.1103/RevModPhys.20.367), changing the forces changes the phases assigned to paths. The rule for combining them survives.

How much physics could we change before we had to give up the arrows?

**What if quantum mechanics is the “What If?” architecture of possible realities?** Worlds with different particles, constants, interactions, perhaps even different notions of space, might [share the rules for combining alternatives and composing systems](#argument-map?node=quantum-architecture-conjecture){:.mapped-claim}.

There’s a way to get at that question. Start a world without specifying a single particle. Say what its inhabitants can prepare, what they can do to a system and what they can find out by comparing measurements. How much of quantum mechanics have we already committed ourselves to?

### How much can we know about a pair?

Go back to the two photons. Imagine preparing identical pairs over and over under ideal conditions. Give me the first photon each time. I can try every measurement available to me and get exactly the statistics I’d get if somebody had tossed a coin to send it along one route or the other.

Give me its partner too and I can test for the interference hidden in the two piles. A coin choosing between the two tagged routes would have lost it.

There is something extraordinary here. We can have as complete a description of the pair as quantum theory allows, while the first photon by itself looks like the result of a lottery.

Call a state *mixed* if we can reproduce all its statistics by drawing lots among other states that differ on some test. A *pure* state cannot be made that way. Even a pure state can give random measurement results.

Now turn the example into a demand on a whole theory. **Every mixed state must be obtainable as part of a larger pure state.** For a fixed partner system, any two such ways of completing the state must be related by a reversible change to the partner alone. This is **purification**. It says a partner is possible. It leaves open whether, in a particular experiment, anybody made one.

Ordinary classical probability fails that test. A completely specified classical pair of coins might be heads and tails. Each coin then has a definite face. To give the first coin genuinely mixed odds we have to put uncertainty into the description of the pair too.

### How far does that get us?

[Chiribella, D’Ariano and Perinotti](https://arxiv.org/pdf/1011.6451#page=3) start with five requirements that classical probability also satisfies. Two are especially interesting for our experiment.

First, choosing a measurement later leaves the odds of an earlier result alone. Second, if two preparations of a pair differ in any observable way, we can find some trace of the difference by measuring the parts separately on repeated trials and comparing notes. This is called *local tomography*.

The other three concern which states we can tell apart with certainty, how far we can compress information without loss and what a fine-grained measurement on one partner tells us about the other.

Add purification to [all five requirements]({{ '/research/chiribella-et-al-2011/' | relative_url }}) and something remarkable follows. Within their framework, for systems whose states take finitely many numbers to specify, the authors recover the quantum rules for states, transformations and measurements. They still haven’t said whether our particle feels a spring.

Which demands could another physics do without?

- Keep the five and drop purification. Classical probability is back on the table.
- Keep purification and give up local tomography. [Quantum theory using only real numbers for amplitudes](https://arxiv.org/pdf/1005.4870#page=9) gives an example. Two laboratories could compare every kind of separate measurement and still miss a difference they could find by bringing the systems together.

Even the route to the result can change. [Lluís Masanes and Markus P. Müller](https://arxiv.org/pdf/1004.1483#page=5) use a different set of requirements. A key step in theirs is being able to move continuously and reversibly between pure states. They recover quantum theory without taking purification as a starting assumption.

So we have a sharper version of the conjecture. Which of these requirements would we expect to find wherever inhabitants can run experiments together? Why, for instance, should **every** difference in a joint state be discoverable from opposite ends of a telephone line?

This is where **Many Maths** meets **Many Physics**. Once we specify what can be known about the parts and the whole, we may have ruled out entire families of mathematics. The challenge is to explain why realities with different laws would share enough of those requirements to arrive at the same rule for combining possible histories.

## Who sees the result?

Go back to the original interferometer, with no tags. Set the dial so the two detectors have even odds. In [Everett’s account]({{ '/research/wallace-2012/' | relative_url }}), the physicist, her apparatus and her notebook participate in the same evolution. After a measurement there can be a physicist who recorded left and another who recorded right. Each remembers preparing the same experiment. [Branches emerge within one quantum state](#argument-map?node=emergent-branches){:.mapped-claim}. Their approximate boundaries give us no unique headcount. We still have to explain [why observers should expect the odds given by the Born rule](https://arxiv.org/abs/1405.7577).

That is Many Worlds within one physics. The conjecture about different physics would survive even if Everett were wrong.

Consider a rival picture. Once the alternatives leave records whose interference can never matter to any remaining experiment, use their weights as a **catalogue of possible continuations**. Pursue one. Take its outcome as given when working out what can happen next. On this proposal nobody lives in a history that never runs.

Suppose the left detector wakes the physicist and the right one lets her sleep. An operator [exploring variations on a history](#argument-map?node=worlds-as-history-search){:.mapped-claim} might want to see what she does in both cases. The operator would need a way to prepare both continuations. Everett gives us no switch for visiting a preferred branch. And [sampling a quantum trajectory](https://arxiv.org/pdf/1405.6694#page=10) in a calculation leaves open whether anybody experienced it.

## What could we tell?

Keep every left result and only half the right results. With one equally weighted report per retained trial, the surviving records should run two to one. A preference like that could betray itself. If the joint odds of everything we can check stay the same, [those experiments give us no way to identify an operator](#argument-map?node=formal-machinery-not-design-evidence){:.mapped-claim}.

How much work did it take to keep one history going? Return to the setting that made the left detector go dark. Give the dial just one other position, half a wavelength away. We can work out the answer once. At one setting every photon goes left, at the other every photon goes right. For as long as that’s the only experiment available, one bit telling us the setting is enough to choose the detector.

Now let the physicist stop the dial anywhere, mark the routes or send one of the photons to another lab. Our rule for choosing the detector no longer works. The mathematics tells us what odds each must give. It leaves us free to look for different ways of getting them.

Could a compact rule stand in for a catalogue of histories? When would individual amplitudes have to be calculated? Which details could wait, which could be approximated to a specified accuracy, and which could be left out altogether with no change in the answer?

[Just how much of the alternatives must be catalogued, represented, retained, or calculated to produce one coherent history?]({{ '/the-island-universe/' | relative_url }})
