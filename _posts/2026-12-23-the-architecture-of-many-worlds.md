---
layout: post
title: "The Architecture of Many Worlds"
description: "How much of the quantum catalogue of possibilities actually needs to be calculated to sustain one coherent history?"
section: "Could quantum mechanics enable just-in-time reality?"
order: 10
argument_graph: epistemic-map
argument_graph_view: the-architecture-of-many-worlds
---

Suppose somebody is calculating the history we’re living through. At every turn quantum mechanics gives them a catalogue of things that could happen next.

**How much of that catalogue do they actually have to calculate to keep one history going?**

Try the smallest possible saving. A photon can get to a detector by either of two routes. Pick one and skip the other.

## The missing photons

Picture a square with a light source aimed at the bottom left corner. Send in one photon at a time. At that corner a slanted piece of glass called a **beam splitter** lets light pass straight through or reflects it through a right angle. Ours gives the two routes equal odds if we check which way the photon went.

Put ordinary mirrors at the top left and bottom right. Each turns the light toward the top right corner. There a second beam splitter brings the routes together. Light from either route can leave by either exit. Put a detector at each exit and call them L and R.

                         L
                         ↑
    mirror ────────── splitter ── R
       ↑                 ↑
       │                 │
    splitter ───────── mirror
       ↑
    source

That’s a **Mach–Zehnder interferometer**. Let’s work out how often L should click when both routes are open and nothing along the way tells them apart.

Quantum mechanics gives each route to L an *amplitude*. Picture an arrow. Its length tells us the size of the contribution. Its direction, called the *phase*, turns through a full circle for every wavelength the light travels. Reflections can turn it too. What matters here is the angle between the two arrows, their **relative phase**.

To get the probability of a click, add the arrows tip to tail and square the length of the result. That last step is the **Born rule**.

Block one route. Half the photons are lost at the block and half of those that get through reach L. That’s one in four, so the arrow for the open route has length ½. Block the other route instead and we get the same answer.

Now open both. Adjust one route until the arrows at L point in opposite directions. Walk half a step forward and half a step back. We’re where we started. The sum is zero and L never clicks.

At R, the way the second splitter reflects and transmits the light makes the two arrows line up at this very setting. Two halves make one. Every photon reaches R in our ideal instrument. Lengthen one route by half a wavelength and its arrow turns halfway around at both exits. Now L gets every photon.

That’s **interference**. Pick a route at the entrance and apply the ordinary fifty-fifty odds at the second splitter and we’d send half the photons to a detector that should never click.

### What counts as a record?

