---
layout: post
title: "The Price of Another World"
section: "Computational Cosmology"
order: 4
argument_graph: epistemic-map
argument_graph_view: the-price-of-another-world
---

Give the researchers running the [three midnight experiments]({{ '/how-many-times-did-yesterday-happen/' | relative_url }}) a hundred units of work. Reaching midnight costs forty. The three experiments after midnight cost five, fifteen and thirty.

Running all three from scratch costs 170. Saving midnight once and spending eight units on storage and copying brings the bill down to 98.

The budget distinguishes the two schedules. To draw odds for the person watching yesterday's storm, we still need to know which histories the shared run implements and how they count.

## The part of the bill that disappears

Let *P* be the work of running the common past and *O* the total overhead of sharing it. For at least one experiment, both schedules pay the entire bill for the continuations. [Those costs cancel even when each experiment costs a different amount.](#argument-map?node=checkpoint-savings){:.mapped-claim}

    Work saved = (N − 1) × P − O

For three experiments, sharing the past avoids eighty units of work. At eighty units of overhead the schedules tie. Above eighty it is cheaper to start again.

The calculation assumes both schedules do the same work after the fork and that the shared schedule starts each run from a copyable classical state. An arbitrary unknown quantum state cannot be cloned. If the experiment needs such a state, the cost of preparing it again belongs in the comparison. [Wootters and Zurek on no-cloning](https://www.nature.com/articles/299802a0) A shared storage bottleneck that slows every experiment needs to be charged somewhere. We are measuring work, not the time until the last experiment finishes.

## What gets bought?

[Pieri considers a preference for cheaper simulations.]({{ '/research/pieri-2021/' | relative_url }}) A saving can make a project feasible. The people with the budget might spend it on more paths, a more detailed river model, or an entirely different question.

There is a second limit. Suppose each of three experiments costs ten units after midnight, reaching midnight costs forty and storage costs eight. Running these three from scratch would cost 150. The same 150 pays for the shared run and **three extra jobs at 24 each**. If each original outcome must be recoverable from its label alone, a one-bit label, a tag that can only be 0 or 1, can distinguish at most two of the three outcomes. [Both the work budget and the archive must suffice.](#argument-map?node=archive-budget){:.mapped-claim} This counts labels, with the cost of writing them included in overhead.

Even when the budget admits only the shared design, [the two counts of yesterday still disagree](#argument-map?node=work-without-measure){:.mapped-claim}. What exactly did the engineer eliminate?

[Next — Can Observer Measure Survive Optimization? →]({{ '/can-observer-measure-survive-optimization/' | relative_url }})
