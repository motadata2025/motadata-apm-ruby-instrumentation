# Changelog

All notable changes to `motadata-apm` will be documented in this file.

---

## [1.0.0] - 2026-04-30

### Added

- Initial release of the Motadata APM Ruby gem
- Automatic OpenTelemetry Ruby SDK initialization via `Motadata::APM.start!`
- Auto-loads all available OpenTelemetry instrumentation libraries using `use_all`
- Service name configuration via the `OTEL_SERVICE_NAME` environment variable
- Safe no-op behaviour when `OTEL_SERVICE_NAME` is absent or empty — no SDK is initialized
- OTLP exporter support out of the box (`opentelemetry-exporter-otlp ~> 0.30`)
- Guard against double initialization (idempotent `start!` calls)
- Suppresses verbose OpenTelemetry INFO logs; only `WARN` and above are emitted

### Requirements

- Ruby `>= 3.2`
- Motadata APM Agent `8.2.0+`
- `opentelemetry-sdk ~> 1.4`
- `opentelemetry-exporter-otlp ~> 0.30`
- `opentelemetry-instrumentation-all 0.91.0`
