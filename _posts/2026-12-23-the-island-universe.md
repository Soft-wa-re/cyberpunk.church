---
layout: post
title: "The Island Universe"
description: "Which effects make a calculation due, and who might a host choose to sustain?"
section: "What Has to Exist?"
order: 3
argument_graph: epistemic-map
argument_graph_view: the-island-universe
---

A detector has been running all night in an empty lab. At breakfast a physicist opens the log on her phone. There was a pulse at 2:14. She calls a colleague who has a second instrument across town.

How much of the night had to happen for those two people to have this conversation?

## What makes work due?

Imagine running the town on a computer. Give each instrument a clock and a list of things it can affect next. A sealed instrument might send nothing out until a timed shutter opens. Leave its calculation at midnight, with the starting state and instructions for advancing it. Meanwhile another instrument can keep the whole town busy.

When the shutter opens, work back from the light that comes out. Which earlier settings, incoming signals and stored readings can change it? Find the last point where we have them all. Run the missing steps from there, once for everyone who needs the same result. If two instruments shared a source, keep what we know about them **together**. When the beams meet, two lists of plausible readings may be useless.

The shutter gives us something valuable for free in this example. We know when to come back. If a pulse inside the box can open it early, we need to predict the pulse, keep the detector running or find some other way to guarantee silence. That’s part of the cost of finding out what can wait.

