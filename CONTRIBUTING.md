# Contributing

`motadata-apm` is proprietary software maintained by Motadata Engineering.
It is **not** open for public contribution or unrestricted reuse.

---

## Bug Reports & Feature Requests

- Check the issue tracker before opening a new issue.
- Provide a clear title, steps to reproduce, expected vs. actual behaviour, and your Ruby version.
- Feature requests are welcome — describe the use case and the problem it solves.

## Pull Requests

Pull requests are accepted **only from authorized Motadata engineers**.
External users should open an issue for discussion first; do not submit unsolicited PRs.

## Development Setup

```bash
git clone https://github.com/motadata2025/motadata-apm-ruby.git
cd motadata-apm-ruby
bundle install
```

Run the test suite:

```bash
bundle exec rake spec
```

## Code Standards

- Target **Ruby 3.2+** compatibility.
- Follow standard Ruby style (`rubocop` with project defaults).
- Keep public API surface minimal; avoid introducing unnecessary dependencies.
- Update `CHANGELOG.md` for every user-visible change.
- All contributions are subject to the project's proprietary license.

## OTel Version Policy

This gem targets `opentelemetry-sdk ~> 1.4` and `opentelemetry-instrumentation-all 0.91.0`.
Dependency upgrades require an architectural review by the Motadata Engineering Team.

## Contact

Email: engg@motadata.com
