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

Comparing notes showed that the two labs cannot be explained as separate processes following a shared script.

The boxes could be prepared to match every time or to hold opposite colors every time. A fair coin decides the color in the first box. Either notebook looks the same under both preparations. [Once the labs can bring the records together](#argument-map?node=joint-record-access){:.mapped-claim}, one pair tells them which preparation they had.

## What the labs found in Delft

In 2015, Bas Hensen and colleagues ran a Bell test on entangled electron spins 1.3 kilometres apart. Each lab randomly chose one of two ways to measure its spin and recorded the setting and result. The labs measured too quickly for a signal from either setting choice to reach the other measurement during that trial. [Hensen et al.](https://arxiv.org/abs/1508.05949)

The test scores agreement for three pairs of settings and disagreement for the fourth. If each lab follows an advance instruction sheet telling it how to answer its own settings, satisfying the first three rules forces the answers to agree for the fourth pair too. Even if the sheets share information, [the average win rate is at most three quarters](#argument-map?node=bell-coordination){:.mapped-claim} when the four setting pairs are equally likely and chosen independently of the instructions.

Pooling the records revealed 196 wins in 245 trials. Under the local model, a result at least this extreme had a probability of at most 3.9%, even allowing instruments to remember earlier trials and accounting for imperfections in the random choices. [Hensen et al., Figure 4](https://arxiv.org/pdf/1508.05949#page=6)

In the card example, [one wrong reading reverses the comparison and two wrong readings preserve it](#argument-map?node=joint-record-noise){:.mapped-claim}.

A simulation that ran each lab separately, sharing only a script written before the settings were chosen, would fail the same test. A simulation that tracks both labs together can [reproduce the correlations we measure](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} without letting the labs signal to each other. The test would let that simulation through.
