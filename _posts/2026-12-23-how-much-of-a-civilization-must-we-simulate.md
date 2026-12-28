---
layout: post
title: "How Much of a Civilization Must We Simulate?"
section: "Interstellar Competition"
order: 2
argument_graph: epistemic-map
argument_graph_view: how-much-of-a-civilization-must-we-simulate
---

An observatory receives a 50-year-old signal from a civilization building factories in orbit. The people reading it have to decide whether to fund a shared research station far from home or develop the facilities locally. A reply to a new query could take another century.

A coarse forecast separates civilizations that will have autonomous industry by then from those that will still depend on supplies from home. Is it worth modeling the politics of the settlements, the reliability of their machines, or what individual people do?

## What would change the choice?

Suppose the extra detail distinguishes two possible trajectories within the same coarse forecast. In one, building the shared station is preferable. In the other, local investment is preferable. After weighting the payoff differences by the probabilities, say the first trajectory contributes a gain of 30 from choosing the station and the second a loss of 10.

If the planners must choose the same action for both, they build the station and expect a net gain of 20 relative to investing locally. If a detailed forecast lets them choose by output, they build the station in the first case and invest locally in the second. The expected gain rises to 30. Resolving this distinction is worth at most 10 units before they pay for it.

For any finite list of finer outputs within a coarse forecast, add the weighted gains where switching helps. Separately add the weighted losses where switching hurts. [The value of refinement is the smaller of those two sums.](#argument-map?node=decision-sufficient-forecast){:.mapped-claim} It is positive exactly when the finer outputs favor opposite actions somewhere within the same coarse output. This is a restricted application of the decision-theoretic idea that information matters through what it lets a person choose. [Howard](https://doi.org/10.1109/TSSC.1966.300074) · [Blackwell](https://doi.org/10.1214/aoms/1177729032)

## Big stakes can still admit a small model

Suppose instead that every trajectory consistent with the coarse forecast favors the same investment. Each settlement might follow a different politics, use a different source of energy, and arrive at a different standard of living. Resolving those differences still adds zero value to this choice. The stakes can grow arbitrarily without changing that conclusion.

A coarse forecast can also distinguish two classes that favor different actions. What matters is whether **the alternatives still grouped together** favor different actions. A model that resolves only the distinctions needed for the decision could match the decision value of a much richer model.

## What can the frontier finish?

Return to the [two fronts launched 50 light-years apart]({{ '/what-would-a-fast-frontier-look-like/' | relative_url }}), each traveling at 0.8 times light speed. The left frontier has about 3.47 years between receiving the first light from the right launch and reaching the meeting point, measured in the home frame. If the onboard computer completes eight units of work per year in that frame, it can finish fewer than 28 units before the meeting.

If a 20-unit calculation produces the two outcomes from our earlier example, it can finish in time. If its cost in payoff units is six, it is worth doing because the gain was ten. A 30-unit calculation misses the meeting. A fast calculation with a payoff cost of twelve finishes and still loses. [The same forecast must finish before the deadline and improve the decision enough to pay for itself.](#argument-map?node=frontier-forecast-budget){:.mapped-claim}

The example assumes fixed throughput, immediate use of the output, and no other constraints on communication inside the frontier. Its work units and payoff units are separate. An engineering estimate would need to say how much scarce capacity the calculation uses and what else that capacity could have done. The case for spending more on forecasting would be stronger if those tradeoffs were favorable across plausible models of the other civilization.

## The hard part is knowing which details matter

These calculations give value to a forecast output only insofar as it is actually available before we commit and its estimated payoff differences are calibrated. Running many scenarios from the same observations can clarify a model's implications. It cannot tell us which scenario occurred merely by generating it. If even a perfect forecast would pay less than the cost of further analysis, a weaker one cannot recover the difference under the same decision model.

The open problem is to find a setting where the decision depends on internal events and there is no comparably useful shortcut for predicting their effects. [The incentive to forecast another civilization](#argument-map?node=competitive-forecasting){:.mapped-claim} leaves [the number of observers produced by the forecast](#argument-map?node=competition-observer-gap){:.mapped-claim} open. A planner could get substantial value from thousands of coarse scenarios while creating no histories like ours. A model of our origins based on those forecasts would need to show why planners choose runs that instantiate conscious observers with our evidence and how those observers enter the census.

[Next — Why Aren’t We in the Populated Era? →]({{ '/why-arent-we-in-the-populated-era/' | relative_url }})
