# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name    = 'motadata-apm'
  spec.version = '1.0.0'
  spec.authors = ['Motadata Engineering Team']
  spec.email   = ['engg@motadata.com']

  spec.summary     = 'Minimal auto-instrumentation for Ruby applications.'
  spec.description = <<~DESC
    motadata-apm is a lightweight Motadata instrumentation package for Ruby services.
    Add it to your Gemfile and it automatically configures the Ruby SDK,
    loads all available instrumentation libraries, and initializes the agent
    using SERVICE_NAME from the environment.
  DESC

  spec.homepage = 'https://www.motadata.com'
  spec.license  = 'Proprietary'
  spec.metadata = { 'organization' => 'Motadata' }

  spec.required_ruby_version = '>= 3.2'

  spec.files = Dir['lib/**/*.rb', 'motadata-apm.gemspec']

  spec.require_paths = ['lib']

  spec.add_dependency 'opentelemetry-sdk',           '~> 1.4'
  spec.add_dependency 'opentelemetry-exporter-otlp', '~> 0.30'
  spec.add_dependency 'opentelemetry-instrumentation-all', '0.91.0'
end