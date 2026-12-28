---
layout: post
title: "Which Observers Count?"
section: "Computational Cosmology"
order: 1
argument_graph: epistemic-map
argument_graph_view: which-observers-count
---

Imagine a historian with the budget to replay ten civilizations. She is interested in exactly one event, the first time a machine in each civilization talks its way out of a laboratory.

Eight civilizations never build such a machine. She replays all ten anyway.

How many more witnesses does that buy her?

## Start with the people who were there

In their [correction to the Simulation Argument]({{ '/research/bostrom-kulczycki-2011/' | relative_url }}), Nick Bostrom and Marcin Kulczycki offer two repairs. The first puts a bound on differences in ancestral population. The second asks what happens when we restrict attention to people with particular evidence about their place in history.

The escape is our example. Give each of the two successful histories exactly one witness with a memory of the event. Suppose eight more witnesses live in civilizations the historian has left out of her archive.

There are now ten original witnesses. If she runs ten copies of each archived civilization, [the replays produce twenty matching witnesses](#argument-map?node=matching-histories){:.mapped-claim}. Eighty of her hundred runs contribute none.

That last calculation assumes [a replay preserves the witness and the relevant memory](#argument-map?node=faithful-evidence){:.mapped-claim}. A recording of the laboratory door opening might be enough for a historian. We still need a reason to count a person inside it.

## How much coverage is enough?

Let *P* be the number of producer histories, *f* the fraction containing a match, and *A* the mean number of matches in those that have any. Let *Q* other matching histories average *C* matches each. Assume the producer group contains at least one match, so *PfA* is positive. Give each producer at least *N* faithful copies, each preserving the weights of the matches it contains.

    Original matches        PfA + QC
    Simulated matches       at least N × PfA

The simulated group has a strict majority whenever

    (N − 1) × PfA > QC

This is our finite sufficient condition. When the simulated count equals the guaranteed minimum, the inequality is also necessary. If the inequality fails, extra copies beyond the guaranteed minimum might still be enough. The library explains [what Lean checks]({{ '/research/' | relative_url }}#what-lean-checks) in a counting argument like this one.

## A detail we left out

Ask the witnesses which side of the laboratory door they were on.

If every replay preserves the side of the door too, each archived witness contributes ten identical answers. Now consider a looser reconstruction that preserves the memory of the escape but allows the vantage point to vary.

Suppose one of the twenty simulated witnesses was inside, compared with five of the ten originals. Among everyone who remembers the escape, two thirds are simulated. Among those who remember it **from inside**, only one sixth are.

For a reader with the finer evidence, the coarse majority has reversed. Bostrom and Kulczycki’s patch assumes that we have no further evidence that would let us tell we are original. They call this the no-defeater premise. In our example, remembering which side of the door we stood on gives us just such a reason to favor the original group.

[Next — When Evidence Beats Multiplicity →]({{ '/when-evidence-beats-multiplicity/' | relative_url }})
