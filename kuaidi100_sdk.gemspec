# frozen_string_literal: true

require_relative "lib/kuaidi100_sdk/version"

Gem::Specification.new do |spec|
  spec.name = "kuaidi100_sdk"
  spec.version = Kuaidi100Sdk::VERSION
  spec.authors = ["Jiujuyun OMS maintainers"]
  spec.email = ["maintainers@example.com"]

  spec.summary = "Ruby SDK for Kuaidi100 APIs."
  spec.description = "A Ruby SDK compatible with the Kuaidi100 Java demo signing and request flow."
  spec.homepage = "https://api.kuaidi100.com"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.6"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.chdir(__dir__) do
    Dir["lib/**/*.rb", "README.md", "LICENSE"]
  end
  spec.require_paths = ["lib"]

  spec.add_development_dependency "minitest", "~> 5.0"
  spec.add_development_dependency "rake", "~> 13.0"
end
