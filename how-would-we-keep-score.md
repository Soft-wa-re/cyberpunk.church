---
layout: post
title: "How Would We Keep Score?"
permalink: /how-would-we-keep-score/
argument_graph: epistemic-map
argument_graph_view: how-would-we-keep-score
---

Mara draws a vial from the last tray and slips it into the reader. The result comes back just above the cutoff. She writes it down and reaches for a fresh sample.

Centuries later, a research team reconstructs the experiment in a computer. They run it a million times. In every run, Mara sees the same reading and reaches for another vial.

The team agrees on how many runs are in the log. How many scientists saw the reading?

Suppose we know the computer can sustain a conscious scientist and each run gives her a separate experience. We have a million new witnesses to the result. Would that make you any more likely to think you live in a simulation? It would matter whether anyone was likely to make so many runs, and whether the people in them had evidence like yours. That reading is a good reason for Mara to reach for another vial. It gives her little reason to think she was made.

Eventually every discussion of simulation theory reaches a number. Ten percent. Fifty percent. Ninety-nine point nine.

The number arrives long before its units. I would like to know where in the calculation we decided how many people saw the reading.

## Mathematics as an experimental laboratory

We cannot leave the universe to inspect its construction. We can put inhabitants in a mathematical world, specify what they can prepare and read, then ask whether two candidate laws would ever give them different answers.

Give one of the inhabitants the job of finding out whether a signal can travel along a line of bits. She can watch the left end. She has two proposals to consider. One law leaves every bit alone. The other moves the whole pattern one place to the left at each tick.

She has a billion years of records. Every entry is a zero.

If the line started out entirely full of zeros, she could have saved herself the billion years. Now let her set a single bit a hundred places away to one. Under the second law she sees it arrive a hundred ticks later. Under the first it never arrives.

Whether she **can make that preparation** is part of the physics of the question.

There are several kinds of result here.

- A **proof** can cover every allowed distance and time, or every experiment in a precisely specified class.
- A **computational experiment** can find a pulse or counterexample we overlooked. Agreement on the histories we sampled leaves the others open.
- **Physical evidence** comes from what our instruments actually record and the conditions under which they record it.
- **Philosophical reasoning** asks what would make the inhabitants of the model subjects of experience in the first place.
- A **conjecture** might identify our own world with one candidate. An observation favors it over a particular rival when the conjecture gives that observation a higher likelihood under the same observation protocol. Another rival may predict it just as well.

### The string theory problem

