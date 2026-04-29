# frozen_string_literal: true

require 'opentelemetry/sdk'
require 'opentelemetry/instrumentation/all'
require 'opentelemetry-exporter-otlp'
require 'logger'

module Motadata

  module APM
    VERSION = '1.0.0'
    @_initialized = false

    # The a SDK initialization occurs if the `OTEL_SERVICE_NAME` environment variable is present and non-empty,
    # else skip OpenTelemetry Ruby SDK initialization.
    def self.start!
      return if @_initialized
      @_initialized = true

      # Silence OpenTelemetry's verbose INFO logs
      OpenTelemetry.logger.level = Logger::WARN

      service_name = ENV.fetch('OTEL_SERVICE_NAME', nil)

      if service_name.nil? || service_name.strip.empty?
        return
      end

      begin
        OpenTelemetry::SDK.configure do |c|
          c.service_name = service_name
          c.use_all
        end

        puts "[motadata-apm] Agent started — service=#{service_name}"
      rescue StandardError => e
        warn "[motadata-apm] ERROR: Failed to initialize Agent: #{e.message}"
      end
    end
  end
end

# Auto-start the agent when this file is loaded
Motadata::APM.start!