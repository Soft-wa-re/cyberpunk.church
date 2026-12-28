---
layout: post
title: "When Evidence Beats Multiplicity"
section: "Computational Cosmology"
order: 2
argument_graph: epistemic-map
argument_graph_view: when-evidence-beats-multiplicity
---

Consider an origin model with a trillion simulated observers and a billion in the source histories. Call the latter originals relative to this set of simulations. If every observer gets one ticket, the simulated group holds about 99.9% of them.

Now suppose you know something about yourself that is true of every original and just one in ten thousand simulated observers.

Only a hundred million simulated tickets survive. The billion originals are still in the draw. Your simulated share is now **one in eleven**.

## Losing ground and losing the lead

Call the starting masses *S* and *B*. Let *x* and *y* be the fractions in those groups that match the same evidence.

    Simulated share after filtering = Sx / (Sx + By)

When at least one ticket survives, we can ask two distinct questions.

* Does the simulated group lose share? With both groups initially present, yes, exactly when *x < y*.
* Does it lose its majority? [The originals take the lead exactly when Sx falls below By.](#argument-map?node=evidence-threshold){:.mapped-claim}

At one match per thousand simulated observers in our example, the two groups tie. At one per hundred, the simulated group loses most of its tickets and still wins comfortably.

If neither group contains a match, the sampling model assigns the observation zero likelihood and the conditional share is undefined.

## A second draw

[Kipping's model comparison]({{ '/research/kipping-2020/' | relative_url }}) adds another uncertainty. Perhaps there is no population of simulated observers at all.

Consider two models with equal prior weight. In the first, three quarters of observers are simulated. In the second, none are. The initial average is 3/8.

Now take an observation with likelihood one under the first model and one quarter under the second. Suppose it leaves the split *inside* the first model unchanged. The models now have odds of four to one. The average becomes

    4/5 × 3/4 = 3/5

Only the first model contains simulated observers. Even if every observer in it were simulated, the overall share could reach only that model’s weight. [That upper limit, or ceiling, rose from one half to four fifths when the evidence changed the model weights.](#argument-map?node=posterior-weight){:.mapped-claim} This is our example with different likelihoods. Kipping's existence-only comparison uses equal likelihoods.

The example supplies both likelihoods and the within-model weights. For an application, derive both from the same observation protocol so each piece of evidence enters the update once. The existence of an affordable way to build simulations would still leave open the model weights, which worlds get built, and what observers in each group would see.

[Next — How Many Times Did Yesterday Happen? →]({{ '/how-many-times-did-yesterday-happen/' | relative_url }})
