[
  inputs: [
    ".formatter.exs",
    "*.exs",
    "lib/**/*.{ex,exs}",
    "test_projects/*/mix.exs",
    "test_projects/*/test/**/*.exs",
    "test_projects/shared_tests/**/*.exs"
  ],
  locals_without_parens: [all: :*, check: 1, check: 2, property: 1, property: 2]
]