A computer could finish calculating the town’s midnight long after it has worked out somebody else’s breakfast. The clocks, messages and memories **inside** the town still have to fit together. An operator of an [attended world]({{ '/simulation-is-a-relationship/' | relative_url }}#attended-and-unattended-worlds) might [give conscious lives priority](#argument-map?node=reachable-world-scenery){:.mapped-claim}. Even then, a wire can decide when the calculation is due.

## What woke her up?

Give the detector an alarm. Suppose it wakes the physicist as soon as the pulse arrives. Now the calculation has to reach her at 2:14.

Disconnect the alarm. Suppose the only consequence of the pulse is an entry in the log, and the rest of the night can be worked out independently of that entry. Now the calculation of the pulse can wait until breakfast. If she deletes the log unread and nothing else ever depends on the result, that calculation can go undone forever.

The difference between the two nights is a wire.

In the first case the world comes looking for her. In the second she goes looking for it. A host that simply waits for her to ask a question will let her sleep through the alarm.

Now leave the alarm connected on a night when it never rings. Before the physicist can sleep through to morning, the host has to get the silence right. How much of the night’s physics did it have to calculate just to do that?

## Whose morning?

[Campbell and colleagues]({{ '/research/campbell-et-al-2017/' | relative_url }}) make a distinction between a machine detecting something and the information reaching a player in a simulation. Here the physicist herself is part of the calculation. Keeping her alive through the night, dreams and all, is part of the job. On this proposal consciousness gives the host a way to set priorities. The detector works by the same physics whether she’s awake or asleep.

Suppose the pulse turns a telescope that records a second event an hour later. With the alarm disconnected, the telescope still has to turn at 2:14 **in her history**. If the whole sequence stays isolated until breakfast, the host could calculate it then, in order.

Now give the other physicist the night shift. He sees the first reading, sends a command to turn the telescope back and calls her to say what he’s done.

The first reading was due when **he** saw it. His decision changes where the telescope will be pointing an hour later. And before she’s made a single inquiry, his call has brought his night into hers.

## The bill for the night

Put the detector on a computer and give its work a price. Four units to calculate the pulse. Two apiece to write a copy in each lab. A remote instrument takes nine more to combine its copy with another reading. Comparing its answer with the first lab’s log costs three.

| What the physicists ask for | Work |
| --- | ---: |
| The first log | 6 |
| Both logs, starting over for each | 12 |
| Both logs, calculating the pulse once | 8 |
| Both logs and the comparison | 20 |

This is **causal lazy evaluation**. Start with the records due to the inhabitants, follow their dependencies back to what’s already known and do the missing work in order. [In this finite model](#argument-map?node=demand-schedule){:.mapped-claim} the two logs agree with a full run for every input. Think of the money we saved on the pulse and the money we saved on the instrument separately. Even if both logs are always opened, we can share the pulse. The instrument’s twelve units of work, including the comparison, may simply come due later.

Suppose keeping the sources ready and finding the right work costs three extra units every night. If the physicists ask for the comparison three mornings out of four, that’s eight for the logs, three in overhead and an average of nine for the comparison. We’ve spent the full twenty. If they ask every morning we’ve made things worse.

There’s a way to lose even on a cheap night. Suppose the second lab is about to send an early warning. Before advancing the town clock to breakfast, a computer responsible for the town needs some assurance that no such warning can still arrive before breakfast. [Distributed simulations]({{ '/research/misra-1986/' | relative_url }}) sometimes send a message promising exactly that. How much of the instrument’s work must the second lab do before it can make the promise?

What if the detector’s past helps decide which event happens next anywhere in the world? [Cortês and Smolin]({{ '/research/cortes-smolin-2014/' | relative_url }}) explore laws that choose new events by comparing causal pasts. Under a rule like that, we might have to examine the island just to learn whether it can stay isolated.

## How far back?

Where did the host get the night shift, the telescope or the friendship that makes a call at that hour forgivable?

**An executed world.** Start earlier and let the physics run. Yesterday’s conversation, the decision to work late and the alignment of the instruments all have a common past. If [a saved state from midnight]({{ '/the-price-of-another-world/' | relative_url }}) carries everything that can still matter, the host can pick up there. Somebody has already done the work of getting to midnight.

**A generated world.** Start at midnight. Imagine an AI capable of constructing a physical state for the town, complete with working instruments, two people who remember yesterday’s conversation and a message on both phones arranging the shift. Perhaps [neither of them lived through yesterday]({{ '/continued-coherence-and-the-snapshot-problem/' | relative_url }}). How much of yesterday can the host leave open? A word neither friend remembers might survive on a recording. A word they both remember might have changed what one of them did next. The present has to support the lives that go on from here, including any attempt to investigate yesterday.

**A hybrid world.** Suppose the two physicists have been living and working together for years. Last month they ordered a new instrument from overseas. Could the host generate the factory and its history when the order goes in, then run the instrument in full detail from the day it’s switched on? The model number is in a catalogue they already own. A serial number may be on a customs form. The calibration may depend on a standard in another lab. If the host takes the factory from one earlier history and the town from another, what has to agree at the join?

A generator might be able to supply the instrument without ever calculating a day on the factory floor. Even its flaws would have to occur at the right rates for that factory and model. Would generating it faithfully still be cheaper?

## The hundred and third photon

Here’s a small version of that problem. Use the two labs for a calibration run. Send a hundred photons, one at a time, into a balanced splitter. One output leads to each lab. Assume independent trials, no losses and perfect detectors. [Grangier, Roger and Aspect](https://courses.physics.illinois.edu/phys513/sp2019/reading/week1/GrangierSinglePhoton1986.pdf) studied the tendency of a single photon to give a detection on only one side of a splitter. In our ideal experiment exactly one detector clicks on each trial.

Generate the first log. It shows 52 clicks. Generate the second independently. It shows 51. Both look perfectly respectable until the physicists get on the phone.

Even changing 51 to 48 might leave a mess. What if both detectors claim photon number seven?

Suppose the host is free to generate both logs and so far only the totals matter. Draw one number with the odds of getting that many heads in a hundred fair coin tosses. Say the night physicist gets 52. His colleague gets 48.

If they later ask **which** photons arrived, pick 52 of the hundred trial numbers at random for him and give her the rest. Every set of 52 is equally likely, just as it would be if we’d tossed the coins and counted 52 heads. We can get the exact distribution of paired logs without settling a single trial number in advance.

Now suppose the night physicist wired his detector to turn the telescope if it clicked on trial seven. He’s already spent an hour looking at the star it turned toward. Number seven is spoken for. If his total is 52, that leaves 51 clicks to place among the other 99 trials. [The totals alone no longer suffice.](#argument-map?node=checkpoint-sufficiency){:.mapped-claim}

There’s a harder question about the same shortcut. Who spent that hour looking at the star? A host that starts with his memory of it has solved a different problem from one that carried him through the hour.

## Where the island ends

Imagine a host generating an island in an ocean it’s been running for centuries. It could generate the ocean too, then start calculating each wave in detail as it approaches the harbour. Either way, the tide gauge had better agree with yesterday’s harbour records. If water flows inland, it has to come from somewhere. Energy and momentum crossing the shore have to balance under the world’s conservation laws.

The boundary can be harder to draw in a quantum world. Give each lab one of [the two photons in the quantum eraser]({{ '/the-architecture-of-many-worlds/' | relative_url }}#what-counts-as-a-record). A pair of lists of clicks for one experiment may be useless if the physicists can still choose how to measure the photons. If the host discards the relation between the two photons after getting the first lab’s odds right, where will the two interference patterns come from when the labs sort their results? [Some ways of running the labs separately already fail in our world.]({{ '/when-two-labs-compare-notes/' | relative_url }})

Suppose our island extends wherever we can go or send a probe. A far shore we see through a telescope might cost only what it takes to calculate the light and other effects reaching us. The day we land, we can drill into the cliffs and compare the rock with sediments that have washed up on our beach for centuries. Our reach extends backward as well as outward.

Stephen Baxter’s [planetarium hypothesis](#argument-map?node=baxter-planetarium){:.mapped-claim} proposes an artificial universe made to look empty. How far could we spread before a perfect simulation ran out of resources? [Baxter estimated]({{ '/research/baxter-2001/' | relative_url }}) that a coherent human culture spanning about 100 light-years would exceed any conceivable generator’s capacity.

We can also extend our reach without leaving home. A physicist connects a wire to an alarm. Her phone never rings.

[How much of the world did she just put to work while she slept?]({{ '/in-defense-of-simulating-with-quantum-mechanics/' | relative_url }}#the-third-reading)
