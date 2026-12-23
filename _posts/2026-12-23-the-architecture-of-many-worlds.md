---
layout: post
title: "The Architecture of Many Worlds"
section: "Computational Cosmology"
order: 7
argument_graph: epistemic-map
argument_graph_view: the-architecture-of-many-worlds
---

Three observatories send us their entire weather archives. Two report exactly the same past. Can we store one archive and use it to predict both futures?

That depends on what the archive leaves out.

## A repeated label

[Garriga and Vilenkin]({{ '/research/garriga-vilenkin-2001/' | relative_url }}) consider how histories might repeat in spatially separated regions. Our counting argument uses a much smaller setting. Give three regions only two labels for their pasts. At least two regions must share a label.

| Region | Past label | Tomorrow |
|---|---|---|
| 1 | A | Rain |
| 2 | A | Clear |
| 3 | B | Clear |

Every row has a distinct past–future pair. Any program given just A must return the same answer both times if it is deterministic. It cannot reproduce this table.

[The obstruction holds for any finite number of regions exceeding the number of past labels](#argument-map?node=checkpoint-sufficiency){:.mapped-claim}, provided the complete pairs are distinct. Some label must repeat, and its two futures must then differ.

## What a checkpoint has to remember

A replay system could include additional state, take a branch identifier as input, or record a random seed. The archive might still save enormous amounts of work. We have only ruled out exact deterministic replay from the coarse label alone.

If the complete pairs can repeat too, the conclusion changes. Replace rain with clear in the first row. A single rule now predicts all three futures.

Spatial duplication, reuse of a calculation and duplication of an observer are three different propositions. To move from the first to the second we need to know whether the stored information suffices. To reach the third we still need a measure.

[Next — The Reproductive Advantage of Physical Laws →]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }})
