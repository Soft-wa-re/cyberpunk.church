---
layout: post
title: "When Worlds Make Worlds"
date: "2026-08-20"
section: "Reproductive Reality"
order: 14
argument_graph: epistemic-map
argument_graph_view: when-worlds-make-worlds
tags:
  - Simulation
  - Measure
---

If worlds can produce more worlds, where in that family would we expect to find observers like us?

How much weight each generation carries depends on what worlds produce and how we count their observers.

Once minds can be constructed, a civilization might produce many more observer-histories than biology produced on the way to that civilization.

Call this the **replication advantage**.

Against it stands an equally simple constraint: every constructed history requires a physical implementation. It consumes some combination of energy, matter, time, memory, and error correction.

Call this the **reproduction cost**.

> [The important contest is descendant observer measure versus the physical cost of producing it.](#argument-map?node=world-reproduction){:.mapped-claim}

## The intuitive reproduction rate

For one kind of world, we can imagine a rough ratio:

```text
R_sim = descendant observer-history measure
        -----------------------------------
           parent observer-history measure
```

[Cheap replication can give constructed observers a numerical advantage.](#argument-map?node=simulation-replication-advantage){:.mapped-claim} But [finite resources can keep that advantage small or drive it below replacement.](#argument-map?node=physical-reproduction-cost){:.mapped-claim}

The numerator counts the direct output of the parent, using the same stipulated observer measure as the denominator. Raw simulation counts and active-world counts are separate quantities.

## Worlds can produce different kinds of worlds

A single ratio is not enough when a host with laws `theta_i` can implement children with different laws `theta_j`.

Define:

```text
K_ij = expected descendant observer-history measure
       in worlds with laws theta_j
       produced per unit of parent observer-history measure
       in worlds with laws theta_i
```

> [A reproduction kernel records both how much observer measure a world produces and which kinds of worlds receive it.](#argument-map?node=reproduction-kernel){:.mapped-claim}

The kernel can account for whether intelligence develops, what it can afford to run, and whether the worlds it makes contain conscious observers.

## Recursion changes the result

If the same linear kernel applies at every generation, the expected observer mass `m_n` at depth `n` evolves as:

```text
m_(n+1) = m_n K
```

[Descendants may produce further descendants, so a census across depths adds the mass of each generation.](#argument-map?node=recursive-observer-reproduction){:.mapped-claim}

If each generation contributes less weight by the same factor, the sum settles toward a finite total. If each contributes as much as the previous one, the total keeps growing. [The convergence of the census depends on the reproduction rates and the measure.](#argument-map?node=reproduction-convergence){:.mapped-claim} The same issue arises with several world types. Our Lean results cover finite generations and finite-depth bounds.

## A budget for space or a budget for work?

Successive generations could fit on the same machine and still use new energy each time they run. When each generation’s work is at most a fixed fraction *q* of the previous one’s, with *q* below one, [the total through any finite depth is at most the starting demand divided by *1 − q*.](#argument-map?node=cumulative-reproduction-work){:.mapped-claim} Work and occupied capacity need separate accounts. Both are separate from how many observers we count.

## Short descriptions can be expensive to run

“Run this world-generator recursively one more time” may add almost nothing to a program's description. Executing the additional world may still require enormous resources.

> [Description complexity and physical execution cost are separate constraints.](#argument-map?node=description-execution-distinction){:.mapped-claim}

## Where does that put us?

**For the Creators.** A civilization that can run one generation has to budget for the work of running its descendants too. The [two-type examples]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}) show why it also matters what kinds of worlds it produces.

**For the Created.** In a family where descendants contain most of the weighted histories that match our evidence, the model places observers like us mostly among descendants. A family can extend many generations and still give most of that weight to its roots. To say which applies to us, start with the kinds of worlds in the family, count the generations in scope, and ask how often each produces observers with our evidence. The [Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}) explains when reproduction changes those proportions. Our place in the family turns on where histories like ours occur.
