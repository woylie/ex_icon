defmodule ExIcon.MixProject do
  use Mix.Project

  @source_url "https://github.com/woylie/ex_icon"
  @version "1.1.0"

  def project do
    [
      app: :ex_icon,
      version: @version,
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      aliases: aliases(),
      deps: deps(),
      test_coverage: [tool: ExCoveralls],
      dialyzer: [
        flags: [
          :error_handling,
          :extra_return,
          :missing_return,
          :underspecs,
          :unknown
        ],
        list_unused_filters: true,
        plt_add_apps: [:ex_unit, :mix],
        plt_file: {:no_warn, ".plts/dialyzer.plt"}
      ],
      name: "ExIcon",
      source_url: @source_url,
      homepage_url: @source_url,
      description: description(),
      package: package(),
      docs: docs()
    ]
  end

  def cli do
    [
      preferred_envs: [
        coveralls: :test,
        "coveralls.detail": :test,
        "coveralls.post": :test,
        "coveralls.html": :test,
        "coveralls.github": :test,
        precommit: :test
      ]
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:eex, :inets, :logger, :mix, :ssl]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:credo, "== 1.7.19", only: [:dev, :test], runtime: false},
      {:dialyxir, "== 1.4.9", only: [:dev, :test], runtime: false},
      {:ex_doc, "0.40.4", only: :dev, runtime: false},
      {:excoveralls, "0.18.5", only: :test},
      {:makeup_diff, "0.1.1", only: :dev, runtime: false},
      {:nimble_options, "~> 1.1"},
      {:phoenix_live_view, "== 1.2.13", only: :test}
    ]
  end

  defp description do
    "Generates Phoenix LiveView function components from SVG icon sets"
  end

  defp package do
    [
      licenses: ["MIT"],
      links: %{
        "GitHub" => @source_url,
        "Changelog" => @source_url <> "/blob/main/CHANGELOG.md",
        "Sponsor" => "https://github.com/sponsors/woylie"
      },
      files: ~w(lib priv mix.exs README* LICENSE* CHANGELOG*)
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: ["README.md", "CHANGELOG.md"],
      source_ref: @version,
      skip_undefined_reference_warnings_on: ["CHANGELOG.md"],
      groups_for_modules: [
        Providers: fn metadata ->
          ExIcon.Provider in Map.get(metadata, :behaviours, [])
        end
      ]
    ]
  end

  defp aliases do
    [
      precommit: [
        "compile --warnings-as-errors",
        "deps.unlock --unused",
        "format",
        "credo",
        "coveralls"
      ]
    ]
  end
end
