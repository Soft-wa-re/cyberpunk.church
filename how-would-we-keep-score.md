---
layout: post
title: "How Would We Keep Score?"
permalink: /how-would-we-keep-score/
argument_graph: epistemic-map
argument_graph_view: how-would-we-keep-score
---

An observation counts as evidence only if one account expects it more than its reasonable rivals do.

Use this page to record what each observation bears on and what would change the verdict.

## Mathematics as an experimental laboratory

We cannot leave the universe to inspect its construction. We can put inhabitants in a mathematical world, specify what they can prepare and read, then ask whether two candidate laws would ever give them different answers.

Take a line of bits. One law leaves every bit alone. Another moves the whole pattern one place to the left at each tick. Watch the end of an all-zero line for a billion years. The two worlds agree. Now prepare one distant bit as a one. Under the second law the pulse arrives after exactly as many ticks as its distance. Under the first it never arrives. Whether the inhabitants **can make that preparation** is part of the physics of the question.

There are several kinds of result here.

- A **proof** can cover every allowed distance and time, or every experiment in a precisely specified class.
- A **computational experiment** can find a pulse or counterexample we overlooked. Agreement on the histories we sampled leaves the others open.
- **Physical evidence** comes from what our instruments actually record and the conditions under which they record it.
- **Philosophical reasoning** asks what would make the inhabitants of the model subjects of experience in the first place.
- A **conjecture** might identify our own world with one candidate. It earns support to the extent that it risks a different prediction.

### The string theory problem

There are two quite different ways to run out of experiments. In string theory, different choices for how extra dimensions are compactified can lead to different low-energy physics. Showing that one construction can accommodate a measured feature leaves the problem of why that construction should be realized. [Douglas and Kachru](https://arxiv.org/abs/hep-th/0610102) discuss the search for predictions across these possibilities. An observation beyond current experimental reach could still discriminate in principle.

There is a deeper possibility. In the circle example of [T-duality](https://arxiv.org/pdf/0908.0333#page=212), exchanging momentum and winding while inverting the radius in string units preserves the spectrum. A change that looks enormous in one description can amount to a different description of the same physics. Before counting two possible worlds, ask what would distinguish them after translating the observables too.

Our problem resembles the first when we choose a creator’s resources, motives and sampling policy after seeing the world. It resembles the second when every experiment available to inhabitants has the same law in two descriptions. Even then, agreement for those inhabitants alone need not make the external processes identical. They could differ in who else exists.

A mathematical investigation earns its place if it finds the distinguishing experiment, proves why no permitted experiment works, or identifies the extra premise needed to decide. None of these results requires us to pretend we have performed an experiment outside our universe.

## How to record an update

1. **Record the observation and its source.** “A developer withheld access at a stated threshold” can be checked separately from calling the process a Nursery.
2. **Name the claim and its rivals.** Say what each would lead us to expect and whose observations enter the comparison. For a construction claim, name the alternative way to do the job and compare what each method can deliver under the same budget.
3. **Say what would change the verdict.** Use a directional update when all we can justify is which account expected the observation more. A numerical update needs justified likelihoods and weights, including how the evidence was selected. Date the prediction and preserve revisions.

The [argument map](#argument-map?node=evidence-ledger){:.mapped-claim} keeps claims, sources and proofs together. A proof gives the result under stated premises. An editorial edge records the reasoning connecting claims. For example, a [checkpoint that makes replay cheaper]({{ '/the-price-of-another-world/' | relative_url }}) tells us about construction. Inferring anything about our own origin also takes evidence or assumptions about who runs replays, who lives in them and which observations they make.

## Worked example: The Alignment Nursery

The first seven rows concern what a builder could do. The last asks whether the mechanism is at work in the world we inhabit. [What Is an AI Nursery?]({{ '/what-is-an-ai-nursery/' | relative_url }})

| Claim | Moves up when | Moves down when |
| --- | --- | --- |
| Engineered consciousness | Implementable indicators of consciousness gain empirical support | Consciousness requires processes unavailable to engineered systems |
| Development through experience | Rich, persistent interaction remains important as capability grows | Capable minds can be specified or trained without meaningful interaction |
| Safety pressure | Estimated harm, control difficulty, and assurance effort rise with capability and access | Risk and control costs stay flat as capability grows |
| Joint development and evaluation | Developmental environments supply useful evidence about later behavior at comparable cost | Development and assurance remain cheaply separable |
| Evaluation realism | Recognizable tests increasingly miss deployment behavior | Transparent, compact evaluations remain predictive under novel conditions |
| Hidden information | Blinding specific information improves predictions of safety-relevant behavior | Awareness matters little, or narrower forms of blinding suffice |
| Gated deployment | An adequate safety case materially changes access or autonomy | Access expands despite safety failures |
| Artificial inhabitants and Nursery purpose here | An observation is more likely if inhabitants like us were engineered and our world was chosen for their development | A specified origin prediction fails where a rival account expected the observed result |

Developer reports give us observations about evaluations and deployment rules.[^preparedness][^deployment-simulation] Keep stated policies separate from actual changes in access or behavior. The origin comparison needs a prediction that could distinguish this world from the alternatives. [Is Our World Nursery-Shaped?]({{ '/is-our-world-nursery-shaped/' | relative_url }})

## Keep the units attached

Population counts, messages, tokens, active instances and compute measure different things. One proposed unit for a comparison is:

`active duration × consciousness probability × relative experience rate × reference-class weight`

Use an experience rate conditional on consciousness. Keep the raw quantities and show how the comparison changes under different choices of weights. A common rate may be indefensible for very different minds. [What Receives Measure?]({{ '/what-receives-measure/' | relative_url }})

## Notes

[^preparedness]: OpenAI, [“Our updated Preparedness Framework”](https://openai.com/index/updating-our-preparedness-framework/) (2025).
[^deployment-simulation]: OpenAI, [“Predicting model behavior before release by simulating deployment”](https://openai.com/index/deployment-simulation/) (2026).
