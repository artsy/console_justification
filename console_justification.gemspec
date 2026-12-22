require_relative "lib/console_justification/version"

Gem::Specification.new do |spec|
  spec.name = "console_justification"
  spec.version = ConsoleJustification::VERSION
  spec.authors = ["Artsy"]
  spec.summary = "Require and log a justification before a Rails console session starts."
  spec.description = "Prompts for an email and justification when a Rails console starts, and records them as a structured log line that log-based alerts can match."
  spec.homepage = "https://github.com/artsy/console_justification"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.files = Dir["lib/**/*.rb", "README.md", "LICENSE"]
  spec.require_paths = ["lib"]

  spec.add_development_dependency "rspec", "~> 3.13"
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "logger"
end
