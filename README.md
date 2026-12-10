# Ratio Fork

[![Hex.pm](https://img.shields.io/hexpm/v/ratio_fork.svg)](https://hex.pm/packages/ratio_fork)
[![API Docs](https://img.shields.io/badge/api-docs-yellow.svg?style=flat)](https://hexdocs.pm/ratio_fork)
[![CI](https://github.com/membraneframework-labs/ratio_fork/actions/workflows/ci.yml/badge.svg)](https://github.com/membraneframework-labs/ratio_fork/actions/workflows/ci.yml)

`ratio_fork` 4.0.1 is a copy of [`ratio`](https://hex.pm/packages/ratio) 4.0.1 that works with Decimal 1.6 to 3.x.
`ratio` 4.0.1 caps Decimal below 3, so projects that depend on it can't use Decimal 3 without an override.
See [membrane_core#1198](https://github.com/membraneframework/membrane_core/issues/1198) for details.

`ratio_fork` defines the same `Ratio` modules as `ratio` with the same API.
It defines them only if `ratio` is absent from the dependency tree.
If another dependency still brings `ratio`, `ratio_fork` defines nothing and `Ratio` comes from `ratio`.
This way both packages can be in one project without module conflicts.

## Installation

The package can be installed by adding `ratio_fork` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:ratio_fork, "~> 4.0"}
  ]
end
```

## Usage

Use the `Ratio` module as described in the [`ratio` docs](https://hexdocs.pm/ratio).

If you add or remove `ratio` in a project that already compiled `ratio_fork`, recompile it with `mix deps.compile ratio_fork --force`.

## Testing

`mix test` runs the tests in two projects from `test_projects`.
`without_ratio` depends only on `ratio_fork` and the newest Decimal 3.x.
`with_ratio` depends on both `ratio_fork` and `ratio`.
Both run the tests copied from `ratio`, which live in `test_projects/shared_tests`.

## Copyright and License

Copyright 2026, [Software Mansion](https://swmansion.com/?utm_source=git&utm_medium=readme&utm_campaign=ratio_fork)

[![Software Mansion](https://logo.swmansion.com/logo?color=white&variant=desktop&width=200&tag=membrane-github)](https://swmansion.com/?utm_source=git&utm_medium=readme&utm_campaign=ratio_fork)

Licensed under the [Apache License, Version 2.0](LICENSE).

The code in `lib/ratio.ex` and `lib/ratio/` comes from [`ratio`](https://github.com/qqwy/elixir-rational), copyright (c) 2016 Qqwy, and is licensed under the [MIT License](LICENSE_RATIO).
