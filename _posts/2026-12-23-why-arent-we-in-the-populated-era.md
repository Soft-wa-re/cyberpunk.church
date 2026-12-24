---
layout: post
title: "Why Aren’t We in the Populated Era?"
section: "Interstellar Competition"
order: 3
argument_graph: epistemic-map
argument_graph_view: why-arent-we-in-the-populated-era
---

If technological societies can grow into interstellar populations, why might we find ourselves before that transition? A civilization could spend a short time learning to sustain industry off its home world and a very long time living across many worlds. If the later stage contains most of the observers, it seems natural to ask why we are here instead.

## An origin deadline leaves the census open

An expansion front can cut short the time in which another civilization can [arise independently](#argument-map?node=grabby-origin-deadline){:.mapped-claim}. That changes the distribution of **origins**. Our question also counts observers who live long after those origins, including people born into an already populated region. Those later observers could be scarce if expansion mainly builds unattended infrastructure. They could be abundant if the new settlements are densely inhabited. How much space a civilization controls leaves both possibilities open.

Walter Barta presses this observer-counting objection to grabby aliens. Bradford Saad considers a possibility in which a grabby civilization replays its own early history. The people in those runs could see an apparently young world while their hosts occupy mature domains. Our [competitive forecasting proposal](#argument-map?node=competitive-forecasting){:.mapped-claim} supplies a different possible motive for generating early-looking worlds. It also gives an incumbent cheaper options that might generate no such observers. [Barta](https://philpapers.org/rec/BARTGA-19) · [Saad](https://philarchive.org/rec/SAACEA)

## Growing populations renew the young stage

There is a natural way for an old, populated region to contain mostly young settlements. Suppose a network of settlements doubles every generation and existing settlements all survive. By generation 100, only half the settlements were present at generation 99. Only one in 1,024 was present ten generations ago. The network is old and most addresses are young.

[Lean checks a finite snapshot bound.](#argument-map?node=growing-census-youngness){:.mapped-claim} If the site count grows by at least a factor *g* each step, a site sampled with equal weight at the later date has probability at most *1/g^k* of being at least *k* steps old. Every such site had to exist at the earlier date. This assumes one ticket per site and sustained growth over those steps. When growth saturates, the same model lets the sites age. And a young outpost may inherit old technology and know about the populated sky. To explain our evidence, the age that matters is the age of an eligible local history, not merely the age of an address.

A reporting cutoff can produce a related bias. Suppose a common outcome occurs in 90% of trials but takes four generations longer to report than the other outcome. If the cumulative number of trials launched doubles each generation, then by a shared report deadline the faster outcome can be drawn from sixteen times as many trials. The common outcome supplies only 9 out of 25 reports at that cutoff, even if every report eventually arrives. Alan Guth discusses youngness and time-delay biases in the very different setting of eternal inflation. The finite models here show precisely where the sampling choice enters without making claims about inflation or which cosmic cutoff is correct. [Guth’s review](https://arxiv.org/abs/hep-th/0702178) · [Guth and Vanchurin on time-delay bias](https://arxiv.org/abs/1108.0665)

## What replay would have to buy

Pick a finite census and specify a reference class that could include observers from either stage. For example, the class might require sustained, coherent experience and the ability to investigate the world, while leaving whether the observer sees a populated sky to be explained. Use the same measure for original and simulated histories. Define the stage from the surroundings available to the observer. A replay run late by its host can present an early stage to its inhabitants.

Let *E* be the qualifying mass of early originals, *M* the qualifying mass of mature originals, and *R* the qualifying mass of early replays. For this model, assume replays add nothing to the mature group. Then the early side has mass *E + R* and the mature side has mass *M*. [Early observations take a strict majority exactly when the replay mass exceeds the deficit *M − E*.](#argument-map?node=early-replay-census){:.mapped-claim}

Suppose mature worlds would contain a thousand qualifying observers for every early original. Under this model, making early observations the majority requires more than 999 qualifying replay observers per early original. More than **99.9% of the early observers** would then be simulated. A replay explanation for early typicality under a huge original-population imbalance commits us to a predominantly simulated early group.

The same arithmetic can rule the proposal out. If resource limits cap the amount of qualifying replay below the deficit, early observations stay in the minority. Buying more forecasts improves the census only to the extent that they actually execute [histories that qualify](#argument-map?node=matching-histories){:.mapped-claim}. Running a thousand paths from one checkpoint leaves open how many times the shared past is counted.

The same replay batch has to satisfy both tests. [Lean connects the census to the cost of competing with fresh trials.](#argument-map?node=early-replay-census){:.mapped-claim} With fixed start-up cost, work per run, and eligible yield, check the largest batch affordable after reserving resources for other activities. If it fails either test, every smaller batch fails at least that test. This gives the [solar compute budget]({{ '/can-a-solar-system-simulate-a-planet/' | relative_url }}) a precise role while leaving the eligible yield an explicit assumption.

## Can recursion make up the deficit?

Give the original early group one unit of observer measure and the mature group a thousand. Suppose the first replay generation spends 100 units of work. Later generations use at most four fifths as much work as the preceding one. Even with arbitrarily many generations, the [cumulative work ceiling]({{ '/when-worlds-make-worlds/' | relative_url }}) is 500 units.

Suppose one unit of work can produce at most one newly counted unit of eligible early measure. Then the largest possible early group has 501 units. It can never overtake the mature group. [Lean checks this exclusion for every finite depth.](#argument-map?node=replay-yield-ceiling){:.mapped-claim} A uniform cap on newly counted eligible measure per unit of work, multiplied by the total work ceiling, is all the replay mass this model can supply. If that ceiling merely equals the deficit, the early group can at best tie.

The example gives a target for physical and philosophical work. We need a defensible upper bound on eligible measure per resource consumed. A count of candidate outcomes cannot serve as that bound. If a shared checkpoint yields many paths, the yield calculation must account for which histories the shared computation actually implements and how the measure counts them. A fixed limit on simultaneously active simulations also leaves cumulative work open unless we know how long they run or how each generation's spending changes.

## What would make the explanation stronger?

This calculation needs a reason to expect a large mature-to-early ratio in the first place. A civilization could occupy a vast volume while supporting little eligible experience. An infinite census would require a limiting or weighting rule, and different rules could change the ratio. We also have to set the eligibility rule independently of the early appearance we are trying to explain.

The research question is whether physical resources and the chosen observer measure bound either population tightly enough to distinguish these stories. If mature domains contain few eligible observers, early typicality can arise without replay. If mature domains contain many, we need to show that a credible reason to simulate yields enough matching histories to overcome that population.
