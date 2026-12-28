---
---
Schwitzgebel imagines a company selling snapshots of a running world. People in different copies remember the same past, yet each copy can take a different turn. The essay asks how we should think about those other lives.

## Our checkpoint model

We asked a narrower question. When would the operator save work? Let *P* be the cost of the shared past, *F* the cost of each continuation, and *O* the total overhead of saving, copying and scheduling branches.

    Independent runs    N × (P + F)
    Shared checkpoint   P + N × F + O

For at least one run, [sharing saves work](#argument-map?node=checkpoint-savings){:.mapped-claim} exactly when *O < (N − 1) × P*. The shared [work model]({{ '/the-price-of-another-world/' | relative_url }}) also allows unequal continuation costs. Both schedules run the same continuations, and the shared one needs a copyable checkpoint or a way to prepare the required state within the overhead. The calculation is ours.

Our [branching argument]({{ '/can-observer-measure-survive-optimization/' | relative_url }}) shows what happens if sharing a computation and adding later continuations must both preserve the weight of the past.

**Open question.** When does a shared execution represent two observers?
