---
---
Blume-Kohout and Zurek compare random joint states with states produced by a simple branching model. In their branching ensemble, many separate environmental fragments can reveal the same system information. Typical random states in the comparison ensemble spread that information in a way that makes small fragments much less useful.

## What one fragment can tell you

Imagine two paths contributing real amplitudes *a* and *b* to an output. If the conditional environment states are products of normalized fragment states, the interference term is twice *ab* times the product of their overlaps. For nonzero contributions, [one orthogonal fragment eliminates that term](#argument-map?node=fragment-records){:.mapped-claim}. If each overlap has magnitude at most ½, ten such fragments reduce the magnitude of the cross term to at most 1/1,024 of its unmarked value. The proof bounds the squared term, allowing either sign. This estimate requires product records.

Redundancy asks a further question. How many disjoint fragments can each reveal the label? Our exact decoder needs at least as many symbols per readable fragment as there are alternatives. The paper allows partial information. The arithmetic here assumes neither a generic random environment nor the ability to copy arbitrary unknown quantum states.

Our [local propagation bound](#argument-map?node=redundancy-front){:.mapped-claim} limits how rapidly new readable records could accumulate on a line. It applies to a classical bit introduced at one endpoint.

**Open question.** How much redundancy survives when fragments interact with one another?
