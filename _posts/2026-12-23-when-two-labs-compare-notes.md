---
layout: post
title: "When Two Labs Compare Notes"
section: "What Has to Exist?"
argument_graph: epistemic-map
argument_graph_view: when-two-labs-compare-notes
tags:
  - Worked model
---

Two labs open boxes at the same time. Each finds a black or white card. After enough trials, black and white look equally likely in either lab.

How much of the explanation could the two labs have agreed on before they separated?

Suppose a coin decides the first color. The second box can always match it or always show the opposite. Either notebook looks the same under both rules. [Once the labs compare records](#argument-map?node=joint-record-access){:.mapped-claim}, one pair tells them which rule they had.

A shared script could handle either card trick perfectly. To put the script itself on trial, each laboratory needs a choice of what to measure.

## What the labs found in Delft

In 2015, Bas Hensen and colleagues ran a Bell test on electron spins 1.3 kilometres apart. The spins were entangled, with a shared quantum state that could not be described by treating each spin on its own. Each lab randomly chose one of two settings and recorded the result before any signal about the other lab’s setting could arrive. [Hensen et al.](https://arxiv.org/abs/1508.05949)

The test scores agreement for three pairs of settings and disagreement for the fourth. If each lab follows an advance instruction sheet telling it how to answer its own settings, satisfying the first three rules forces the answers to agree for the fourth pair too. Even if the sheets share information, [the average win rate is at most three quarters](#argument-map?node=bell-coordination){:.mapped-claim} when the four setting pairs are equally likely and chosen independently of the instructions.

The Delft labs scored 196 wins in 245 trials. Under the local model, the chance of a result at least that extreme was at most 3.9%. In a later Bell test with photons, Shalm and colleagues reported an adjusted p-value as low as 2.3 × 10<sup>−7</sup>, accounting for measured predictability in the settings. [Hensen et al.](https://arxiv.org/pdf/1508.05949#page=6) · [Shalm et al.](https://arxiv.org/pdf/1511.03189)

Separate labs following a shared script could get lucky in a single batch. Under the assumptions of the tests, that simulation would fail to reproduce the correlations we see across repeated comparisons. A simulation that tracks both labs together could still [reproduce those correlations](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} without letting the labs exchange signals.

## Could the answer wait for the telephone call?

Suppose each side seals a copy of its answer in an envelope and uses a second copy to steer the next experiment. A computer can postpone matching the envelopes. It cannot independently invent two strings of answers and repair the losing trials when the call comes through. It would have to repair the experiments they steered.

One solution is right there in the apparatus. Prepare an entangled pair and let each lab operate on its share. The preparation gives the labs [a common cause](#argument-map?node=quantum-influence){:.mapped-claim} even when neither can signal to the other. Another solution for a computer with access to both settings is to draw from the joint odds and deliver the results by both deadlines. In the simulated world each side still sees local statistics independent of the distant choice.

How often could a computer get away with the local script? Suppose it decides **before learning the settings** which trials get special treatment. A perfect joint strategy could win one extra game in four over the best script. Raising the expected score from 75% to 80% would therefore require special treatment on at least one trial in five. That’s a bound for a proposed mixture. The observed fraction in a finite experiment fluctuates, and entangled hardware need never switch modes at all.
