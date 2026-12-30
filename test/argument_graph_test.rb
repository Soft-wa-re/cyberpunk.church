# frozen_string_literal: true

require "minitest/autorun"
require_relative "../scripts/build_argument_graphs"

class ArticleReferencesTest < Minitest::Test
  GRAPH = {
    "id" => "site-map",
    "views" => [{ "id" => "post-view", "nodes" => ["question"] }],
    "nodes" => [{ "id" => "question" }, { "id" => "evidence" }]
  }.freeze

  def errors(fields, *targets)
    links = targets.map { |target| "[Claim](#{target}){:.mapped-claim}" }
    ArticleReferences.errors("---\n#{fields}\n---\n#{links.join("\n")}", GRAPH)
  end

  def test_references
    graph = "argument_graph: site-map"
    view = "#{graph}\nargument_graph_view: post-view"
    evidence = "#argument-map?node=evidence"
    assert_empty errors(graph, evidence)
    assert_empty errors(view, "#argument-map?node=question")
    outside, missing = errors(view, evidence, "#argument-map?node=missing")
    assert_match(/not included in view/, outside)
    assert_match(/nonexistent node/, missing)
    assert_match(/must target/, errors(view, "#other").first)
    assert_match(/require argument_graph/, errors("title: Post", evidence).first)
    assert_match(/unknown view/, errors("#{graph}\nargument_graph_view: other").first)
    assert_match(/expected argument_graph/, errors("argument_graph: wrong").first)
    assert_match(/expected argument_graph/, errors("argument_graph: [site-map]").first)
    assert_match(/unknown view/, errors(graph + "\nargument_graph_view: [post-view]").first)
    assert_equal ["frontmatter must be a mapping"], errors("[site-map]")
  end
end

class SourceReferencesTest < Minitest::Test
  def test_accepts_uri_references_and_reports_invalid_ones
    graph = { "nodes" => [
      { "id" => "valid", "sources" => [
        { "url" => "https://example.com/article" }, { "url" => "/research/#proofs" }, { "url" => "" }
      ] },
      { "id" => "broken", "sources" => [{ "url" => "https://example.com/two words" }] }
    ] }
    assert_equal ['broken: invalid source URI reference "https://example.com/two words"'],
                 SourceReferences.errors(graph)
  end
end

class ResearchLibraryTest < Minitest::Test
  # arguments:check already compares this library with Lean's fresh export.
  PROOF_SOURCES = JSON.parse(File.read("_data/library.json")).fetch("proofs").transform_values do |proof|
    proof.slice("file", "code")
  end

  def setup
    @graph = JSON.parse(File.read("assets/argument-graphs/epistemic-map.json"))
  end

  def test_authorship_and_proof_extraction
    library = ResearchLibrary.build(@graph, sources: PROOF_SOURCES)
    proof = library["proofs"].fetch("Research.patchCounterexample")
    assert_equal "publishedCounterexample", proof["kind"]
    assert_equal "synthesis", library["proofs"].fetch("Research.averagedCounterexample")["kind"]
    assert_match(/^theorem patchCounterexample /, proof["code"])
    assert_includes proof["code"], "originalCancellation"
    refute_includes proof["code"], "theorem patchLowerBound"
    assert_empty library["papers"].fetch("wolpert-2025")["proofs"]
    original = library["papers"].fetch("bostrom-2003")
    assert_includes original["article_views"], "simulation-argument"
    assert_includes original["related"], "bostrom-kulczycki-2011"
  end

  def test_architecture_proofs_preserve_attribution
    library = ResearchLibrary.build(@graph, sources: PROOF_SOURCES)
    assert_empty library["papers"].fetch("touil-2024")["proofs"]
    assert_includes library["papers"].fetch("vidal-2003")["proofs"], "Research.signObstruction"
    assert_equal "counterexample", library["proofs"].fetch("Research.signObstruction")["kind"]
    assert_includes library["articles"].fetch("the-price-of-another-world"), "Research.archivedExpansion"
    assert_empty library["proofs"].fetch("Research.generationBudget")["papers"]
  end

  def test_demand_models_belong_to_the_essays
    library = ResearchLibrary.build(@graph, sources: PROOF_SOURCES)
    { "the-island-universe" => "Research.Demand.sameRecords",
      "in-defense-of-simulating-with-quantum-mechanics" => "Research.Demand.recoveryThreshold" }.each do |slug, name|
      assert_includes library.fetch("articles").fetch(slug), name
      assert_empty library.fetch("proofs").fetch(name).fetch("papers")
    end
    paper = library.fetch("papers").fetch("ma-et-al-2013")
    assert_equal "eraser-records", paper.fetch("focus")
    assert_includes paper.fetch("article_views"), "the-architecture-of-many-worlds"
  end

  def test_checkpoint_proofs_are_shared_by_the_paper_and_article
    library = ResearchLibrary.build(@graph, sources: PROOF_SOURCES)
    paper = library["papers"].fetch("schwitzgebel-2013").fetch("proofs")
    article = library["articles"].fetch("the-price-of-another-world")

    assert_includes paper, "Research.checkpointCriterion"
    assert_includes article, "Research.checkpointCriterion"
    assert_includes paper, "Research.checkpointBudget"
    assert_includes article, "Research.checkpointBudget"
  end

  def test_missing_theorem_is_rejected
    @graph["nodes"].find { |n| n["proofs"] }["proofs"].first["name"] = "Research.missing"
    assert_raises(KeyError) { ResearchLibrary.build(@graph, sources: PROOF_SOURCES) }
  end

  def test_paper_view_must_contain_its_claims
    @graph["papers"].first["view"] = "history-and-work"
    assert_match(/invalid map link/, assert_raises(RuntimeError) { ResearchLibrary.build(@graph, sources: PROOF_SOURCES) }.message)
  end
end
