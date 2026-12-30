---
layout: post
title: "The Architecture of Many Worlds"
description: "What does a photon leave behind, and how many histories must a quantum world sustain?"
section: "What Has to Exist?"
order: 2
argument_graph: epistemic-map
argument_graph_view: the-architecture-of-many-worlds
---

A photon passes through a barrier with two narrow slits. A grain in the light-sensitive coating on the wall behind it absorbs the photon. A chemical change in that grain can last for years.

Send the photons through one at a time. As the marks accumulate, stripes appear. Close one slit and some of the dark places **get brighter**. By taking away a way to reach the wall, we’ve made it easier to get there.

The wall in this [two-slit experiment](https://www.feynmanlectures.caltech.edu/I_37.html) keeps an excellent record of **where** each photon arrived. Did anything keep a record of **which slit** it passed through? The distinction matters. A device that reliably marks the slit can wash out the stripes even if we leave its records in a locked room.

At the wall, each possible absorption site goes with a different physical change in the coating. This correlation alone leaves open why we find one mark in a particular place.

Now follow one mark forward. Light bouncing off the wall can carry news of it to a camera, then to two people who disagree about what the photograph shows. They can go back to the wall. A calculation of the photograph alone might give each person a perfectly good image and still fail the moment they go back together.

**Which possibilities have to stay in play, and what has to survive when they leave a record?**

We can simplify the puzzle by giving the photon just two places to arrive.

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

We can also keep the second splitter and leave a record somewhere else. In a [quantum eraser experiment by Xiao-song Ma and colleagues]({{ '/research/ma-et-al-2013/' | relative_url }}), a source produced pairs of photons. One went through the interferometer. The other carried a tag in its polarization, the property of light a polarizing filter selects. Horizontal went with one route and vertical with the other.

The two photons were **entangled**. With perfectly distinguishable tags, L and R each get half the clicks on average, even if nobody reads the tag. Turn the dial that changes the length of one route and the split stays fifty-fifty.

The second lab has a choice. It can read horizontal or vertical and learn the route. Or it can measure a different property of the polarization that mixes the tags. Call the two possible answers + and −. Either answer gives up all information about the route. That’s the *erasure*.

Here’s the surprise. Take the first lab’s log and circle every trial where the second lab got +. Look at the circled trials alone and the interference is back. As we turn the dial, L’s share rises and falls. In the uncircled trials it falls and rises. Together the two patterns cancel.

In a delayed-choice version we can store the first result before deciding how to read the tag. Ma’s team made a particularly interesting arrangement. The choice and the interference event were so far apart in space and so close in time that light couldn’t get from either event to the other. Different observers in relative motion can disagree about which came first.

Every entry in the first log stays put. Only when we [match the records](#argument-map?node=eraser-records){:.mapped-claim} do we see where the phase information went. What the second lab calls + or − matters. Simply throwing away the tag and keeping all the clicks gives us the same featureless split.

## What could wait?

To see what that buys us, try to simulate the experiment. Give a computer the job of supplying the two logs. Let it calculate the first lab’s answer first. Could it wait for the choice of measurement before calculating the other answer?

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

The calculation can have an order even when the physical events have no agreed order. A different computer could start with the tag result and draw the click conditional on it. Neither procedure gives a physicist at one end the power to set a dial and send a message to the other.

## Where can information go?

No test on the first photon alone can tell the entangled preparation from a coin toss that sends the photon down one route or the other. Yet actually using a coin to choose between the two tagged routes would lose the interference we just recovered. What would a description of the pair have to preserve?

A state that looks like a lottery among distinct preparations is called *mixed*. A state that can’t be made by such a lottery is *pure*. Our ideal pair can be pure even though each photon taken alone is mixed.

[Chiribella, D’Ariano and Perinotti](https://arxiv.org/pdf/1011.6451#page=11) turn this example into a principle called **purification**. Every mixed state can arise as part of a larger pure state. For a fixed partner, any two such completions are related by a reversible change to the partner alone.

Together with [five other requirements]({{ '/research/chiribella-et-al-2011/' | relative_url }}), that principle lets them [derive the quantum rules for states, transformations and measurements](#argument-map?node=quantum-reconstruction){:.mapped-claim} in their finite-dimensional framework. They start by asking what we can prepare, change and learn.

For us the distinction is between information we’ve lost sight of and information we can never retrieve. In a room, light scattered from an apparatus can carry a record into the surroundings. Interference becomes hard to see locally, a process called [decoherence](https://arxiv.org/abs/quant-ph/0312059). Purification tells us a partner is possible. It doesn’t put every scattered photon back within reach. Whether a calculation can safely forget a correlation depends on [which records can meet again]({{ '/research/gell-mann-hartle-1998/' | relative_url }}).

## A fact for whom?

Suppose a colleague photographs the wall while we wait outside. In [Carlo Rovelli’s account]({{ '/research/rovelli-1996/' | relative_url }}), the mark can be definite relative to the camera while we still use a quantum description of the pair. The camera qualifies by interacting with the wall. It needs no opinion about the photograph.

There are two questions we can put to the camera. Does the image tell us which grain changed? Can we safely treat that answer as settled when predicting **our** next experiment? [Di Biagio and Rovelli]({{ '/research/di-biagio-rovelli-2025/' | relative_url }}) use information about a particular variable to make the first question precise. Their [earlier work on stability]({{ '/research/di-biagio-rovelli-2021/' | relative_url }}) helps with the second. If we can only read the image, ordinary odds for the different marks may work beautifully. Give us enough control to undo the recording, including the light that escaped the room, and those odds can fail.

[Ormrod and Barrett]({{ '/research/ormrod-barrett-2024/' | relative_url }}) ask which events can consistently belong to a history relative to a chosen collection of systems. They look for places where one set of alternatives can interfere with another. That suggests a discipline for anyone attempting a catalogue. Before we enter two answers on the same page, say how someone could come to possess both.

## Who sees the result?

Go back to the original interferometer, with no tags. Set the dial so the two detectors have even odds. In [Everett’s account]({{ '/research/wallace-2012/' | relative_url }}), the physicist, her apparatus and her notebook participate in the same evolution. After a measurement there can be a physicist who recorded L and another who recorded R. Each remembers preparing the same experiment. [Branches emerge within one quantum state](#argument-map?node=emergent-branches){:.mapped-claim}. Their approximate boundaries give us no unique headcount. We still have to explain [why observers should expect the odds given by the Born rule](https://arxiv.org/abs/1405.7577).

If we want to implement **that** world, the morning after the experiment matters on both sides. Imagine that the L physicist sends her findings to a friend and the R physicist spends the day rebuilding the apparatus. Each day contains decisions and new records. An exact implementation of the joint state must carry both developments, even if the two physicists can never compare diaries. A quantum device could evolve a common preparation through one sequence of operations controlled by the detector. It need never launch two classical programs. Reading both diaries out to a third party is another physical task.

Could that make a world astonishingly prolific? Suppose each physicist builds a machine that creates a mind. Now there are new candidates for experience within each history. If instead the same photograph scatters light in a thousand directions, we have many [ways to learn about one event]({{ '/research/blume-kohout-zurek-2006/' | relative_url }}). Which change deserves more weight in [a census of lives]({{ '/how-many-times-did-yesterday-happen/' | relative_url }})?

There is a less demanding project an [operator]({{ '/simulation-is-a-relationship/' | relative_url }}#attended-and-unattended-worlds) might choose. Once interference cannot affect any allowed experiment, take the weights as a **catalogue of possible continuations** and sample one. This is our conjecture about providing one history. Its inhabitants might have exactly the right expectations about their own diaries. It leaves out the other physicist’s day if experience requires execution.

Suppose L wakes the physicist and R lets her sleep. An operator [exploring variations on a history](#argument-map?node=worlds-as-history-search){:.mapped-claim} might want to see what she does in both cases. The operator would need a way to prepare both continuations. Everett gives us no switch for visiting a preferred branch. And [sampling a quantum trajectory](https://arxiv.org/pdf/1405.6694#page=10) in a calculation leaves open whether anybody experienced it.

## What could we tell?

Keep every L result and only half the R results. With one equally weighted report per retained trial, the surviving records should run two to one. A preference like that could betray itself. If the joint odds of everything we can check stay the same, [those experiments give us no way to identify an operator](#argument-map?node=formal-machinery-not-design-evidence){:.mapped-claim}.

We can ask a wider [question about architecture](#argument-map?node=quantum-architecture-conjecture){:.mapped-claim}. Change the masses of the particles or the forces acting on them. Could the rules for combining systems, adding amplitudes and passing on records stay the same? We can write down many such quantum models. A world of ordinary lotteries can also keep consistent records. To explain why the quantum rules recur we need a reason for a stronger requirement, such as purification, to hold across those changes.

In the eraser we replaced a list of possible pairs of laboratory histories with a little table. Even the table is optional. For any dial setting, the [rule for adding amplitudes](https://doi.org/10.1103/RevModPhys.20.367) lets us calculate the entry we need. Could a compact rule do the same for the next thing that happens to us? Could the work wait until a difference between possibilities has a consequence for somebody?

**Just how much of the alternatives must be catalogued, represented, retained, or calculated?**

[The Island Universe]({{ '/the-island-universe/' | relative_url }}) asks what happens when the physicist goes home and leaves the detector running.
