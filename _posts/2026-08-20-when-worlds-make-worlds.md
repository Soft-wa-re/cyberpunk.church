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

The kernel can incorporate many bottlenecks without pretending they are independent: the probability intelligence develops, whether it survives, its accessible resources, the cost of computation, the possibility of artificial consciousness, and the purposes for which it constructs worlds.

## Recursion changes the result

If the same linear kernel applies at every generation, the expected observer mass `m_n` at depth `n` evolves as:

```text
m_(n+1) = m_n K
```

[Descendants may produce further descendants, so a census across depths adds the mass of each generation.](#argument-map?node=recursive-observer-reproduction){:.mapped-claim}

In a finite, stationary toy model, the standard spectral-radius test gives a dividing line for the full matrix series. Our results checked in Lean cover finite generations and finite-depth bounds.

```text
spectral radius(K) < 1  -> I + K + K^2 + ... converges
spectral radius(K) = 1  -> the series does not converge
spectral radius(K) > 1  -> the series does not converge and expanding modes grow
```

For a particular starting distribution `m_0`, only the part of the kernel reachable from `m_0` matters. In the standard nonnegative case, if an accessible reproductive mode has spectral radius at least one, its infinite descendant sum fails to converge without an additional cutoff or weighting rule.

[Whether recursive observer measure converges is a property of reproduction rates and the measure—not of depth by itself.](#argument-map?node=reproduction-convergence){:.mapped-claim}

Real models may have changing resources, nonstationary civilizations, finite lifetimes, or infinite measures. They may impose a physical cutoff, normalization, discount, or different measure rule. The criterion concerns the mass series in this finite linear model.

## A budget for space or a budget for work?

Imagine each world takes one unit of capacity and exactly replaces itself. The old world hands its capacity to the new one. Every generation fits in the same machine. If running each world also spends one unit of work, the total work after a thousand generations is a thousand units. The capacity was reusable. The work was consumed afresh.

If each generation costs at most a fixed fraction *q* of the previous one, with *q* below one, [the sum through any finite depth is at most the starting demand divided by *1 − q*.](#argument-map?node=cumulative-reproduction-work){:.mapped-claim} Starting with ten units and retaining at most four fifths at each step caps the total at fifty units. In the [two-type model]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}), strict slack in the cross-type budget lets us construct positive rational weights with a common contraction factor.

This prices work when the weights already account for the work each active unit uses over its generation. A capacity weight can measure memory or occupied hardware instead. To turn it into work, we must account for how long each generation runs and what it consumes while it runs. Counting observers requires a further conversion.

## Short descriptions can be expensive to run

One earlier intuition was that deeper simulations should receive lower prior probability because they require longer descriptions. That need not follow.

“Run this world-generator recursively one more time” may add almost nothing to a program's description. Executing the additional world may still require enormous resources.

> [Description complexity and physical execution cost are separate constraints.](#argument-map?node=description-execution-distinction){:.mapped-claim}

Algorithmic priors may tell us how much prior weight to give a compact generative rule. Resource accounting tells us whether that rule can actually produce the observer histories it describes. Neither substitutes for the other.

A kernel can also change which laws dominate descendants. To use that output to infer something about our own origins, we would need a starting distribution, a census across specified generations, and a rule for weighting histories compatible with our evidence. The [Differential Multiplicity Principle]({{ '/the-differential-multiplicity-principle/' | relative_url }}) shows how reweighting changes a share once those choices are made. The [two-type examples]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}) show why total output alone misses changes in the mix of laws.
