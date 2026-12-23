# CLAUDE.md

Elixir library that adds full-text search, scoping, filtering, ordering and pagination to Ash, with headless Phoenix components for tables, pagination links and filter forms.

## Commands

```bash
mix setup                     # dependencies
mix test test/path_test.exs   # one file; the tests use the ETS data layer, no database
bin/tests                     # everything CI checks
```

## Rules

- `lib/` is public API for every consumer: keep it compatible, or mark the pull request as breaking.
- `mix doctor` and `mix docs` run in `mix lint`: public modules and functions have docs.
- Branch off `main`. The pull request title becomes the release-please commit, see *Releasing* in the README.
