---
layout: post
title: "The Price of Another World"
section: "The Physics of Creation"
order: 17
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

## What gets bought?

Suppose each of three experiments costs ten units after midnight, reaching midnight costs forty, and storage costs eight. Running the experiments from scratch costs 150. Sharing the past leaves room in that budget for **three extra jobs at 24 each**. If the three original outcomes must be recovered from their labels alone, a one-bit label with values 0 and 1 is too small. [Both the work budget and the archive must suffice.](#argument-map?node=archive-budget){:.mapped-claim}

If worlds like ours are run at all, sharing a copyable past can be the cheaper way to run them whenever the saving exceeds the overhead. [Pieri’s proposal]({{ '/research/pieri-2021/' | relative_url }}) takes cost as one reason to expect a design to be used. Even if a builder chooses to share our past for that reason, [the saving leaves two ways to count it](#argument-map?node=work-without-measure){:.mapped-claim}. That is the question in [How Many Times Did Yesterday Happen?]({{ '/how-many-times-did-yesterday-happen/' | relative_url }}).
