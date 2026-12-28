---
layout: post
title: "Which Reports Reach the Observer?"
section: "Computational Cosmology"
order: 11
argument_graph: epistemic-map
argument_graph_view: which-reports-reach-the-observer
---

Two explanations of a pair of laboratories predict different proportions of matching readings. One predicts a match on 90% of trials. The other predicts a match on 10%. Given the complete records, we would expect to tell them apart.

Now suppose the observer sees only reports that made it into an archive. Can both worlds predict that exactly half the archived records are matches?

## The same filter in both worlds

If the archive applies the same rule to both worlds and retains some records of each kind, there is no way to make the two distributions equal. The rule multiplies the weight of any particular outcome by the same factor in both models. The match-to-mismatch odds in each world move by the same ratio, so the underlying discrepancy survives.

[Lean gives the exact test for many report categories.](#argument-map?node=report-selection-overlap){:.mapped-claim} If two models use the same positive retention factors on the surviving categories, the distributions of the surviving reports agree exactly when the original weights are proportional on those categories. If the archive keeps only matches, both archives say the trials always match. The information that distinguished the laws was lost along with the mismatch reports.

## Different filters in different worlds

If the models have different reporting rules, they can agree while retaining both kinds of report. Start with 100 trials in each world. The first has 90 matches and 10 mismatches. The second has 10 matches and 90 mismatches. Keep 10 of each kind in both worlds. Both archives now contain half matches and half mismatches.

Could they agree while each keeps more than 20 reports? Any common archive has at most 10 matches, because the second world has only 10. It has at most 10 mismatches, because the first world has only 10. So 20 is the largest possible common archive at equal retention. If different retention levels are allowed, a larger archive with the same proportions can be thinned to the size of the smaller one. The smaller archive still cannot exceed 20.

In the general finite case, take the smaller original weight in each report category and add those weights. That overlap is the greatest mass both models can retain in common through deletion alone. For probability laws, the discarded fraction required to reach that overlap is the total variation distance. The Lean proof makes the deletion constraint explicit. [Levin and Peres on overlap and total variation](https://darkwing.uoregon.edu/~dlevin/MARKOV/)

## Two things the evidence can test

If both worlds must retain at least 30% of their trials, their archives in this example cannot agree. Knowing how complete the record is makes the experiment more informative. Taking another sample from an equally incomplete archive may refine our estimate of the archived proportions while leaving both models viable.

For an observer inside a world, a missing report could mean a lost record, a selection rule for which observers see it, or a decision by a simulator to continue some histories. These are different mechanisms. The comparison here assumes that reports can be omitted but cannot be rewritten. It gives a way to ask how selective a mechanism would have to be to hide a particular difference. In a cosmological application, that constraint must come from an explicit account of which observers could have supplied the evidence. [Srednicki and Hartle on self-location and evidence](https://arxiv.org/abs/0906.0042)

[Next — Can You Simulate a World Backward? →]({{ '/can-you-simulate-a-world-backward/' | relative_url }})
