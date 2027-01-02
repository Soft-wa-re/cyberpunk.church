---
---
Arrighi and Dowek examine how physical assumptions can imply computability. Their quantum model combines causal constraints with hypotheses on space, time, local state spaces, allowed scalars and initially quiescent regions. Computability alone gives no practical running time.

## A record has to get there

Our deterministic half-line model allows each site to read inputs at most *r* sites away in one step. After *n* steps, [a site can depend only on its radius nr neighborhood](#argument-map?node=record-cone){:.mapped-claim}. Copying the next site’s value each step attains this limit for radius one.

If two preparations differ only at the source, no site beyond that distance can yet decode which preparation occurred. This leaves room for correlated initial data. An [isolated island](#argument-map?node=island-factorization){:.mapped-claim} imposes a stronger restriction by ruling out remote input at every step.

Put one new bit at site zero. After ten radius-one steps, [at most eleven sites can each read the bit perfectly](#argument-map?node=redundancy-front){:.mapped-claim}. These include the source. This bound allows a different decoder at every site.

**Open question.** How does a moving boundary change the cost of simulating a region independently?
