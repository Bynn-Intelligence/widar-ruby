# frozen_string_literal: true

require_relative "lib/widar/version"

Gem::Specification.new do |s|
  s.name = "widar"
  s.version = Widar::VERSION
  s.summary = "The widar API from Ruby"
  s.description = "The widar API from Ruby: mark files with an invisible watermark and a signed C2PA credential, verify them, and do everything else the console does."
  s.authors = ["Bynn Intelligence, Inc."]
  s.homepage = "https://widar.com"
  s.metadata = {
    "homepage_uri" => "https://widar.com",
    "documentation_uri" => "https://widar.com/docs/sdks",
    "source_code_uri" => "https://github.com/Bynn-Intelligence/widar-ruby",
    "changelog_uri" => "https://github.com/Bynn-Intelligence/widar-ruby/blob/main/CHANGELOG.md",
    "bug_tracker_uri" => "https://github.com/Bynn-Intelligence/widar-ruby/issues"
  }
  s.license = "Apache-2.0"
  s.required_ruby_version = ">= 3.1"
  s.files = Dir["lib/**/*.rb"] + ["README.md", "CHANGELOG.md", "LICENSE"]
  s.require_paths = ["lib"]
end
