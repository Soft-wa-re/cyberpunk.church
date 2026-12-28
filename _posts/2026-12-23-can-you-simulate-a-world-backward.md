---
layout: post
title: "Can You Simulate a World Backward?"
section: "Computational Cosmology"
order: 12
argument_graph: epistemic-map
argument_graph_view: can-you-simulate-a-world-backward
---

Suppose a researcher constructing a world wants to study the first year a civilization can build machines that keep a distant settlement running without help from home. The researcher could start with many plausible worlds and wait to see which reach that point. Or start at the transition and run the laws backward to see which pasts lead there.

With reversible laws and a complete final state, the backward run has an answer. The phrase *a civilization that can support a distant settlement* is only a description of an endpoint. It leaves the researcher to choose the state of the machines, the geology that supplied them, the other people and records that coexist with them, and whatever else the laws need to run in reverse.

## Reversal tells you which past, given which endpoint

Take a toy world with a single bit, flipped each step. In the reference ensemble, nine out of ten worlds start with zero and one out of ten starts with one. The target records that one flip has taken place and leaves the resulting bit unspecified. Both endpoints qualify.

Choose the two possible endpoints equally and reverse the flip. Every past is physically consistent, yet it starts with zero half the time. In the reference ensemble it starts with zero nine tenths of the time. To recover the original frequencies, the backward construction has to give nine times as much weight to the endpoint that leads back to zero as to the one that leads back to one.

[The exact rule uses both ends of the history.](#argument-map?node=endpoint-weights){:.mapped-claim} Reverse the complete endpoint to a candidate starting state. Use the starting state's prior weight, multiply by the likelihood of any earlier records, and then multiply by the likelihood of the target. In this deterministic model the two reports are assumed independent given the trajectory. To obtain probabilities, normalize those weights when their total is positive. Reversal determines the candidate past. The reference ensemble and the evidence determine how heavily to count it.

## The target can hide the costly part

A coarse target label can supply the correct score for every candidate endpoint only if every endpoint sharing that label has the same required weight. The bit example violates that test even though the dynamics are trivial. Adding enough detail to rank candidates can be a separate problem from running the state backward.

Running forward can waste effort on histories that never reach the target. Running backward can waste effort on endpoint states whose pasts conflict with evidence we meant to retain. A generator could use the target to propose plausible endpoints, then test those proposals against the earlier records. Any claim of savings depends on the cost of finding and checking those states and on whether the resulting weights are adequate for the task. Stochastic path-conditioning and Schrödinger bridge methods study related questions about changing a path law relative to a specified reference. [Léonard’s survey](https://arxiv.org/abs/1308.0215)

## When do the savings survive?

Suppose a forward attempt costs 100 units of work and hits the target one time in a hundred. With independent attempts, it costs 10,000 units on average to get one accepted history. Now suppose an endpoint proposal costs only two units per attempt, including the work of checking it. Every proposal reaches the visible target. There are two kinds of past among the correct forward-conditioned histories, with frequencies 90% and 10%, but the proposal supplies the first kind only once in 10,000 draws.

To return the right mixture by rejection, the generator must accept the second kind rarely enough that the first kind still makes up 90% of accepted draws. Even accepting every draw of the first kind gives an overall acceptance rate of at most one in 9,000. At two work units an attempt, the expected cost is at least 18,000 per accepted history.

[The exact break-even test applies to every outcome.](#argument-map?node=endpoint-sampling-cost){:.mapped-claim} Take the forward hit rate and multiply by the ratio of backward attempt work to forward attempt work. Multiply each target probability by that break-even rate. The proposal must supply at least that much probability for every outcome. If it does, an acceptance rule can match the forward cost. The comparison assumes fixed attempt costs and independent draws from the two specified procedures. It prices this proposal and correction method. Another proposal, direct sampling, or a way to share work between attempts can change the result. [Devroye on rejection sampling](https://luc.devroye.org/LucDevroye-NonUniformRandomVariateGeneration-10.1007_978-1-4613-8643-8-1986.pdf)

For a simulator interested in a transition, there is a further choice. It might deliberately favor surprising but possible histories because they reveal more about what can go wrong. That can be useful research. To use those runs in a self-location argument, first establish that they instantiate qualifying observers. The operator's selection policy then enters the [count of histories that match the evidence](#argument-map?node=matching-histories){:.mapped-claim}. The physical rules determine which histories fit a given endpoint. Inhabitants reasoning backward from their records need a prior over candidate pasts and an observation model. The fact that such inference is possible supplies no evidence by itself that an upstream process generated their world backward.

[Continue — Where Does Erased Information Go? →]({{ '/where-does-erased-information-go/' | relative_url }})
