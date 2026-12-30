# cyberpunk.church

An evolving book using Jekyll and the Hacker theme. [Research/Map.lean](Research/Map.lean) assembles the canonical argument graph, including [literature nodes and views](Research/Literature.lean). Lean exports schema v1 JSON for the existing Cytoscape inspector and deterministic layout. Ruby checks article references and writes or compares the export.

How little reality could sustain one point of view? How much could intelligence bring into existence? [Simulation Is a Relationship](_posts/2026-08-19-simulation-is-a-relationship.md) opens with the relation between mathematical structure and lived experience. [Where Should We Expect to Be?](_posts/2026-12-28-where-should-we-expect-to-be.md) asks what the reproduction of realities could mean for our own position. See the [outline](outline.md), [essay questions](missions.md), [research checkpoint](otherQuestions.md) and [technical notes](Research/README.md).

[The wall and the two laboratories](_posts/2026-12-23-the-architecture-of-many-worlds.md) introduce the quantum architecture question. [The technical comparison](Research/EverettianSimulation.md#what-a-later-comparison-costs) connects the circuit proofs to the price of preserving a later choice. [Research precedents](Research/BranchingUniverse.md#what-is-already-implemented) distinguish established algorithms from the proposed application to inhabited worlds.

## Set up and build

Use Node.js, Ruby with Bundler, librsvg for the social card, and Elan for Lean. On macOS, from the repository root, run

```sh
brew install elan-init librsvg
elan toolchain install "$(cat lean-toolchain)"
bundle install
npm ci
lake build
npm test
npm run build
```

Elan selects the pinned toolchain in this directory. The npm scripts run Ruby under Bundler so the JSON exporter uses the version in `Gemfile.lock`. Lake compiles the exporter and checks the proofs using Lean's standard library. After editing research, run `npm run arguments:build` before `npm test`. Tests check graph integrity, article references, committed JSON freshness, JavaScript syntax, social cards and all layouts. Run `npm run layouts:check` for layouts alone.

`npm run build` regenerates the graph, browser bundle and social card before building `_site/`. Commit the generated assets with source changes. GitHub Pages can serve the checked-in assets through Jekyll without running Lean. For local preview run `JEKYLL_NO_BUNDLER_REQUIRE=true bundle exec jekyll serve` after building.

[CI](.github/workflows/verify.yml) runs the pinned Lean build, theorem audit, freshness and layout checks, and a production Jekyll build. It compares the generated JSON, JavaScript, and SVG byte-for-byte. Font rasterization varies by platform, so CI regenerates and checks the social PNG dimensions while the local check compares the PNG byte-for-byte. The atlas shows checked formal results separately from premise assessments, editorial confidence, and empirical support.

## Extend the map

Add a record to the appropriate topic list in `Research/Map.lean`. Reuse its ID across views. For a new topic, append its list to `graph.nodes`. See [Research/Model.lean](Research/Model.lean) for the complete vocabulary.

```lean
  { id := "sample-claim", type := .claim,
    title := "The instrument drifted",
    body := "The zero reading changed during the run.",
    epistemics := { status := .tentative, confidence := .low,
                    belief? := some .unknown,
                    cruxes? := some ["Was the reference stable?"],
                    updates? := some { down? := some ["A repeat test finds a faulty reference."] } } }
```

Use the same shape for an observation (`.evidence`), challenge (`.objection`), explicit premise (`.assumption`), open proposal (`.hypothesis` with `.open`), question or conclusion. Cite evidence with `sources? := some [{ title := "Calibration log", url := "/log/" }]`. Omit an unrecorded belief. Use `.qualitative "Weak evidence"` for a judgment or `.probability { numerator := 25, places := 2 }` for 0.25. Lean checks the decimal lies in [0, 1].

Add relationships to `edges` after defining both endpoints. Use unique lowercase kebab-case IDs.

```lean
  { id := "log-supports-drift", «from» := "calibration-log",
    to := "sample-claim", type := .supports }
```

Use `.attacks` for a challenge and `.assumes` from a claim to its premise. Support expresses evidential weight. Even `.entails` records an author's assertion of logical consequence. No graph label establishes truth.

## Formal results

Keep mathematics in separate Lean modules. In [Research/Multiplicity.lean](Research/Multiplicity.lean), `def share` defines a rational ratio. The statement after the theorem's colon is a proposition. The `by` block proves it under the explicit positive-factor hypothesis. For measure shares, use a positive total and a part between zero and the total.

To add a result, write a `def` for each new concept, state the precise proposition with explicit hypotheses, supply its proof and import the module from the graph section that cites it. Run `lake build`. Put reusable statements in their mathematical module and attach each proof to one graph node. Include that node in other views and link to it from related articles to share the result. For an open conjecture use a named `def ... : Prop` without claiming a proof. Link the node ID and scope in the theorem docstring and mention the theorem beside the node. For example, `Research.uniformReplication` covers only the uniform scaling clause of `neutral-multiplicity`. The broader independence claim remains informal.

## Add an Existing Research entry

1. Define a `Paper` in the appropriate graph section and add it to its `papers` list. See [Literature](Research/Literature.lean) and [The Branching Universe](Research/BranchingUniverse.lean). Give it a stable kebab-case ID, a graph view and a few relevant claim IDs in `anchors`. Articles whose views include these claims link to the entry and vice versa.
2. Cite it with `paper.cite` on relevant nodes. For each checked result, add one `ProofRef` to a node in the paper’s view. Use a Lean double-backtick name as in the examples, an attribution and a short description. Every paper cited on that node will display the proof. Put shared work on a joint node and keep paper-specific translations on their own nodes. Leave unproved ideas without proof references.
3. Add `_research/<id>.md` with empty front matter (two lines of `---`). Write a brief contribution, its relevance, assumptions and an open question. Link a claim in the selected view using the syntax below. The first mapped link selects the initial node.
4. Run `npm run arguments:build`, `npm test` and `npm run build`. Review `/research/<id>/`. Commit both generated JSON files and any regenerated browser bundle. Never edit `_data/library.json` or the browser graph by hand.

Lean resolves the declaration names and supplies compiler-recorded source ranges for theorem excerpts. The export audits all declarations in the research import graph, including unmapped theorems, and rejects modules outside that graph and dependencies beyond `propext`, `Classical.choice`, and `Quot.sound`. The collection uses local proof text, so readers can inspect the checked version without a remote source checkout. Related entries share a graph view or a proof. These reading links do not imply historical influence.

## Publish an essay

Set `section` to the chapter name. Give main readings a unique numeric `order` and keep each chapter contiguous. The homepage and previous and next links use that sequence. Omit `order` for a supporting study and use an existing chapter’s exact `section` name so it appears alongside the main readings. Tags do not affect navigation. Keep the dated filename stable when editing a display title to preserve the URL.

For the argument map, add a view with `id`, `title`, `description` and a nonempty `nodes` list. Every edge with both endpoints in that list appears automatically. Include these fields using your view ID.

```yaml
argument_graph: epistemic-map
argument_graph_view: differential-multiplicity
```

Link a claim in that view with Kramdown.

```markdown
[Uniform multiplication preserves the share.](#argument-map?node=neutral-multiplicity){:.mapped-claim}
```

Omit the view for the full map, or both fields for a post without a graph. The standalone map lives at `/argument-map/`. Edit `_config.yml` for the social-card text.

For a proof in an original article, set the claim’s `article?` to the post slug in Lean. Include that claim in the view of the same name, use that view as `argument_graph_view` and keep the default post permalink. The library builder resolves the post and the shared proof include renders its declarations. Reserve paper sources for claims you can attribute to the literature.

See the [research notes](Research/README.md) for the literature, proof dependencies, scope limits and publication queue.
