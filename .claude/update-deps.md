# ash_pagify: dependency update runbook

`/zen-m:update-deps` runs the `hex-library` recipe with these facts.

- **Stack:** `hex-library`
- **Default branch:** `main`. Its ruleset takes changes only through a pull request with one approval and the `Lint and test` check. Hex releases happen on `v*` tags.
- **Test command:** `mix precommit && mix dialyzer`. Dialyzer is outside `precommit`, as in CI. The tests use the ETS data layer; no database needed.
- **Dependency-only files:** none, every diff lands through a pull request.
- **Out of scope:** the runtime, `erlang` and `elixir` in `.tool-versions`, which CI also reads. `zen-m:update-runtime` upgrades it.

## Changelog review

- `ash`, `ash_phoenix`, `ash_postgres` and `spark`: deprecations and changed behaviour in `lib/` (query building, pagination, filters, `AshPhoenix` form and params helpers); this code ships to every consumer.
- `phoenix` and `phoenix_live_view`: the components and helpers in `lib/`.
- `credo`, `styler`, `dialyxir`, `sobelow`: new checks that change what the test command reports.
