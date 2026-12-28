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

Two laboratories each open a box at the same time. Each finds a black or white card. They can repeat the experiment and discover that black and white are equally likely in either lab.

There are two ways to prepare those boxes. One puts matching cards in them on every trial. The other always puts different cards in them. A fair choice determines which lab gets black in the second preparation, or which color both labs get in the first.

Each lab, looking at its own record, sees the same law in both cases. If the labs keep matching trial numbers and later compare their notes, they can tell the two preparations apart on a single trial.

## How long until the records can meet?

Suppose the two records are made at integer sites zero and *D*. Signals can travel one site per step. The labs start transmitting as soon as they read their cards. Allow a receiver at any integer site between them. By time *h*, the first record can reach any site up to *h*. The second can reach as far back as *D − h*.

[Some receiver gets both records by time h exactly when D ≤ 2h.](#argument-map?node=joint-record-access){:.mapped-claim} For labs eight sites apart, the midpoint can compare the cards after four steps. Either lab needs eight steps to make the comparison at its own site.

Two assumptions make the lower bound work. Before the records are made, receivers have no side information about that trial. And their only access to the cards is through the stated signal paths. A receiver who gets information about just one card faces the same distribution under both preparations. The result concerns this interface. A different preparation procedure might leave additional records elsewhere, available sooner.

## If the instruments can make mistakes

Now suppose each reader sometimes reports the wrong color. Hold the error law fixed across the two preparations and assume the errors are independent of the cards. If both instruments flip their readings, the comparison survives. If exactly one flips, agreement becomes disagreement and disagreement becomes agreement.

Call the probability of exactly one flip *s*. The matching preparation then gives recorded agreement with probability *1 − s*, while the opposing preparation gives agreement with probability *s*. At *s = ½* the observed difference vanishes. If the instrument errors are independent with probabilities *p* and *q*, the difference is *(1 − 2p)(1 − 2q)*.

[The marginal error rates alone put sharp bounds on what the joint test can recover.](#argument-map?node=joint-record-noise){:.mapped-claim} Suppose each reader errs on a quarter of trials. With independent errors, the two preparations yield agreement rates of 62.5% and 37.5%. If the readers always err together, the comparison remains perfect. If they never err on the same trial, exactly half the trials have a single error, and the comparison becomes useless. The instruments have the same individual accuracy in all three cases. More trials could pin down the agreement rate while leaving the dependence between instrument errors unresolved. The calculation uses the Fréchet bounds on the joint error event. [Denuit and colleagues](https://jandhaene.org/wp-content/uploads/2025/10/2001-denuit-dhaene-lebaillytilleghem-teghem.pdf)

## What an approximation has to preserve

Suppose a world model gets each lab right by choosing each card color independently. The local results look perfect. Once the notes are compared, the model predicts a mixture of matching and opposite cards, while each proposed preparation predicts only one kind of pair. The approximation fails precisely where the accessible observations become joint.

Preserving the joint law here is cheap. A model can keep one shared random bit and a rule about whether to flip the second card. The need to retain a correlation can sometimes amount to retaining a small description. In a larger system, the question is which correlations can still be tested, how long the relevant records have to survive, and what it costs to preserve them. [The proposal for uneven simulation fidelity](#argument-map?node=uneven-quantum-fidelity){:.mapped-claim} depends on those costs. Detectable memory under a specified set of interventions is also a central issue in quantum process models. [Pollock and colleagues](https://arxiv.org/abs/1801.09811)

Combining the records reveals a property of their joint law. A common preparation and a register maintained by a hypothetical host could give the same joint law. A reader comparing the cards can distinguish the two stated preparations, while those two origins of the same joint law would require another accessible test. Each additional record matters only if the competing explanations predict different responses when it becomes available.

An open question is whether a reader who chooses which record to request based on an earlier result can distinguish two models under a deadline that rules out collecting all the records.
