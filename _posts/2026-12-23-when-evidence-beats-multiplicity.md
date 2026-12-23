---
layout: post
title: "When Evidence Beats Multiplicity"
section: "Computational Cosmology"
order: 2
argument_graph: epistemic-map
argument_graph_view: when-evidence-beats-multiplicity
---

A trillion simulated observers. A billion originals. If every observer gets one ticket, the simulated group holds about 99.9% of them.

Now suppose you know something about yourself that is true of every original and just one in ten thousand simulated observers.

Only a hundred million simulated tickets survive. The billion originals are still in the draw. Your simulated share is now **one in eleven**.

## Losing ground and losing the lead

Call the starting masses *S* and *B*. Let *x* and *y* be the fractions in those groups that match the same evidence.

    Simulated share after filtering = Sx / (Sx + By)

Two questions that sound almost identical have different answers.

* Does the simulated group lose share? With both groups initially present, yes, exactly when *x < y*.
* Does it lose its majority? [The originals take the lead exactly when Sx falls below By.](#argument-map?node=evidence-threshold){:.mapped-claim}

At one match per thousand simulated observers in our example, the two groups tie. At one per hundred, the simulated group loses most of its tickets and still wins comfortably.

If neither group contains a match, the observation has ruled out this entire sampling model. Our Lean calculation returns no conditional share in that case.

## A second draw

[Kipping's model comparison]({{ '/research/kipping-2020/' | relative_url }}) adds another uncertainty. Perhaps there is no population of simulated observers at all.

Consider two models with equal prior weight. In the first, three quarters of observers are simulated. In the second, none are. The initial average is 3/8.

Now take an observation certain under the first model and only a quarter as likely under the second. Suppose it leaves the split *inside* the first model unchanged. The models now have odds of four to one. The average becomes

    4/5 × 3/4 = 3/5

[The ceiling moved because the model weights moved.](#argument-map?node=posterior-weight){:.mapped-claim} This is our example with different likelihoods. Kipping's existence-only comparison uses equal likelihoods.

Both calculations require choices about what gets a ticket. Things become stranger when several histories share the very same person up to the moment of the draw.

[Next — How Many Times Did Yesterday Happen? →]({{ '/how-many-times-did-yesterday-happen/' | relative_url }})