There are two quite different ways to run out of experiments. In string theory, different choices for how extra dimensions are compactified can lead to different low-energy physics. Showing that one construction can accommodate a measured feature leaves the problem of why that construction should be realized. [Douglas and Kachru](https://arxiv.org/abs/hep-th/0610102) discuss the search for predictions across these possibilities. An observation beyond current experimental reach could still discriminate in principle.

Now imagine trying to measure the circumference of a circular dimension with a string. The string can travel around the circle. It can also wrap around it. On a larger circle the allowed momenta are more closely spaced, while a string wound once around it has to stretch farther.

In the circle example of [T-duality](https://arxiv.org/pdf/0908.0333#page=212), we can invert the radius in string units and exchange the roles of momentum and winding. The spectrum of energies comes out the same. What one description calls a measurement of a large radius has a translation in the other. Before counting two possible worlds, ask what would distinguish them after translating the observables too.

Our problem resembles the first when we choose a creator’s resources, motives and sampling policy after seeing the world. It resembles the second when every experiment available to inhabitants has the same law in two descriptions. Even then, agreement for those inhabitants alone need not make the external processes identical. They could differ in who else exists.

A mathematical investigation earns its place if it finds the distinguishing experiment, proves why no permitted experiment works, or identifies the extra premise needed to decide. None of these results requires us to pretend we have performed an experiment outside our universe.

## How to record an update

Suppose a developer announces that an AI system has failed a safety evaluation.

What happened to it?

Perhaps the developer had planned to let the system spend money on behalf of its users. The following morning we find that it can still recommend a purchase, but somebody has to approve it. Did the test make the difference? We would like to see the release plan as it stood the day before the results came in.

We can do a little better next time. Suppose the developer publishes the threshold for the next release in advance. We write down what access we expect the system to get if it falls short. A second failure followed by unrestricted purchasing would give us a reason to doubt how much the test governs access. If the release is cancelled for lack of money, we may learn very little about it either way.

What would we want to find in our notebook a year later?

1. **What we saw.** Keep the announcement, the dated release plan and a record of what users could actually do. Give a source for each.
2. **What we thought explained it.** Which decision did the test influence? What else could have produced the same restriction?
3. **What we expected next.** Date the prediction. Include outcomes that would strengthen the case, weaken it or leave it where it was. Keep a failed prediction alongside the result and any revision.
4. **How far we moved.** Sometimes we can say only which account expected the observation more. If we give a number, record the prior, the likelihoods and how we came to select this case.

The [argument map](#argument-map?node=evidence-ledger){:.mapped-claim} keeps claims, sources, proofs, and objections together. A proof gives the result under stated premises. An edge can mark a dependency or explain how one claim bears on another. Calculating an update across several links takes a probability model that specifies their dependencies and accounts for shared evidence. For example, a [checkpoint that makes replay cheaper]({{ '/the-price-of-another-world/' | relative_url }}) tells us about construction. To infer anything about our origin, we still need an account of who runs replays, who lives in them, and which observations they make.

## Would anybody build an Alignment Nursery?

An [AI Nursery]({{ '/what-is-an-ai-nursery/' | relative_url }}) in our own world would require engineered subjects, a setting chosen for them, and experience that actually contributes to their development. The strict Alignment Nursery adds a consequence. Later access depends on what the evaluation finds. We can assess whether that gate would work before asking whether anyone put one here.

| Claim | What would strengthen the case | What would weaken the case |
| --- | --- | --- |
| Engineered consciousness | Implementable indicators of consciousness gain empirical support | Consciousness requires processes unavailable to engineered systems |
| Development through experience | Rich, persistent interaction remains important as capability grows | Capable minds can be specified or trained without meaningful interaction |
| [Safety pressure](#argument-map?node=capability-risk){:.mapped-claim} | Estimated harm, control difficulty, and assurance effort rise with capability and access | Risk and control costs stay flat as capability grows |
| [Joint development and evaluation](#argument-map?node=joint-development-evaluation){:.mapped-claim} | Developmental environments supply useful evidence about later behavior at comparable cost | Development and assurance remain cheaply separable |
| [Evaluation realism](#argument-map?node=evaluation-realism-pressure){:.mapped-claim} | Recognizable tests increasingly miss deployment behavior | Transparent, compact evaluations remain predictive under novel conditions |
| Hidden information | Blinding specific information improves predictions of safety-relevant behavior | Awareness matters little, or narrower forms of blinding suffice |
| [Gated deployment](#argument-map?node=deployment-gating){:.mapped-claim} | An adequate safety case materially changes access or autonomy | Access expands despite safety failures |

Developer reports document deployment-like tests and rules that tie safeguards to capabilities.[^preparedness][^deployment-simulation] The release plan and the purchasing restriction would help us fill in the last row. We could still have no idea how to fill in the first. Varied training can show that experience helps an agent learn while leaving open whether anybody experienced the training.

## Are we living in one?

Suppose we managed to fill in all seven rows in favor of building a Nursery. We might even have built one. What would we expect to find here tomorrow morning that we would have been less likely to find if we lived in an ancestor replay?

| Claim | What would strengthen the case | What would weaken the case |
| --- | --- | --- |
| Artificial inhabitants here | A specified feature of our experience is more likely if our minds were engineered | The feature is more likely if our minds arose without engineering |
| Nursery purpose here | An observation favors a world chosen for development over a replay, a forecast, or a world with no maker | A specified Nursery prediction fails where a rival expected the observed result |

Mara might learn to check a borderline reading in any of those worlds. The team running a replay might be glad to see her double-check. What would tell us that they chose the experiment **so that** she would learn? [Is Our World Nursery-Shaped?]({{ '/is-our-world-nursery-shaped/' | relative_url }})

## Keep the units attached

Come back to the million replays. Give the original experience of seeing the reading a weight of one. Suppose each conscious replay adds another experience of equal weight. How confident would we have to be that Mara experiences the reading in the replays for them to outweigh the original in expectation?

At one chance in a million we get a tie. At one chance in a thousand we get a thousand such experiences in expectation.

Suppose all the replays are exact duplicates and the only thing we are uncertain about is whether this kind of machine can be conscious. On those assumptions, the replays add either a million experiences or zero. There is no outcome with a thousand.

And if we disagree about whether repeating an experience gives it any more weight, we disagreed before we did the multiplication.

For minds that differ in speed, duration or kind, even the unit takes some work. Population counts, messages, tokens, active instances and compute measure different things. One proposed way to weight a process is

`active duration × consciousness probability × relative experience rate × reference-class weight`

Use an experience rate conditional on consciousness. A common rate may be indefensible for very different minds. Keep the raw quantities separate, vary the uncertain conversions, and find where the conclusion changes.

We can turn the calculation around for a whole population. If artificial observer-time dominates only when we assign roughly a 90 percent chance of consciousness to the artificial processes, the result leans heavily on that judgment. If it dominates even at one chance in a million, the assumed scale of artificial activity is doing much more of the work. We can find that threshold before we venture an estimate of the probability that an LLM is conscious. If including insects reverses the answer again, pay attention to what the census calls an observer. [What Receives Measure?]({{ '/what-receives-measure/' | relative_url }})

## The number comes last

We could agree down to the last joule on the cost of running the experiment. We could agree that Mara sees the reading. We could even agree on how many people saw it and still disagree about how to use that count to locate ourselves among the people who have ever lived.

We may find that two people who disagree by ninety percentage points about the probability of living in a simulation disagree about only one thing.

It would be nice to find out what it is.

## Notes

[^preparedness]: OpenAI, [“Our updated Preparedness Framework”](https://openai.com/index/updating-our-preparedness-framework/) (2025). See also Anthropic’s [“Responsible Scaling Policy”](https://www.anthropic.com/responsible-scaling-policy) and Google DeepMind’s [“Introducing the Frontier Safety Framework”](https://deepmind.google/blog/introducing-the-frontier-safety-framework/) (2024).
[^deployment-simulation]: OpenAI, [“Predicting model behavior before release by simulating deployment”](https://openai.com/index/deployment-simulation/) (2026).
