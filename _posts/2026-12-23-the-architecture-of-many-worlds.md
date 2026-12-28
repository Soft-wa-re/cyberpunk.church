---
layout: post
title: "The Architecture of Many Worlds"
section: "Computational Cosmology"
order: 7
argument_graph: epistemic-map
argument_graph_view: the-architecture-of-many-worlds
---

Suppose a researcher is building a replay from the weather archives of three observatories. Two report exactly the same past. Can one saved state predict both futures? The alternatives here are spatial regions or replayed histories. The first question is what a deterministic archive can retain.

That depends on what the archive leaves out.

## A repeated label

[Garriga and Vilenkin]({{ '/research/garriga-vilenkin-2001/' | relative_url }}) consider how histories might repeat in spatially separated regions. Our counting argument uses a much smaller setting. Give three regions only two labels for their pasts. At least two regions must share a label.

| Region | Past label | Tomorrow |
|---|---|---|
| 1 | A | Rain |
| 2 | A | Clear |
| 3 | B | Clear |

Every row has a distinct past–future pair. Any program given just A must return the same answer both times if it is deterministic. It cannot reproduce this table.

[A label suffices for deterministic replay exactly when equal labels require equal outputs.](#argument-map?node=checkpoint-sufficiency){:.mapped-claim} If there are more regions than labels and all past–future pairs differ, two regions must share a label and require different outputs.

## What a checkpoint has to remember

A replay system could include additional state, take a branch identifier as input, or record a random seed. Each gives the replay more input than the coarse label alone. The same test can be applied to what inhabitants can see. If their available actions all give the same projected updates in two models, they would need a new kind of access to tell those models apart.

If the complete pairs can repeat too, the conclusion changes. Replace rain with clear in the first row. A single rule now predicts all three futures.

## Replay depends on the horizon

On a deterministic half-line where a site can read up to *r* neighbors away, its endpoint readings through time *h* depend only on initial sites 0 through *hr*. For the nearest-neighbor shift, the endpoint reads each of the first *h* + 1 bits in order. Any exact checkpoint for those readings must distinguish all those bit patterns. This prices the information needed for a specified readout. The identical checkpoint need not suffice for a different experiment.

## When more islands repeat the experiment

Give each island the same deterministic rule and a complete local starting state. If there are more islands than possible local starting states, [some pair has the same local trajectory at every finite time](#argument-map?node=spatial-seed-limit){:.mapped-claim}, provided each island evolves independently. The surrounding universes can be entirely different. To get different outcomes from equal local seeds we must change a premise, perhaps by admitting an incoming signal.

Spatial duplication, reuse of a calculation and duplication of an observer are three different propositions. To move from the first to the second we need to know whether the stored information suffices. To reach the third we still need a measure.

[Next — The Reproductive Advantage of Physical Laws →]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }})
