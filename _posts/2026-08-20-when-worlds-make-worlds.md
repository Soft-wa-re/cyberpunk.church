---
layout: post
title: "When Worlds Make Worlds"
date: "2026-08-20"
section: "When Realities Reproduce"
order: 10
argument_graph: epistemic-map
argument_graph_view: when-worlds-make-worlds
tags:
  - Simulation
  - Measure
---

Imagine the first artificial mind asking us how long it took to make her. Should we count the time it took to evolve the people who built her? How much of that time will it take to make her sister?

Biology had to get a civilization into the business of making minds only once. After that, each new mind might cost a fraction of what it took to develop the first one. [A civilization could conceivably produce more conscious lives than biology produced on the way to that civilization.](#argument-map?node=simulation-replication-advantage){:.mapped-claim}

Against that replication advantage stands [the physical cost of producing those lives](#argument-map?node=physical-reproduction-cost){:.mapped-claim}. It includes the world they interact with and the work their own decisions bring into the calculation. The most successful of them may want to make worlds of their own.

[When realities can reproduce](#argument-map?node=world-reproduction){:.mapped-claim}, what becomes of the population that got the process started?

## How much reality can intelligence make?

Give a civilization a finite supply of energy, equipment, time and accessible matter. Ask it to maximize the number of independent lives. Now ask it to maximize the duration of a single life. Finally ask for the largest possible collection of answers to the question *What would have happened if we had done something else?*

A civilization that maximizes headcount might spend tomorrow’s resources starting new lives while everyone alive today wants to wake up tomorrow. The third project has a powerful incentive to [share as much of the past as possible]({{ '/how-many-times-did-yesterday-happen/' | relative_url }}). It might produce an immense collection of futures with very few people in the part we recognize as our own time.

Pick one question about our origins. Let *E* be the evidence that makes a life relevant to it. For a project that requires additional work, compare

    Y(E) = additional observer weight with evidence E
           ───────────────────────────────────────────
                     additional work

The two quantities must refer to the **same change** in what gets run. Give a thousand new futures to yesterday’s observer. Under a rule that counts executions of yesterday, the gain in yesterday’s population is zero. Spend the same work on independent runs and it might be substantial. [Sharing can make a whole set of experiments cheaper](#argument-map?node=work-without-measure){:.mapped-claim} without increasing the number of people who were there to ask the question.

If no feasible plan produces more than *Y* units of new weight per unit of work, [a budget of *W* can add at most *YW*](#argument-map?node=limits-of-creation){:.mapped-claim}. This requires a bound that survives reuse, including projects that share setup costs. We do not have such a bound for minds like ours. Even if we did, maximum output and actual production could be very far apart.

## One machine on Monday, three on Tuesday

Return to the [two physicists who inherit different laboratory records]({{ '/the-architecture-of-many-worlds/' | relative_url }}#who-sees-the-result). Suppose the two alternatives have equal Born weight. In one the lab creates one new mind. In the other it creates three. Give every new mind a unit within its history and multiply by that history’s Born weight. The lab has added half a unit on one side and one and a half on the other. **Three quarters** of the new weight belongs to the second history.

We could instead choose a history by its Born weight and then choose one new mind there. Now the second history gets **half**. Either rule leaves the physicist’s detector odds alone. They disagree about whom we are sampling. Splitting the second history into a thousand finer descriptions of a dust grain need change neither answer.

A machine that samples one continuation can reproduce the average yield of two units under the first rule across many trials. On a particular run it supplies either one mind or three. A machine that sustains the whole branching evolution owes every one of those minds a future in its own history. [Which task did we price?](#argument-map?node=schedule-yield){:.mapped-claim}

## How much comes back in the next generation?

Now fix a rule for counting experience. In a world that produces only worlds of its own kind, write *R* for the expected weight of the first generation of children per unit of parent weight. If the same rate applies at every generation, one unit at the root gives

    1 + R + R² + R³ + …

At *R* = ½ all descendants together approach the weight of the original generation. At *R* = 1 each generation contributes as much as the first. The model allows arbitrarily many generations in either case. Only the first series has a finite sum. [Depth alone tells us very little.](#argument-map?node=reproduction-convergence){:.mapped-claim}

Now let the children have different laws. A [reproduction table](#argument-map?node=reproduction-kernel){:.mapped-claim} has one row for each kind of parent and one column for each kind of child. Entry *Kᵢⱼ* is the expected weight of children of kind *j* produced per unit of parent weight of kind *i*. For a fixed table with nonnegative entries and linear production, the expected weights in the [next generation](#argument-map?node=recursive-observer-reproduction){:.mapped-claim} are

    m(next) = m(now) K

The row totals tell us how prolific the parents are. The columns tell us where their children live. Multiplying the table again assumes that the children have the resources to repeat the process. A civilization running inside another civilization’s computers cannot budget the same machinery a second time.

## Who pays for the grandchildren?

A program can instruct each world to start another copy of itself. [Those few words can be cheap to specify and impossibly expensive to execute.](#argument-map?node=description-execution-distinction){:.mapped-claim} Reusing a computer limits how much machinery we need at once. It still takes work to run the computer again. If each generation uses at most half the work of its predecessor, [the total through any finite depth is at most twice the first bill](#argument-map?node=cumulative-reproduction-work){:.mapped-claim}.

Natural reproduction poses a different question. If a physical process gives rise to a region with its own resources, charging every subsequent event to a parent computer would be a mistake. [Clément Vidal](https://arxiv.org/abs/0803.1087) explores the gap between simulating a universe and bringing one into existence.

And if a mathematical structure already contains its inhabitants, perhaps nothing we do increases the number of structures at all. The question then becomes whether our activity changes the weight of their inhabitants. The answer we give to the child on the swing reaches all the way into cosmology.
