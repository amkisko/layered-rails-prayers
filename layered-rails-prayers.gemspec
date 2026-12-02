# frozen_string_literal: true

require_relative "lib/layered_rails_prayers/version"

Gem::Specification.new do |spec|
  spec.name = "layered-rails-prayers"
  spec.version = LayeredRailsPrayers::VERSION
  spec.authors = ["Vladimir Dementyev", "Andrei Makarov"]
  spec.summary = "Layered Rails architecture guidance shipped as pray input for Bundler projects"
  spec.description = "Ruby gem host package that installs amkisko/layered-rails prayers under prayers/ for the pray CLI (RFC 0122)."
  spec.homepage = "https://github.com/amkisko/layered-rails-prayers"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.files = Dir.chdir(__dir__) do
    Dir[
      "lib/**/*",
      "prayers/**/*",
      "README.md",
      "CHANGELOG.md",
      "LICENSE.txt"
    ].select { |path| File.file?(path) }
  end
  spec.require_paths = ["lib"]

  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata["rubygems_mfa_required"] = "true"
end
