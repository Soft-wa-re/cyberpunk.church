---
---
Vidal represents a pure quantum state by tensors linked along a chain. If the relevant Schmidt ranks stay polynomially bounded throughout a polynomial-size circuit, his method gives an efficient classical simulation under its arithmetic assumptions. A simple final state alone gives no such guarantee.

## Four entries, two different structures

Consider two tables of coefficients, each scaled by ½ for normalization.

    1  1        1  1
    1  1        1 −1

All four basis outcomes have the same squared magnitudes in either table. Only the first table [factors into one column times one row](#argument-map?node=coefficient-sign){:.mapped-claim}. The second has a nonzero determinant. Lean checks the obstruction before the common scaling.

This is a small example of representation cost. It gives no lower bound for all possible simulation algorithms. Even a compact description can require a long sequence of updates.

[Branching MERA]({{ '/research/evenbly-vidal-2014/' | relative_url }}) supplies an important comparison. Efficient local predictions can survive extensive entanglement in a differently organized network.

**Open question.** Which cuts stay inexpensive throughout the evolution of a system with many environmental records?
