# The Creators and the Created

[Simulation Is a Relationship](_posts/2026-08-19-simulation-is-a-relationship.md) gives the shared starting point. A world can have a causal ancestor, be implemented by another process, be intentionally brought into being, or remain open to intervention. These relations can coexist. Each needs its own argument.

- **The Creators.** What realities could a civilization like ours bring into existence? [When Worlds Make Worlds](_posts/2026-08-20-when-worlds-make-worlds.md) introduces reproduction. The construction essays price information, fidelity, and work under specified constraints.
- **The Created.** What processes could have produced the world we observe? [Continued Coherence and the Snapshot Problem](_posts/2026-08-18-continued-coherence-and-the-snapshot-problem.md) starts from successive observations. [The Island Universe](_posts/2026-12-23-the-island-universe.md) and [When Two Labs Compare Notes](_posts/2026-12-23-when-two-labs-compare-notes.md) ask how experimental access limits what inhabitants can distinguish.

A construction result can inform an origin model once the model says what gets built, which histories count, and what inhabitants can observe. Extrapolating a resource bound also requires comparable constraints on a possible host. Reproduction and the AI Nursery are applications of this approach. The thematic outline below includes earlier proposed essays. The homepage gives the order of the published essays.

## Four constraints the project must not lose

### Differential Multiplicity Principle

Under direct reweighting, a class keeps its share exactly when its mean multiplier equals that of its complement, assuming both groups start with positive mass and the final total is positive. Uniform multiplication and independence are sufficient cases. See [The Differential Multiplicity Principle](_posts/2026-08-21-the-differential-multiplicity-principle.md).

### Upstream position and observer weight

Within an implementation model, *base* means having no upstream implementation. A world with that status could still have a causal ancestor. An observer-weighted comparison requires a prior and a sampling rule, whether the model has one starting world, several, or no first implementation layer.

### Persistent simulations and snapshots make different predictions

Continued coherent experience strongly discriminates against cheap snapshot observers, false-history observers, and Boltzmann-type fluctuations when those models assign low probability to the next coherent observation.

It does not necessarily discriminate between a persistent faithful simulation and a persistent world without upstream implementation:

```text
P(next evidence | history, persistent simulation)
    ≈ P(next evidence | history, persistent world without upstream implementation)

P(next evidence | history, snapshot)
    ≪ P(next evidence | history, persistent world)
```

Observer histories make causal continuity explicit. A model on histories or moments still needs weights and conditional predictions for successive observations.

### Host physics and child physics may differ

A host world with laws `theta_H` may implement a child world with laws `theta_C`:

```text
theta_H ≠ theta_C
```

The host's physics sets its available resources. The child’s effective physics sets what a faithful implementation must reproduce. A designer might choose the target physics for a purpose. A cost estimate needs the host constraints and the fidelity required by the task.

## Formal vocabulary

Introduce notation only when it answers a specific ambiguity.

- `M` — a model or ontology describing which realities and observers are generated.
- `E` — the evidence available to the observer, including the continuation of a coherent history.
- `H` — a candidate observer history or implemented causal history.
- `mu_M(H)` — the measure assigned to `H` under model `M`.
- `theta_i` — a world type or effective set of physical laws.
- `K_ij` — expected descendant observer-history measure of type `j` produced per unit parent measure of type `i`.
- `D` — a world causally develops or refines minds.
- `T` — a world provides alignment-relevant evidence about minds.
- `G` — capability, freedom, or access is gated on that evidence.

Self-location takes the general form:

```text
P(H | E, M) ∝ mu_M(H) × P(E | H, M)
```

Writing this expression does not solve the measure problem. It exposes where assumptions enter.

# Prelude — Two Dilemmas

## 1. Where Is Everybody?

Job: Introduce the absence of obvious extraterrestrial civilizations and establish the boundary between same-level inference and speculation about upstream realities.

The empty sky constrains combinations of common life, long technological survival, feasible expansion, conspicuous engineering, and adequate searches. It says little about realities outside our causal level.

Destination: A strong constraint can still have a deliberately limited domain.

## 2. Are You Living in a Computer Simulation?

Job: Present Bostrom's Simulation Argument as a special population argument, not a proof and not a complete theory of simulation.

The argument exposes the first foundational problem: multiplying observer instances does not yield a probability until we specify consciousness, reference classes, implementation, and measure.

Destination: Bostrom is the doorway into the project, not its final framework.

# Part I — The Anthropic Foundation

## 3. More Copies Are Not More Probability

Job: Separate multiplicity from measure.

Possible copies can arise through spatial duplication, quantum branching, cosmological reproduction, biological reproduction, constructed worlds, and mathematical or computational plenitude.

The existence of copies does not tell an observer which copy to expect to be. Introduce the sampling problem. Leave the exact neutrality test to the Differential Multiplicity Principle essay.

