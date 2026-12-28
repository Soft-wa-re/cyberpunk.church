---
layout: post
title: "Where Does Erased Information Go?"
section: "The Physics of Creation"
order: 19
argument_graph: epistemic-map
argument_graph_view: where-does-erased-information-go
tags:
  - Worked model
---

Put a bit on a screen and press reset. A zero becomes zero. A one also becomes zero. Can the same operation exist in a world whose complete state evolves reversibly?

Connect the screen to an unseen blank register and swap them. The screen turns to zero every time you start with the register blank. The hidden register now holds the old screen value. Swap them again to recover it.

This works because we prepared the hidden register. Start with a one in that register and the same operation displays one. A law that resembles erasure on our preparation behaves differently on other complete states.

## A reset cannot be the whole update

Suppose every complete state has a predecessor and every visible state is the projection of some complete state. Pick any visible output you like. Take a complete state that displays it and run one step backward. The previous complete state projects to a visible state that reaches the target output, provided the visible law applies to every complete state.

[A visible law that holds across that whole space must also reach every visible state.](#argument-map?node=visible-reset-memory){:.mapped-claim} A reset that only outputs zero cannot satisfy that requirement when the visible space also contains one. The swap evades this by realizing reset only for preparations with a blank hidden register.

## The old value has to fit somewhere

Replace the visible bit with an *n*-bit word. Allow every input pattern and require every visible output to be zero. An observer trying to reverse the update now has the same visible output for every input. The entire difference between those inputs has to remain in the hidden output. The earlier [archive bound]({{ '/can-observer-measure-survive-optimization/' | relative_url }}) then applies: at least *n* hidden bits are needed for exact recovery. Swapping with an *n*-bit blank register attains that bound.

This is a statement about distinguishable states. It gives no numerical heat, energy, or time cost. Bennett's reversible computation uses history storage and backward steps to clean up intermediate data while retaining the desired result. That is a more elaborate example of why asking what information remains is essential to pricing a reset. [Bennett on logical reversibility](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html)

## Reversing the world you can see

Seen from inside, an apparently irreversible process can hide the variables needed to reverse it. The history could be stored in inaccessible surroundings or in degrees of freedom the observer did not track. A proposed simulator of those visible dynamics faces the same constraint when the task includes later interventions that recover the information. A visible reset can support an inference about hidden state under reversible dynamics without identifying where that state resides or how the world came to exist.

Seeing the screen at zero leaves both initial values possible. This is the problem with [starting from a visible endpoint]({{ '/can-you-simulate-a-world-backward/' | relative_url }}). Reversibility recovers the past from the full endpoint. Inference from the screen alone also needs a model of the missing state.


## Can the records keep accumulating forever?

Close the system, including the registers that receive old values. Suppose it has exactly *N* possible complete states and a fixed injective update. In the first *N* + 1 snapshots some two states have to agree. Since the update is injective, undo the same number of steps from both snapshots. One reaches the start and the other reaches the same state later. [The system returns to its starting state within *N* steps.](#argument-map?node=finite-recurrence-arrow){:.mapped-claim}

Pick any score that depends on the complete state, such as the number of registers that contain a saved record according to a fixed rule. If the score rises on the first step, it must fall at some step before or on the return. The initial and final score are the same. A diary stored inside the system returns to its initial state too. An external clock or archive can track the cycles, but including it in the model changes the complete state space whose recurrence we need to analyze.

This is a discrete version of the recurrence objection in statistical mechanics. The continuous Poincaré recurrence theorem has different hypotheses and usually concerns returns to neighborhoods. The finite proof supplies neither a timescale for our universe nor a reason to expect visible reversals in ordinary life. It rules out one stronger picture: a strictly accumulating internal record in a closed finite reversible world. A long-lived arrow still leaves a question about the initial state, which records are accessible, and how long the apparently one-way behavior lasts. [Frigg and Werndl on the recurrence objection](https://www.cambridge.org/core/elements/foundations-of-statistical-mechanics/6413B95F18EFDD5259DDAEB90E388031)

## Does an infinite sequence of repeats defeat a census?

Suppose an external census gives one ticket to each time step. A visible result matches our evidence on two steps of a five-step cycle. Counting through 1,000 complete cycles gives 2,000 matches among 5,000 tickets. Stopping a few steps into the next cycle changes those counts. It cannot change the ratio much, because only the last partial cycle can differ from the average.

With a bounded, state-based report weight, if a period has *P* steps and the census stops after *T* steps, [the difference between the observed fraction and the cycle average is less than *P/T* for positive *T*.](#argument-map?node=periodic-observer-census){:.mapped-claim} Each full cycle contributes its exact average. The partial cycle has fewer than *P* steps and contributes at most one unit per step.

An infinite total count thus admits a stable frequency in this model. The result uses equal steps as the sampling unit and a fixed rule for which states match. A census that weights some intervals by longer experienced duration, counts only distinct histories, or lets eligibility depend on an external clock needs an additional rule. The reversible update supplies the repeated sequence. The census convention supplies the odds.
