# frozen_string_literal: true

require "fileutils"
require "json"
require "open3"
require "uri"
require "yaml"
require_relative "research_library"

module ArticleReferences
  LINK = /\[[^\]\n]+\]\(([^)\n]+)\)\{:[^}\n]*\.mapped-claim[^}\n]*\}/
  TARGET = /\A#argument-map\?node=([a-z0-9]+(?:-[a-z0-9]+)*)\z/

  def self.errors(source, graph)
    header = source[/\A---\s*\n(.*?)\n---\s*\n/m, 1]
    fields = header ? YAML.safe_load(header) : nil
    fields = {} if fields.nil?
    return ["frontmatter must be a mapping"] unless fields.is_a?(Hash)
    targets = source.scan(LINK).flatten
    unless fields.key?("argument_graph")
      return [] if targets.empty? && !fields.key?("argument_graph_view")
      return ["mapped claims and views require argument_graph frontmatter"]
    end
    return ["expected argument_graph: #{graph.fetch('id')}"] unless fields["argument_graph"] == graph.fetch("id")

    if fields.key?("argument_graph_view")
      view = graph.fetch("views").find { |v| v.fetch("id") == fields["argument_graph_view"] }
      return ["unknown view '#{fields['argument_graph_view']}'"] unless view
    end

    ids = graph.fetch("nodes").map { |n| n.fetch("id") }
    targets.filter_map do |target|
      id = target[TARGET, 1]
      if !id
        "mapped claim '#{target}' must target #argument-map?node=<node-id>"
      elsif !ids.include?(id)
        "mapped claim refers to nonexistent node '#{id}'"
      elsif view && !view.fetch("nodes").include?(id)
        "mapped claim node '#{id}' is not included in view '#{view['id']}'"
      end
    end
  rescue Psych::Exception => e
    ["invalid frontmatter: #{e.message.lines.first.strip}"]
  end
end

module SourceReferences
  def self.errors(graph)
    graph.fetch("nodes").flat_map do |node|
      node.fetch("sources", []).filter_map do |source|
        url = source.fetch("url")
        begin
          URI.parse(url)
          nil
        rescue URI::InvalidURIError
          "#{node.fetch('id')}: invalid source URI reference #{url.inspect}"
        end
      end
    end
  end
end

if $PROGRAM_NAME == __FILE__
  check = ARGV.delete("--check")
  abort "Usage: ruby scripts/build_argument_graphs.rb [--check]" unless ARGV.empty?
  Dir.chdir(File.expand_path("..", __dir__))
  system("lake", "build", exception: true)
  json, status = Open3.capture2(".lake/build/bin/graph")
  exit 1 unless status.success?
  graph = JSON.parse(json)
  abort "Expected graph id epistemic-map" unless graph.fetch("id") == "epistemic-map"

  errors = SourceReferences.errors(graph)
  articles = Dir["_posts/*"].sort.select { |path| File.file?(path) }
  pages = Dir["*.md"].sort.select { |path| File.read(path).start_with?("---\n") }
  errors.concat((articles + pages).flat_map do |path|
    ArticleReferences.errors(File.read(path), graph).map { |error| "#{path}: #{error}" }
  end)
  abort errors.join("\n") unless errors.empty?

  directory = "assets/argument-graphs"
  path = "#{directory}/epistemic-map.json"
  extras = Dir["#{directory}/*.json"] - [path]
  abort "Unexpected graph artifacts: #{extras.join(', ')}" unless extras.empty?

  outputs = {
    path => json,
    "_data/library.json" => JSON.pretty_generate(ResearchLibrary.build(graph)) + "\n"
  }
  if check
    outputs.each do |file, content|
      abort "#{file} missing or stale. Run npm run arguments:build" unless File.file?(file) && File.read(file) == content
    end
  else
    outputs.each do |file, content|
      FileUtils.mkdir_p(File.dirname(file))
      File.write(file, content)
    end
  end
end
