---
layout: post
title: "The Price of Another World"
section: "Whose History?"
argument_graph: epistemic-map
argument_graph_view: the-price-of-another-world
---

Three researchers want different continuations of the same simulated day. They can run the common past three times or [save it once at midnight]({{ '/how-many-times-did-yesterday-happen/' | relative_url }}). Reaching midnight costs forty units of work, and the three continuations cost five, fifteen, and thirty. They have a hundred units available.

Running all three from scratch costs 170. Saving midnight once and spending eight units on storage and copying brings the bill down to 98.

The saving depends on doing the same experiments from the saved state. The bill has two parts worth checking, the work to reuse that state and the information it has to retain.

## The part of the bill that disappears

Let *P* be the work of running the common past and *O* the total overhead of sharing it. For at least one experiment, both schedules pay the entire bill for the continuations. [Those costs cancel even when each experiment costs a different amount.](#argument-map?node=checkpoint-savings){:.mapped-claim}

    Work saved = (N − 1) × P − O

For three experiments, sharing the past avoids eighty units of work. At eighty units of overhead the schedules tie. Above eighty it is cheaper to start again.

The calculation assumes both schedules do the same work after the fork and that the shared schedule starts each run from a copyable classical state. An arbitrary unknown quantum state cannot be cloned. If the experiment needs such a state, the cost of preparing it again belongs in the comparison. [Wootters and Zurek on no-cloning](https://www.nature.com/articles/299802a0) A shared storage bottleneck that slows every experiment needs to be charged somewhere. We are measuring work, not the time until the last experiment finishes.

## What a checkpoint has to remember

Suppose three weather archives use only two labels for their pasts. Two must share a label. If every pair of past label and future outcome is distinct, some repeated label must be followed by different outcomes.

| Region | Past label | Tomorrow |
| --- | --- | --- |
| 1 | A | Rain |
| 2 | A | Clear |
| 3 | B | Clear |

[A label suffices for deterministic replay exactly when equal labels require equal outputs.](#argument-map?node=checkpoint-sufficiency){:.mapped-claim} A decoder given only A cannot return both rain and clear. If the first two rows both ended in clear, the one shared label would suffice for this task. A fuller state, a branch identifier, or a saved random seed could supply the missing information in another task.

Imagine a line of bits starting at site zero. Each site's next value depends only on sites up to *r* away, so the first *h* steps of readings at site zero require only the initial bits through site *hr*. For a rule that relays each bit one site to the left per step, site zero reads a new starting bit each time, including its own at time zero. An exact checkpoint for the first *h* steps must distinguish all 2<sup>h + 1</sup> patterns of those bits. This gives the information needed for that readout. Other experiments can need different records.

## Can two histories share tomorrow?

Suppose the three researchers change the weather in town at midnight. All three ask for the same reading from a distant telescope at one in the morning. If the instrument began in the same state and nothing from town could reach it by one, we could calculate the reading once. The [two logs on the island](#argument-map?node=demand-schedule){:.mapped-claim} show how to charge shared work even after other parts of the histories have diverged.

There is a catch even with an ordinary coin. If the researchers want three independent trials of a telescope with a random fault, giving everyone the same fault will spoil their estimate of how often the results disagree. We could share the calculation of the fault rate and draw three times. If instead they are arguing over what a **particular** telescope recorded last night, three independent draws would spoil the experiment.

For a quantum telescope we might share a recipe for calculating joint odds while needing different answers in different runs. A distant reading can look equally random each time and have a different relation to a record in town.

The [returning pair](#argument-map?node=returning-pair){:.mapped-claim} puts a number on the difference. A budget of 740 units pays for 37 full passes at twenty each. The alternative costs fourteen or twenty-three with equal chances. Forty trials fit if at most twenty expensive calls come in. Promising forty in advance would be reckless. Only 32 are guaranteed.

There’s a middle course. Start another trial whenever we still have twenty-three units. Subtract the actual bill after each call. Working back from balances below twenty-three, where no more trials fit, average the answers for the two possible remaining balances and add one for the trial just completed. With independent trials that gives **about 39.36 completed experiments on average**. We can do a little better. With twenty-two units left we could still afford a full pass. At each balance, before seeing the next lamp, choose the affordable method with the better expected return. The average rises to **39.59**. The worst case still gives 32. A mission that needs 37 answers for certain should buy the full passes.

Bring the astronomer into the experiment and we have another expense. What would we have to add to each bill for her to live through the night? If we share the calculation, how many nights did she spend at the telescope?

## What gets bought?

Suppose each of three experiments costs ten units after midnight, reaching midnight costs forty, and storage costs eight. Running the experiments from scratch costs 150. Sharing the past leaves room in that budget for **three extra jobs at 24 each**. If the three original outcomes must be recovered from their labels alone, a one-bit label with values 0 and 1 is too small. [Both the work budget and the archive must suffice.](#argument-map?node=archive-budget){:.mapped-claim}

If worlds like ours are run at all, sharing a copyable past can be cheaper when the saving exceeds the overhead. [Pieri’s proposal]({{ '/research/pieri-2021/' | relative_url }}) takes cost as one reason to expect a design to be used. If a builder shared our past for that reason, [we could still count it as one execution or as part of each life that continues from it](#argument-map?node=work-without-measure){:.mapped-claim}. The price would leave that choice open.
