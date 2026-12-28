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

Sharing equates *n* independent runs with one shared run serving *n* futures. Independence equates that shared run with one serving a single future. For two copies:

    M(2, 2) = M(1, 2) = M(1, 1)

[The first two demands rule out a strict gain at every positive copy count.](#argument-map?node=branching-conflict){:.mapped-claim} We never had to say how much more a second copy should count.

Suppose instead that we keep sharing and assign exactly one unit to each independent run. Then every arrangement serving *n* paths has the same weight as *n* independent runs. Path counting is forced on this domain. We have given up independence from later choices.

## Yesterday and today

A census, observer-time, and a measure of whole trajectories answer different questions. [Our proposed unit of measure, the observer history]({{ '/what-receives-measure/' | relative_url }}) needs a rule for how to weight the possibilities that extend a shared past.

Suppose yesterday's history has weight one. Today we distinguish two mutually exclusive continuations within the same model, with weights ¼ and ¾. Both include yesterday. For evidence already available yesterday with likelihood *L*, their combined contribution is

    ¼ × L + ¾ × L = L

[This works for every group and every earlier likelihood exactly when each prefix's weight equals the sum of its continuation weights.](#argument-map?node=prefix-refinement){:.mapped-claim} A prefix is the history up to the time in question. The alternatives must cover it without overlap, including an ending if the history can stop.

Giving each continuation a full unit would instead double yesterday's weight. Against another history of weight one, yesterday's share would rise from ½ to ⅔. Double both groups and the share stays at ½, as in [the Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}).

Two distinctions matter here. First, [tomorrow's observations]({{ '/continued-coherence-and-the-snapshot-problem/' | relative_url }}) may have different likelihoods on the two paths. We can update our beliefs without multiplying past observers. Second, distinguishing possibilities in a fixed model differs from an engineer actually creating another running process. The proof tells us how to subdivide an assigned weight. It cannot decide whether the engineer created additional weight.

## What the two numbers leave out

Imagine two different accounts of the shared machine. In one it implements two logical observers whose computations happen to coincide. In the other it implements one observer whose output is copied twice.

Both descriptions give us one execution and two paths. A rule looking only at those numbers cannot return two different answers.

We can [carry an extra count of distinct positions](#argument-map?node=represented-positions){:.mapped-claim} with each execution. When two groups merge, add their counts. When a group is genuinely duplicated, give the duplicate as many fresh positions as the original. For disjoint groups, merging preserves the total and duplication doubles it.

The hard part has moved. **What makes a position distinct before anyone writes a number on it?** Two output addresses can share the same source. Using the count to infer anything about inhabitants requires an independent account of when the addresses stand for distinct experiences.

## What a shared archive must keep

Imagine eight laboratories each leave a one-bit result for a later reader. We require the archive to answer a query at any of the eight addresses with no access to the original runs or to other records. Suppose all 256 joint result patterns are possible. Any two patterns that differ at one address must give different saved states, since the reader could ask for exactly that address. [Eight storage bits are necessary and sufficient here. In general, the archive needs one bit per independently variable result.](#argument-map?node=independent-record-capacity){:.mapped-claim}

If every laboratory always reports the same shared bit, the eight addresses can all read one saved bit. Even physically separate laboratory runs could produce perfectly correlated results. The count of admissible joint patterns, rather than the number of places that can read one, sets the bound here. This is the elementary counting interpretation of bits in information theory. [Shannon](https://www.princeton.edu/~wbialek/rome/refs/shannon_48.pdf)

This gives a conditional route from an [observer census to a resource constraint]({{ '/why-arent-we-in-the-populated-era/' | relative_url }}). If each counted history needs one additional, independently variable record and all those records must remain available at once, a fixed memory budget limits how many such histories the archive can support. We would still need to show that the records are required for those histories, and price their duration or the work of producing them before applying a lifetime yield ceiling.

[Next — The Island Universe →]({{ '/the-island-universe/' | relative_url }})
