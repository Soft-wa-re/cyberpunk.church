---
layout: post
title: "When Two Labs Compare Notes"
section: "The Architecture of Reality"
order: 5
argument_graph: epistemic-map
argument_graph_view: when-two-labs-compare-notes
tags:
  - Worked model
---

Two labs open boxes at the same time. Each finds a black or white card. After enough trials, black and white look equally likely in either lab.

Comparing records has let us reject a picture of our world in which each lab answers only from instructions fixed in advance and its own independently chosen setting.

The boxes could be prepared to match every time or to hold opposite colors every time. A fair coin decides the color in the first box. Either notebook looks the same under both preparations. Pair the entries by trial and one pair tells the labs which preparation they had.

## How long until the records can meet?

The labs are *D* sites apart on a line. Both read their cards and send the results at the same time. Signals travel one site per step, and a colleague at a site between the labs can wait for both.

[Some receiver gets both records by time h exactly when D ≤ 2h.](#argument-map?node=joint-record-access){:.mapped-claim} If the labs are eight sites apart, the midpoint can compare cards after four steps. A receiver at either lab has to wait eight steps.

This assumes that the signals are the receiver’s only source of information about that trial.

## What the labs found in Delft

In 2015, Bas Hensen and colleagues ran a Bell test on entangled electron spins 1.3 kilometres apart. Each lab randomly chose one of two ways to measure its spin and recorded the setting and result. The labs measured too quickly for a signal from either setting choice to reach the other measurement during that trial. [Hensen et al.](https://arxiv.org/abs/1508.05949)

The test scores agreement for three pairs of settings and disagreement for the fourth. If each lab follows an advance instruction sheet telling it how to answer its own settings, satisfying the first three rules forces the answers to agree for the fourth pair too. Even if the sheets share information, [the average win rate is at most three quarters](#argument-map?node=bell-coordination){:.mapped-claim} when the four setting pairs are equally likely and chosen independently of the instructions.

Pooling the records revealed 196 wins in 245 trials. Under the local model, a result at least this extreme had a probability of at most 3.9%, even allowing instruments to remember earlier trials and accounting for imperfections in the random choices. The Delft comparison gave us grounds to reject a world where each lab gets its answer from its own setting and instructions fixed in advance. [Hensen et al., Figure 4](https://arxiv.org/pdf/1508.05949#page=6)

In the card example, [one wrong reading reverses the comparison and two wrong readings preserve it](#argument-map?node=joint-record-noise){:.mapped-claim}.

Our world could still be simulated. A simulation that tracks both labs together could pass by [reproducing the correlations we can measure](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} while leaving the labs unable to signal to each other during the trial.
