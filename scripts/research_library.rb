# frozen_string_literal: true

# Build a Jekyll projection from the same compiled graph the browser receives.
module ResearchLibrary
  LABELS = {
    "translation" => "Formal translation",
    "publishedCounterexample" => "Authors’ counterexample",
    "restricted" => "Restricted model",
    "abstraction" => "Our abstraction",
    "extension" => "Our extension",
    "synthesis" => "Our synthesis",
    "counterexample" => "Our counterexample"
  }.freeze

  # Lean resolves each quoted name at compile time. Extract the exact source of
  # top-level theorems using this project's unindented declaration convention.
  def self.theorems
    index = {}
    Dir["Research/*.lean"].sort.each do |path|
      source = File.read(path)
      source.split(/(?=^\S)/).each do |block|
        name = block[/\Atheorem (\w+)\b/, 1]
        next unless name

        key = "Research.#{name}"
        raise "Ambiguous declaration #{key}" if index.key?(key)

        index[key] = { "file" => path, "code" => block.rstrip }
      end
    end
    index
  end

  def self.status(kinds)
    return "Partial formalization" if kinds.include?("translation") || kinds.include?("publishedCounterexample")
    return "Restricted formalization" if kinds.include?("restricted")
    return "Our mathematical model" unless kinds.empty?

    "Reviewed · No Lean proof"
  end

  def self.build(graph)
    papers = graph.fetch("papers").to_h { |p| [p.fetch("id"), p.dup] }
    entries = Dir["_research/*.md"].map { |path| File.basename(path, ".md") }
    missing = (papers.keys - entries) + (entries - papers.keys)
    raise "Unmatched papers or entries: #{missing.join(', ')}" unless missing.empty?

    views = graph.fetch("views")
    sources = theorems
    proofs = {}
    articles = {}
    graph.fetch("nodes").each do |node|
      ids = node.fetch("sources", []).filter_map { |s| s["paper"] }.uniq
      article = node["article"]
      if article && !articles.key?(article)
        paths = Dir["_posts/????-??-??-#{article}.md"]
        raise "Missing or ambiguous article #{article}" unless paths.one?
        fields = YAML.safe_load(File.read(paths.first).split(/^---\s*$/, 3).fetch(1))
        unless fields["argument_graph_view"] == article && !fields.key?("permalink")
          raise "#{article}: expected matching article view and default permalink"
        end
        articles[article] = []
      end
      node.fetch("proofs", []).each do |proof|
        name = proof.fetch("name")
        raise "Missing proof destination for #{name}" if ids.empty? && !article
        articles[article] << name if article
        raise "Duplicate proof reference #{name}" if proofs.key?(name)

        proofs[name] = sources.fetch(name).merge(proof, "label" => LABELS.fetch(proof.fetch("kind")),
                                                 "claim" => node.fetch("id"), "papers" => ids)
      end
    end

    papers.each do |id, paper|
      results = proofs.values.select { |proof| proof["papers"].include?(id) }
      paper["status"] = status(results.map { |proof| proof["kind"] })
      primary, extensions = results.partition { |proof| %w[translation publishedCounterexample restricted].include?(proof["kind"]) }
      paper["proofs"] = (primary + extensions).map { |proof| proof["name"] }
      paper["article_views"] = views.filter_map do |view|
        view["id"] if view["nodes"].intersect?(paper.fetch("anchors"))
      end
      paper["related"] = papers.keys.select do |other|
        other != id && (papers[other]["view"] == paper["view"] ||
          results.any? { |proof| proof["papers"].include?(other) })
      end
      path = "_research/#{id}.md"
      view = views.find { |v| v["id"] == paper["view"] }
      links = File.read(path).scan(ArticleReferences::LINK).flatten
      nodes = links.map { |target| target[ArticleReferences::TARGET, 1] }
      (nodes + results.map { |proof| proof["claim"] }).each do |node|
        raise "#{path}: invalid map link in #{paper['view']}: #{node.inspect}" unless view.fetch("nodes").include?(node)
      end
      paper["focus"] = nodes.first || results.first&.fetch("claim")
    end
    topics = papers.keys.group_by { |id| papers[id].fetch("topic") }
    { "articles" => articles, "topics" => topics, "papers" => papers, "proofs" => proofs }
  end
end