Destination: Every population argument owes the reader a measure.

## 4. What Receives Measure?

Job: Make the units explicit before attempting any observer census.

Candidates include worlds, branches, physical implementations, observer instances, observer moments, persistent observer histories, and civilizations or lineages.

Humans, animals, model instances, tokens, and inference calls are not naturally expressed in one unit. Stocks cannot be compared directly with flows. A reference class determines which possible observers are treated as self-locating alternatives.

Destination: `mu(H)` identifies the object of inquiry; it does not specify the weighting rule.

## 5. Continued Coherence and the Snapshot Problem

Job: Use sequential evidence to distinguish persistent-world models from cheap snapshot and false-history models.

If a model creates only a present observer-state with apparent memories, it must also explain why the next observation continues the same stable history. Each ordinary continuation can lower the relative likelihood of ephemeral models.

Ordinary continuation disfavors any model that assigns it low likelihood, including some snapshot models. Two persistent models can have the same conditional predictions even when they posit different implementation relations.

Boltzmann brains and snapshot observers are adversarial cases for proposed measures. They are not automatically solved by replacing observer moments with histories, especially when a snapshot contains encoded false memories of a history it never experienced.

Destination: Ask which model generated the causal history, not only which current observer-state exists.

## 6. Simulation Is a Relationship

Job: Define simulation without treating it as a separate species of universe.

Distinguish causal ancestry, physical containment, implementation, intentional construction, observation, and control.

A black-hole daughter universe can have a parent without being a simulation. A civilization can initiate a universe without controlling its development. A mathematical structure can be discussed without positing a unique implementation layer.

Ask which relation the word *base* refers to and which independently specified rule sets observer weight.

Destination: Use *simulated* for a world realized by a further process. Use *base* only when a model specifies that there is no such upstream implementation.

## 7. Many-Worlds Without Branch Counting

Job: Use quantum branching as the clearest warning that multiplicity and equal counting are different ideas.

Many-Worlds is not evidence for simulation. It is a stress test: a theory may contain many outcomes while requiring a non-counting measure over them.

Destination: A multiplicity mechanism must arrive with a weighting rule or an explicit admission that the rule is unresolved.

# Part II — The Reproductive Structure of Reality

## 8. When Worlds Make Worlds

Job: Move from a static population of observers to a genealogy of observer-containing realities.

Begin with the intuitive tension:

```text
simulation replication advantage
    versus
physical cost per descendant observer history
```

Bostrom emphasizes the possible replication advantage. The correction is that minds and worlds consume physical resources, and recursive layers need not reproduce observer measure faster than it is diluted or discounted.

For a finite collection of world types, define:

```text
m_(n+1) = m_n K
```

where `K_ij` is measured in descendant observer-history measure, not raw simulations or processor operations.

Destination: The existence of nesting is less important than the measure-weighted reproduction rate.

## 9. Does Recursive Observer Measure Converge?

Job: Make simulation depth a branching-process question.

The total descendant measure is formally:

```text
m_total = m_0 (I + K + K^2 + ...)
```

In a finite model it converges when the spectral radius of `K` is below one. At or above one, the model needs a cutoff, normalization, resource constraint, or different measure rule.

Do not turn this toy result into premature cosmology. Its purpose is to show exactly which undefined quantity casual arguments about infinite nesting hide.

Destination: Simulation depth emerges from recursive reproduction; it is not an independent prior penalty.

## 10. Description Cost Is Not Execution Cost

Job: Preserve the correction to the algorithmic-complexity argument.

A deeply recursive generator may have a short description. Running it can still consume enormous time, energy, memory, and error-correction resources.

Algorithmic probability may supply a prior over complete generators. It does not automatically supply the amount of observer measure physically executed at each depth.

Destination: Keep generator priors and physical reproduction rates in separate terms.

## 11. The Differential Multiplicity Principle

Job: State the lemma explicitly and show why variable laws matter.

Neutrality for a specified class requires equal effective reweighting of the class and its complement.

If world types differ in habitability, available energy, computation costs, civilization formation, or constructed-world production, multiplicity reweights observer locations.

Destination: A multiverse changes simulation odds whenever it differentially produces simulation-fertile worlds.

## 12. Host Laws, Child Laws, and Simulation Fertility

Job: Generalize the reproduction matrix without projecting our physics upward.

Use `K(theta_i, theta_j)` for descendant observer-history measure with child laws `theta_j` produced by a host with laws `theta_i`.

The host's computation costs constrain production. The child's laws are design variables or inherited outcomes and may serve a different purpose. A host need not simulate its own physics.

Destination: Observed child physics cannot by itself reveal the host's computational fertility.

## 13. Observer-Weighted Selection Over Laws

Job: Explain the surprising consequence of differential reproduction.

Worlds with different laws may become differentially represented down the genealogy of constructed realities. This changes the composition of descendants under the stipulated measure. The starting population can remain fixed.

