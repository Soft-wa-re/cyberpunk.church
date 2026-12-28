---
layout: post
title: "Can You Simulate a World Backward?"
section: "The Physics of Creation"
order: 20
argument_graph: epistemic-map
argument_graph_view: can-you-simulate-a-world-backward
tags:
  - Worked model
---

Could we run a quantum world backward one frame at a time and choose what happens in the frames we care about?

For a closed quantum world with known unitary evolution, a complete state fixes one past. We can choose which frame to look at. Its contents are fixed. Our records only specify part of the present state, so working backward from them means comparing the different pasts that could have left those records. [Preskill, §2.1](https://www.preskill.caltech.edu/ph219/chap2_15.pdf#page=6)

A measurement with two possible outcomes illustrates the distinction. In a unitary description, the complete state after the measurement includes both outcomes and their records. Reversing the full state undoes the measurement interaction. Reversing a selected outcome starts from a different state, with the other alternative missing. It need not recover the state we originally measured.

## Which past fits the record?

Consider a bit that flips once. Nine times in ten it starts at zero. A record that says only “one flip happened” allows either final bit. Pick those two endpoints equally and reversing the flip gives zero as the starting value only half the time. [To recover the original odds, the candidate pasts have to be weighted by the starting distribution and the evidence.](#argument-map?node=endpoint-weights){:.mapped-claim}

There is a similar assumption behind our trust in records. A photograph tells us about the past because a camera was ready to record and a scene produced the image. A standard account appeals to the **Past Hypothesis**, a low-entropy early universe, together with a rule for weighting its possible starting states. That account aims to explain why traces made by past events are likelier than misleading traces that appeared by chance. Its success is debated. Wolpert and Kipper question how the early condition is supposed to make a particular recorder likely to have been ready before the event. [Wolpert and Kipper, §2](https://www.mdpi.com/1099-4300/26/2/170#sec2-entropy-26-00170)

## What does working backward cost?

If a forward run costs 100 units and hits the target one time in a hundred, one accepted history costs **10,000 units** on average. Suppose a backward proposal costs two units including checking, and always reaches the visible target. One kind of past should make up 90% of accepted histories, but the proposal finds it only once in 10,000 attempts. Even accepting every such attempt, [rejecting other attempts to restore the right mix](#argument-map?node=endpoint-sampling-cost){:.mapped-claim} makes the success rate at most one in 9,000. The backward cost is **at least 18,000 units** per accepted history in this example, with fixed attempt costs and independent draws. [Devroye on rejection sampling](https://luc.devroye.org/LucDevroye-NonUniformRandomVariateGeneration-10.1007_978-1-4613-8643-8-1986.pdf)

**For the Created.** Our records give us reasons to favor some pasts once we have an account of how the records formed. The ability to reason from them leaves open how our world began.

**For the Creators.** An endpoint can guide a search for histories. To recover the intended mixture from that search, we need to price finding and checking candidate states and preserve the weights of the pasts we want to represent.
