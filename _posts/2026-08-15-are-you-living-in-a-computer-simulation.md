---
layout: post
title: "Are You Living in a Computer Simulation?"
date: "2026-08-15"
section: "Dilemmas"
order: 2
argument_graph: epistemic-map
argument_graph_view: simulation-argument
---

Nick Bostrom's Simulation Argument[^bostrom-paper] asks what follows if advanced civilizations create enormous populations of conscious simulations of their ancestors. Why expect to belong to the small original population?

## The argument is not the hypothesis

Bostrom argues for a conditional trilemma. Under his premises, at least one of the following holds:

1. Almost no civilization at our stage survives to become technologically mature.
2. Almost no technologically mature civilization creates a significant number of ancestor simulations.
3. Almost all observers with experiences like ours are simulated.

The possibilities can overlap, and the argument does not assign each of them a one-in-three probability. It says we cannot confidently deny all three at once.

If enough civilizations survive and run enough faithful copies, simulated observers can dominate the relevant population. The original calculation used a common ancestral population in both terms. [Bostrom and Kulczycki’s correction]({{ '/research/bostrom-kulczycki-2011/' | relative_url }}) shows how unequal populations can skew that estimate and states the extra conditions for two repairs. The library explains [what Lean checks]({{ '/research/' | relative_url }}#what-lean-checks) in the formal versions of those results.

## What has to be true

The counting works only if several substantial premises survive.

### A simulated person must be conscious

A weather simulation does not get wet. A simulated fire does not burn the computer running it. Why should a simulated brain produce an experience rather than merely calculate what a conscious person would do?

Bostrom assumes substrate independence: reproduce the relevant structures and processes of a human brain at sufficient detail, and conscious experience can occur in that system. The mind need not be made of biological cells.

This is not a conclusion of the Simulation Argument. It is imported from the philosophy of mind. If a detailed ancestor simulation contains convincing characters but no conscious observers, it adds nobody to the population. The counting argument collapses.

### Simulations must be affordable

Bostrom uses *posthuman* to describe a civilization with capabilities far beyond ours. Such a civilization might convert planetary or astronomical resources into computation. It would not need to simulate every particle in the universe, only the minds of its inhabitants and enough of their environment to make their experiences coherent.[^simulation-faq]

The argument depends on a vast gap between the computation available to a mature civilization and the cost of reproducing one human history. If conscious minds are costly to reproduce or mature civilizations cannot accumulate the necessary machinery, we have reason to expect fewer large populations of simulated observers. Which alternative follows depends on how much qualifying simulated population civilizations can actually produce.

### Someone must choose to run them

Capability is not motive.

Advanced civilizations might consider conscious simulations unethical. They might find them useless, prohibit them, or lose every desire we can imagine for creating them.

A small minority of producers can dominate the observer population if their output is large enough relative to the original population.

This makes speculation about posthuman motives unavoidable and unreliable. Research, entertainment, nostalgia, and education are motives available to us. A mature civilization may no longer contain anything psychologically continuous with present-day humanity.

### We must know who counts as someone like us

Even if simulated minds are conscious and numerous, why should their existence tell *me* what I am?

Bostrom applies a restrained principle of indifference. If some fraction of observers with human-type experiences are simulated, and my experience gives me no reason to think I belong to one group rather than the other, my confidence that I am simulated should track that fraction.

The difficult phrase is “observers with human-type experiences.”

Do we count only historical replicas? Every biological human? Digital minds with altered memories? Brief conscious moments? Beings with unfamiliar senses? A vast population of minds unlike us does not obviously make *us* more likely to be simulated.

This reference-class problem is why Bostrom focuses on ancestor simulations. Broaden the category, and simulation becomes easier to imagine but harder to calculate.

## What the argument cannot tell us

Bostrom gives us a constraint, not a detector. He does not identify which branch is true, establish that computation can create consciousness, or tell us what advanced civilizations will value.

He also does not give us a way to estimate every possible creator.

We cannot extrapolate from humanity's computers and assume that a being outside our reality followed the same technological path. If our world is artificial, its laws may describe the constructed environment rather than the machinery beneath it. Its creators could face different resources, limits, and motives—or be so unlike us that those words no longer transfer.

Bostrom avoids that problem by making a narrower argument about civilizations with histories and observers like ours. If we are not simulated, our physics can help us reason about what our descendants might build. Learning that we are simulated would settle our own origin. It would take further evidence to infer that almost all observers like us share it.

The Fermi Paradox has a similarly limited role. An apparently unclaimed galaxy may tell us something about how often technological civilizations survive or become conspicuous. That bears on the first branch. It tells us nothing directly about creators outside our observable universe.

## What if we are not the ancestors?

The usual simulation story imagines future descendants reconstructing beings like themselves. But perhaps the inhabitants are new minds, developed in a world built for them.

That is no longer Bostrom's ancestor-simulation argument. His population estimates cannot simply be carried over: we do not know how many such minds would be created, whether they belong in our reference class, or why their creators would make them.

But his argument exposes the questions we need to answer. Can an artificial mind be conscious? Would it need an experienced world? Why would anyone create it? And what, if anything, can a mind inside that world learn about its origin?

The [AI Nursery hypothesis]({{ '/what-is-an-ai-nursery/' | relative_url }}) takes up those questions.

## Notes

[^bostrom-paper]: Nick Bostrom, [“Are You Living in a Computer Simulation?”](https://simulation-argument.com/simulation/), *The Philosophical Quarterly* 53, no. 211 (2003), pp. 243–255.
[^simulation-faq]: Nick Bostrom, [“The Simulation Argument FAQ”](https://simulation-argument.com/faq/) (2025), especially the distinction between the Simulation Argument and the Simulation Hypothesis and the discussion of computational feasibility.
