defmodule WithoutRatio.MixProject do
  use Mix.Project

  def project do
    [
      app: :without_ratio,
      version: "0.1.0",
      elixir: "~> 1.6",
      test_paths: ["test", "../shared_tests"],
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:ratio_fork, path: "../.."},
      {:decimal, "~> 3.0"},
      {:stream_data, "~> 1.0", only: :test}
    ]
  end
end
