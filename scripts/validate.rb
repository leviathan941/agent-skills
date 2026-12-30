require "yaml"

skills = Dir.glob("skills/*")
abort "No skills found" if skills.empty?

skills.each do |dir|
  name = File.basename(dir)
  header = File.read("#{dir}/SKILL.md")[/\A---\r?\n(.*?)^---\r?$/m, 1]
  abort "Missing front matter in #{dir}" unless header
  meta = YAML.safe_load(header)
  unless name.size <= 64 && name.match?(/\A[a-z0-9]+(-[a-z0-9]+)*\z/) && meta["name"] == name
    abort "Invalid or mismatched name in #{dir}"
  end
  description = meta["description"]
  unless description.is_a?(String) && description.strip.size.between?(1, 1024)
    abort "Invalid description in #{dir}"
  end
  ui = "#{dir}/agents/openai.yaml"
  YAML.safe_load(File.read(ui)) if File.file?(ui)
end

# Flag common accidental disclosures without logging the matching content.
private_data = %r{/(?:home|Users)/[\w.-]+/|\b[\w.-]+\.(?:internal|corp|local)\b|-----BEGIN [\w ]*PRIVATE KEY-----|\b(?:ghp_|github_pat_|sk-)[\w-]{20,}}i
["README.md", *Dir.glob("skills/**/*", File::FNM_DOTMATCH)].each do |path|
  abort "Unexpected symlink in #{path}" if File.symlink?(path)
  next unless File.file?(path)
  text = File.read(path)
  abort "Possible private data in #{path}" if text.match?(private_data)
  next unless path.end_with?(".md")
  text.scan(/\]\(([^)]+)\)/).flatten.each do |link|
    next if link.start_with?("https://", "#")
    target = File.expand_path(link.split("#").first, File.dirname(path))
    root = path == "README.md" ? Dir.pwd : File.expand_path(path.split("/").first(2).join("/"))
    abort "Broken or out-of-scope link in #{path}" unless target.start_with?("#{root}/") && File.file?(target)
  end
end
puts "Validated #{skills.size} skills"
