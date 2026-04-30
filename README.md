# motadata-apm

A lightweight auto-instrumentation gem for Ruby applications using **Motadata APM** and **OpenTelemetry**.

Add it to your `Gemfile` and the gem automatically configures the OpenTelemetry Ruby SDK, loads all available instrumentation libraries, and starts the agent — zero boilerplate required.

---

## Requirements

| Requirement | Version |
|---|---|
| Ruby | `>= 3.2` |
| Motadata APM Agent | `8.2.3+` |

---

## Installation

Add the following to your `Gemfile`:

```ruby
gem 'motadata-apm', github: 'motadata2025/motadata-apm-ruby-instrumentation'
```

Then run:

```bash
bundle install
```

---

## Usage

Require the gem as early as possible in your application — before any framework or library is loaded:

```ruby
require 'motadata-apm'
```

That's it. The gem calls `Motadata::APM.start!` automatically on load.

Set the `OTEL_SERVICE_NAME` environment variable to identify your service:

```bash
export OTEL_SERVICE_NAME=my-ruby-service
ruby app.rb
```

### Rails

Place the `require` in `config/application.rb` **before** `Bundler.require`:

```ruby
require 'motadata-apm'
require_relative 'boot'
# ...
```

Or rely on Bundler by adding the gem to your `Gemfile` with `require: 'motadata-apm'`:

```ruby
gem 'motadata-apm', github: 'motadata2025/motadata-apm-ruby-instrumentation', require: 'motadata-apm'
```

---

## How It Works

| Step | What happens |
|---|---|
| 1 | Reads `OTEL_SERVICE_NAME` from the environment |
| 2 | If absent or empty, exits silently — no SDK is initialized |
| 3 | Configures `OpenTelemetry::SDK` with the service name |
| 4 | Calls `use_all` to auto-load every available instrumentation library |
| 5 | Connects the OTLP exporter to the Motadata APM Agent |

The `start!` method is **idempotent** — calling it more than once has no effect.

---

## Environment Variables

| Variable | Required | Description |
|---|---|---|
| `OTEL_SERVICE_NAME` | Yes | Service name reported to Motadata APM |
| `OTEL_EXPORTER_OTLP_ENDPOINT` | No | OTLP endpoint (defaults to `http://localhost:4318`) |
| `OTEL_RESOURCE_ATTRIBUTES` | No | Additional resource attributes as `key=value` pairs |

---

## Behaviour When `OTEL_SERVICE_NAME` Is Missing

The gem will **not** raise an error or crash your application. It exits `start!` early and emits no telemetry. This makes it safe to include in all environments without conditional guards in your code.

---

## Support

- Email: engg@motadata.com
- GitHub Issues: [motadata-apm-ruby-instrumentation](https://github.com/motadata2025/motadata-apm-ruby-instrumentation/issues)
