defmodule RatioFork.MixProject do
  use Mix.Project

  @version "4.0.1"
  @github_url "https://github.com/membraneframework-labs/ratio_fork"

  def project do
    [
      app: :ratio_fork,
      version: @version,
      elixir: "~> 1.13",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      dialyzer: dialyzer(),
      aliases: [
        test: &test_projects/1,
        docs: [&use_docs_build_path/1, "compile --no-optional-deps", "docs"]
      ],

      # hex
      description: "Fork of the ratio package that works with Decimal 3",
      package: package(),

      # docs
      name: "Ratio Fork",
      source_url: @github_url,
      docs: docs()
    ]
  end

  def application do
    [
      extra_applications: []
    ]
  end

  defp deps do
    [
      {:numbers, "~> 5.2"},
      {:decimal, "~> 1.6 or ~> 2.0 or ~> 3.0", optional: true},
      {:ratio, "~> 3.0 or ~> 4.0", optional: true},
      {:ex_doc, ">= 0.40.0", only: :dev, runtime: false},
      {:dialyxir, ">= 0.0.0", only: :dev, runtime: false},
      {:credo, ">= 0.0.0", only: :dev, runtime: false}
    ]
  end

  defp dialyzer() do
    opts = [
      flags: [:error_handling]
    ]

    if System.get_env("CI") == "true" do
      # Store PLTs in cacheable directory for CI
      File.mkdir_p!(Path.join([__DIR__, "priv", "plts"]))
      [plt_local_path: "priv/plts", plt_core_path: "priv/plts"] ++ opts
    else
      opts
    end
  end

  defp use_docs_build_path(_args) do
    System.put_env("MIX_BUILD_PATH", "_build/docs")
  end

  defp test_projects(args) do
    [without_ratio: ["deps.update", "--all"], with_ratio: ["deps.get"]]
    |> Enum.each(fn {project, deps_task} ->
      Mix.shell().info("==> test_projects/#{project}")

      {_output, status} =
        System.cmd("mix", ["do", "deps.clean", "--all", "+" | deps_task] ++ ["+", "test" | args],
          cd: Path.join("test_projects", Atom.to_string(project)),
          env: [{"MIX_ENV", "test"}],
          into: IO.stream()
        )

      if status != 0, do: Mix.raise("Tests failed in test_projects/#{project}")
    end)
  end

  defp package do
    [
      maintainers: ["Membrane Team"],
      licenses: ["Apache-2.0", "MIT"],
      files: ["lib", "mix.exs", "README*", "LICENSE*"],
      links: %{
        "GitHub" => @github_url,
        "ratio" => "https://hex.pm/packages/ratio"
      }
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: ["README.md", "LICENSE", "LICENSE_RATIO"],
      source_ref: "v#{@version}"
    ]
  end
end
