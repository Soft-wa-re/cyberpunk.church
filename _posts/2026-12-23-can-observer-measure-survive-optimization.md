---
layout: post
title: "Can Observer Measure Survive Optimization?"
section: "Computational Cosmology"
order: 5
argument_graph: epistemic-map
argument_graph_view: can-observer-measure-survive-optimization
---

Suppose an engineer discovers that two machines have been doing exactly the same work. She turns one off and sends the remaining machine’s output to both destinations.

Did she eliminate an observer?

Here is a smaller question we can answer. Can a rule using only the number of executions and the number of delivered paths respect three seemingly reasonable demands?

## Three demands

Write *M(e, n)* for the weight of the past when it runs *e* times and serves *n* continuations. Each execution serves at least one path. Hold the content of the past fixed.

1. **Sharing.** [Combining identical executions while preserving the paths](#argument-map?node=sharing-premise){:.mapped-claim} leaves past weight unchanged.
2. **Independence from later choices.** [Adding a future to a single fixed past](#argument-map?node=future-premise){:.mapped-claim} leaves that past’s weight unchanged.
3. **Copy sensitivity.** Two independent runs of the same past count for more than one.

The first demand equates two independent runs with one shared run serving two futures. The second lets us remove one of those futures.

    M(2, 2) = M(1, 2) = M(1, 1)

[The third demand is impossible under the first two.](#argument-map?node=branching-conflict){:.mapped-claim} We never had to say how much more a second copy should count.

Suppose instead that we keep sharing and assign exactly one unit to each independent run. Then every arrangement serving *n* paths has the same weight as *n* independent runs. Path counting is forced on this domain. We have given up independence from later choices.

## Yesterday and today

You have changed since yesterday. A census might find one person on each day. A diary could record two days of experience along one connected life. Adding another page doesn't by itself add another life.

That is the [distinction between stock, flow and history]({{ '/what-receives-measure/' | relative_url }}). Executions count work performed. States describe configurations. Even if we treat two occasions as two conscious moments, they can belong to a single history. Our provisional **μ(H)** assigns weight to that history. Nothing in this choice gives each physical run or each future a unit of weight.

Suppose yesterday's history has weight one. Today we distinguish two mutually exclusive continuations within the same model, with weights ¼ and ¾. Both include yesterday. For evidence already available yesterday with likelihood *L*, their combined contribution is

    ¼ × L + ¾ × L = L

[This works for every group and every earlier likelihood exactly when each prefix's weight equals the sum of its continuation weights.](#argument-map?node=prefix-refinement){:.mapped-claim} A prefix is the history up to the time in question. The alternatives must cover it without overlap, including an ending if the history can stop.

Giving each continuation a full unit would instead double yesterday's weight. Against another history of weight one, yesterday's share would rise from ½ to ⅔. Double both groups and the share stays at ½, as in [the Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}).

Two distinctions matter here. First, [tomorrow's observations]({{ '/continued-coherence-and-the-snapshot-problem/' | relative_url }}) may have different likelihoods on the two paths. We can update our beliefs without multiplying past observers. Second, distinguishing possibilities in a fixed model differs from an engineer actually creating another running process. The proof tells us how to subdivide an assigned weight. It cannot decide whether the engineer created additional weight.

## What the two numbers leave out

Imagine two different accounts of the shared machine. In one it implements two logical observers whose computations happen to coincide. In the other it implements one observer whose output is copied twice.

Both descriptions give us one execution and two paths. A rule looking only at those numbers cannot return two different answers.

We can [carry an extra count of distinct positions](#argument-map?node=represented-positions){:.mapped-claim} with each execution. When two groups merge, add their counts. When a group is genuinely duplicated, give the duplicate as many fresh positions as the original. Lean verifies that merging preserves the total and duplication doubles it, assuming disjoint groups.

The hard part has moved. **What makes a position distinct before anyone writes a number on it?** Two output addresses are easy to manufacture. We still need an independent account of when they stand for two experiences.

[Next — The Island Universe →]({{ '/the-island-universe/' | relative_url }})
