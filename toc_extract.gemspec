# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "toc_extract"
  spec.version = "0.1.0"
  spec.authors = [ "Arash Afshar" ]
  spec.email = [ "arash.afshar.edu@gmail.com" ]

  spec.summary = "Extract table of contents from PDF files"
  spec.description = "A Ruby gem for extracting and parsing table of contents from PDF documents with bounding box information"
  spec.homepage = "https://github.com/Arash-Afshar/toc_extract"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["source_code_uri"] = spec.homepage

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE.txt]
  spec.require_paths = [ "lib" ]
  spec.executables << "toc_extract"

  spec.add_dependency "pdf-reader", "~> 2.15"
  spec.add_dependency "pdf-reader-find_text", "~> 1.0"

  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rubocop", "~> 1.21"
  spec.add_development_dependency "rubocop-rake", "~> 0.6"
  spec.add_development_dependency "rubocop-rspec", "~> 2.0"
end
