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
  end
end
