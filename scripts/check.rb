# frozen_string_literal: true

require "nokogiri"
require "uri"

Dir.chdir("_site") do
  pages = Dir.glob("**/*.html").to_h do |path|
    [path, Nokogiri::HTML5(File.read(path))]
  end
  expected = %w[index.html profile/index.html research/index.html projects/index.html]
  abort "Unexpected pages: #{pages.keys}" unless pages.keys.sort == expected.sort
  %w[docs AGENTS.md AGENTS.html README.md README.html awards Gemfile Gemfile.lock vendor node_modules scripts content].each do |path|
    abort "Published: #{path}" if File.exist?(path)
  end

  links = 0
  pages.each do |path, doc|
    abort path unless doc.at_css('html[lang="en"]') && doc.css("h1").size == 1
    abort path if doc.at_css("title").text.strip.empty? || doc.at_css("main").text.strip.empty?
    ids = doc.css("[id]").map { |node| node["id"] }
    abort "Duplicate id in #{path}" unless ids.uniq == ids

    doc.css("[href], [src]").each do |node|
      url = node["href"] || node["src"]
      uri = URI.join("https://local.test/#{path}", url)
      next unless uri.host == "local.test"
      file = uri.path.delete_prefix("/")
      file += "index.html" if uri.path.end_with?("/")
      abort "#{path} -> #{url}" if url.empty? || !File.file?(file)
      if uri.fragment
        target = pages.fetch(file)
        abort "#{path} -> #{url}" unless target.css("[id]").any? { |el| el["id"] == uri.fragment }
      end
      links += 1
    end
  end
  home = pages.fetch("index.html")
  abort unless home.at_css("h1").text == "Dongju Noh"
  abort unless home.css(".intro p").map(&:text) == pages.fetch("profile/index.html").css("main p").map(&:text)
  abort unless home.css("article a").map { |a| a["href"] } == %w[/research/#va-mas /research/#llm-economist]
  %w[research projects].each do |key|
    articles = pages.fetch("#{key}/index.html").css("article")
    abort key unless articles.size == (key == "research" ? 2 : 3)
    articles.each do |entry|
      abort key unless entry.at_css("h2[id]") && entry.at_css(".status") && entry.css("p").size >= 2
    end
  end
  puts "#{pages.size} pages, #{links} internal references OK"
end
