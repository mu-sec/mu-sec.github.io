# Run after jekyll build: bundle exec ruby _tests/seo.rb [site-directory]
require "json"
require "nokogiri"
require "yaml"

root = ARGV.fetch(0, "_site")
config = YAML.load_file("_config.yml")
base = config.fetch("url")
paths = ["/"] + YAML.load_file("_data/navigation.yml").fetch("main").map { |link| link.fetch("url") }
read = ->(path) { Nokogiri::HTML(File.read(File.join(root, path))) }
failures = []
check = ->(ok, message) { failures << message unless ok }

sitemap = Nokogiri::XML(File.read(File.join(root, "sitemap.xml"))) { |c| c.strict }
urls = sitemap.remove_namespaces!.xpath("//loc").map(&:text)
check.call(urls.sort == paths.map { |p| base + p }.sort, "XML sitemap must list the public pages once each")
index = read.call("sitemap/index.html")
links = index.css(".page__content a").map { |a| a["href"] }
check.call(links.sort == urls.sort, "HTML and XML sitemaps disagree")
[index, read.call("404.html")].each do |doc|
  check.call(doc.at_css('meta[name="robots"]')&.[]("content").to_s.include?("noindex"), "Missing noindex on #{doc.title}")
end

descriptions = paths.map do |path|
  doc = read.call(File.join(path, "index.html"))
  head = doc.at_css("head")
  meta = ->(key) { head.at_css("meta[property='#{key}'], meta[name='#{key}']")&.[]("content") }
  description = meta.call("description")
  check.call(head.css('link[rel="canonical"]').map { |l| l["href"] } == [base + path], "#{path}: wrong canonical")
  check.call(!meta.call("robots").to_s.include?("noindex"), "#{path}: noindex on public page")
  check.call(!description.to_s.empty? && head.css('meta[name="description"]').one?, "#{path}: missing or duplicate description")
  check.call(doc.title.include?("Yilin Li") && meta.call("og:title") == doc.title, "#{path}: inconsistent title")
  check.call(meta.call("og:description") == description && meta.call("og:url") == base + path, "#{path}: inconsistent preview")
  check.call(meta.call("og:image").to_s.start_with?("https://"), "#{path}: missing preview image")
  tags = doc.css('script[src*="googletagmanager.com/gtag/js"]')
  check.call(tags.one? && tags.first.parent == head, "#{path}: expected one analytics tag in head")
  schemas = doc.css('script[type="application/ld+json"]').flat_map do |script|
    object = JSON.parse(script.content)
    object.fetch("@graph", [object])
  end
  if path == "/"
    site = schemas.find { |s| s["@type"] == "WebSite" }
    profile = schemas.find { |s| s["@type"] == "ProfilePage" }
    person = profile&.fetch("mainEntity", {}) || {}
    check.call(site && site["url"] == base + "/", "Missing site identity")
    check.call(person["@type"] == "Person" && person["email"] == "mailto:" + config.dig("author", "email"), "Inconsistent profile contact")
    %w[orcid googlescholar].each do |field|
      url = config.dig("author", field)
      visible = doc.css('.sidebar a[rel="me"]').any? { |a| a["href"] == url }
      check.call(url && visible && person.fetch("sameAs", []).include?(url), "#{field} missing or inconsistent")
    end
  elsif path == "/publications/"
    papers = schemas.select { |s| s["@type"] == "ScholarlyArticle" }
    check.call(papers.map { |p| p["headline"] } == doc.css(".publication-title").map(&:text), "Paper metadata differs from visible list")
    papers.each do |paper|
      entry = doc.at_css("##{paper.fetch("@id").split("#").last}")
      authors = paper.fetch("author")
      check.call(authors.all? { |a| entry.at_css(".publication-authors").text.include?(a["name"]) }, "Author missing from visible paper")
      check.call(authors.one? { |a| a["@id"] == base + "/#person" }, "Paper not linked to profile")
      badges = entry.css(".publication-badges img")
      check.call(badges.map { |img| img["alt"] } == paper.fetch("award", []), "Artifact badges differ from publication metadata")
      badges.each do |img|
        check.call(File.file?(File.join(root, img["src"].to_s)), "Missing badge image for #{img['alt']}")
      end
    end
  end
  description
end
check.call(descriptions.uniq.size == paths.size, "Duplicate search descriptions")
abort failures.join("\n") unless failures.empty?
puts "SEO checks passed for #{paths.size} public pages, both sitemaps and the 404 page."