Take out the second splitter. Each detector now tells us which route the photon took. With this *which-path information* we get an even split however we adjust the length. [Vincent Jacques and colleagues](https://arxiv.org/pdf/quant-ph/0610241#page=5) switched between the two arrangements so late that news of the choice travelling at light speed couldn’t have reached the photon at the entrance.

We can also keep the second splitter and leave a record somewhere else. In a [quantum eraser experiment by Xiao-song Ma and colleagues](https://arxiv.org/pdf/1206.6578#page=4), a source produced pairs of photons. One went through the interferometer. The other carried a tag in its polarization, the property of light a polarizing filter selects. Horizontal went with one route and vertical with the other.

The two photons were **entangled**. With perfectly distinguishable tags, L and R each get half the clicks on average, even if nobody reads the tag. Turn the dial that changes the length of one route and the split stays fifty-fifty.

The second lab has a choice. It can read horizontal or vertical and learn the route. Or it can measure a different property of the polarization that mixes the tags. Call the two possible answers + and −. Either answer gives up all information about the route. That’s the *erasure*.

Here’s the surprise. Take the first lab’s log and circle every trial where the second lab got +. Look at the circled trials alone and the interference is back. As we turn the dial, L’s share rises and falls. In the uncircled trials it falls and rises. Together the two patterns cancel.

It can sound as though a later choice changed what happened to an earlier photon. Every entry in the first log stays put. Only when we match the entries do we see [where the phase information went](#argument-map?node=phase-memory){:.mapped-claim}.

## What could wait?

Suppose we live in an [attended world]({{ '/simulation-is-a-relationship/' | relative_url }}#attended-and-unattended-worlds). The first physicist has already seen L flash. The second lab has yet to choose what to measure. Could the host wait until then to calculate the second answer?

For this little experiment we can try it on paper. Give the host the preparation of the pair and the dial setting. Restrict the labs to the two measurements above. Here are three settings for an ideal eraser, with zero chosen so L goes with +.

| Extra distance on one route | Chance of + given L | Chance of + given R |
| --- | ---: | ---: |
| None | 100% | 0% |
| A quarter wavelength | 50% | 50% |
| Half a wavelength | 0% | 100% |

First toss a fair coin for L or R. Keep the result, the setting and a way to match the two photons. If the second lab asks for the route, give either route with equal odds. If it chooses erasure, use the column for the click already recorded.

At the first setting, half the pairs will be L with + and half R with − in the long run. At the last setting the pairings reverse. **The host can make exactly the same first calculation in both cases.** Forget which setting we used and the first log alone can never tell us how to finish the job.

That’s a small example of just-in-time calculation. It reproduces the statistics of these two records. The experiment leaves open how our world produces them. A host with access to both labs can draw the second answer when it’s needed. It never has to assign a definite route to every photon. We paid for the table in advance by working out the joint odds. For a larger experiment, getting those odds could be the expensive part.

And the second answer might be due long before anyone reads the log. If it sets off an alarm, the calculation has to account for the alarm too.

## Where can information go?

No test on the first photon alone can tell the entangled preparation from a coin toss that sends the photon down one route or the other. Yet actually using a coin to choose between the two tagged routes would lose the interference we just recovered. What would a description of the pair have to preserve?

A state that looks like a lottery among distinct preparations is called *mixed*. A state that can’t be made by such a lottery is *pure*. Our ideal pair can be pure even though each photon taken alone is mixed.

[Chiribella, D’Ariano and Perinotti](https://arxiv.org/pdf/1011.6451#page=11) turn this example into a principle called **purification**. Every mixed state can arise as part of a larger pure state. For a fixed partner, any two such completions are related by a reversible change to the partner alone.

Together with [five other requirements]({{ '/research/chiribella-et-al-2011/' | relative_url }}), that principle lets them [derive the quantum rules for states, transformations and measurements](#argument-map?node=quantum-reconstruction){:.mapped-claim} in their finite-dimensional framework. They start by asking what we can prepare, change and learn.

For us the distinction is between information we’ve lost sight of and information we can never retrieve. In a room, light scattered from an apparatus can carry a record into the surroundings. Interference becomes hard to see locally, a process called [decoherence](https://arxiv.org/abs/quant-ph/0312059). Purification tells us a partner is possible. It doesn’t put every scattered photon back within reach. Whether a calculation can safely forget a correlation depends on [which records can meet again]({{ '/research/gell-mann-hartle-1998/' | relative_url }}).

## Who sees the result?

Go back to the original interferometer, with no tags. Set the dial so the two detectors have even odds. In [Everett’s account]({{ '/research/wallace-2012/' | relative_url }}), the physicist, her apparatus and her notebook participate in the same evolution. After a measurement there can be a physicist who recorded L and another who recorded R. Each remembers preparing the same experiment. [Branches emerge within one quantum state](#argument-map?node=emergent-branches){:.mapped-claim}. Their approximate boundaries give us no unique headcount. We still have to explain [why observers should expect the odds given by the Born rule](https://arxiv.org/abs/1405.7577).

Here’s our conjecture for an attended simulation. Once the alternatives leave records whose interference can never matter to any remaining experiment, use their weights as a **catalogue of possible continuations**. Pursue one. Take its outcome as given when working out what can happen next. On this proposal nobody lives in a history that never runs.

Suppose L wakes the physicist and R lets her sleep. An operator [exploring variations on a history](#argument-map?node=worlds-as-history-search){:.mapped-claim} might want to see what she does in both cases. The operator would need a way to prepare both continuations. Everett gives us no switch for visiting a preferred branch. And [sampling a quantum trajectory](https://arxiv.org/pdf/1405.6694#page=10) in a calculation leaves open whether anybody experienced it.

## What could we tell?

Keep every L result and only half the R results. With one equally weighted report per retained trial, the surviving records should run two to one. A preference like that could betray itself. If the joint odds of everything we can check stay the same, [those experiments give us no way to identify an operator](#argument-map?node=formal-machinery-not-design-evidence){:.mapped-claim}.

In the eraser we replaced a list of possible pairs of laboratory histories with a little table. Even the table is optional. For any dial setting, the [rule for adding amplitudes](https://doi.org/10.1103/RevModPhys.20.367) lets us calculate the entry we need. Could a compact rule do the same for the next thing that happens to us? Could the work wait until a difference between possibilities has a consequence for somebody?

**Just how much of the alternatives must be catalogued, represented, retained, or calculated?**

[The Island Universe]({{ '/the-island-universe/' | relative_url }}) asks what happens when the physicist goes home and leaves the detector running.