Smolin provides a conceptual comparison:

```text
laws → black holes → daughter universes → physical selection

laws → intelligence → constructed worlds → observer-weighted selection
```

Destination: Physical laws can affect not only whether observers exist, but which descendant law environments dominate observer measure.

# Part III — Why Would Expensive Worlds Be Generated?

## 14. Why Generate an Entire World?

Job: Establish the fixed-cost/value question before selecting a motive.

Candidate purposes include development, alignment evaluation, scientific experiment, historical reconstruction, inference or search over emergent histories, entertainment, art, habitat, preservation, and purposes not represented in human institutions.

The existence of a possible motive does not establish that the motive is common, economical, or relevant to our world.

Destination: Purpose hypotheses are downstream competitors that must earn likelihood differences.

## 15. The AI Nursery

Job: Define development as one candidate purpose.

Let `D` mean that experience inside the world causally contributes to what its artificial inhabitants become. A world containing artificial minds is not a Nursery unless development is part of its function.

Destination: Preserve the broad AI Nursery without importing alignment, hiddenness, or deployment gates into its definition.

## 16. Alignment Testing and the Alignment Nursery

Job: Separate development from testing before describing their intersection.

Let:

- `D` — the world develops or refines minds;
- `T` — the world generates alignment-relevant evidence;
- `G` — capability, freedom, or access is gated on that evidence.

Then:

```text
AI Nursery = D
Alignment test environment = T + G
Alignment Nursery = D + T + G
```

Safety pressure explains why a creator might pay the cost. It is not the foundation of the project and not evidence that our world is such a system.

Development and evaluation may share one environment. That possible economy should be evaluated rather than placed in the definition.

Destination: Alignment Nursery is a precise candidate purpose, not a synonym for every hidden or morally difficult world.

## 17. Worlds as Inference Over Histories

Job: Develop history search as a sibling purpose.

Alignment testing asks roughly:

```text
P(latent agent properties | observed trajectory)
```

History search asks roughly:

```text
P(trajectory | desired endpoint)
```

Control as inference and Schrödinger bridges offer non-mystical mathematical analogues for conditioning trajectories on endpoint constraints. They do not show that our universe implements such a search.

Destination: Identify what value a rich generative history space might have without converting formal resemblance into evidence of design.

## 18. Quantum History Spaces and Their Limits

Job: Place Many-Worlds, path integrals, quantum search, and postselection in the correct roles.

- Path integrals represent weighted histories; they are not goal-directed optimization.
- Quantum search can improve some searches without making rare histories free.
- Postselection demonstrates the power of conditioning on outcomes but is not an ordinary free computational resource.
- Many-Worlds supplies multiplicity but not an exploitable database merely because branches exist.

Destination: Begin with interference and records in the physics we observe. A more general architecture of alternative histories is a conjecture. Whether an engineer could exploit its structure, or whether some generative process explains it, requires separate arguments.

## 19. Where Should We Expect to Be?

Job: Return every purpose hypothesis to the anthropic foundation.

Compare the likelihood of our evidence under natural reality, persistent faithful simulation, historical reconstruction, AI Nursery, Alignment Nursery, search/inference worlds, and cheap snapshot models.

Do not ask only whether each model can reproduce our evidence. Ask how the measure and reproductive process weight histories containing that evidence.

Destination: Purpose matters only after it changes the distribution over observer histories.

## 20. How Would We Keep Score?

Job: Maintain a version-controlled evidence ledger without inventing automatic Bayesian propagation.

For every observation record the observation independently of its interpretation, the claim it updates, the causal mechanism, expectedness under competing models, direction and approximate magnitude, confidence and cruxes, source and timestamp, and revision history.

The first quantitative outputs should be toy models and sensitivity analyses, not a headline probability of simulation.

# Graph and application structure

The canonical argument graph should have three modules connected by explicit dependencies:

1. **Anthropic foundation** — multiplicity, measure, observer histories, self-location, simulation relations, and adversarial cases.
2. **Reproductive reality** — reproduction kernels, recursive depth, costs, variable laws, and observer-weighted selection.
3. **World purposes** — development, alignment testing, history search, and competing purposes.

Case studies such as Bostrom, Many-Worlds, Boltzmann brains, and Smolin attach as tests, examples, objections, or analogues. They are not parallel foundations.

The existing AI Nursery essays remain useful drafts for Part III. Their claims must be revised so that current AI practice supports the plausibility of a proposed engineering motive without being treated as evidence that we inhabit a constructed world.

The application should eventually expose the argument graph, an evidence ledger, timestamped predictions, an observer-census sensitivity tool, finite reproduction-matrix experiments, and convergence/depth sensitivity.

Automatic probability propagation remains out of scope until the measure, units, and conditional dependencies are defensible.
