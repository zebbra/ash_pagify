defmodule AshPagify.MixProject do
  use Mix.Project

  @description """
  Adds full-text search, scoping, filtering, ordering, and pagination APIs for the Ash Framework.
  """

  @version "1.6.0"

  def project do
    [
      app: :ash_pagify,
      version: @version,
      elixir: "~> 1.17",
      deps: deps(),
      description: @description,
      elixirc_paths: elixirc_paths(Mix.env()),
      aliases: aliases(),
      package: package(),
      dialyzer: [
        plt_local_path: "priv/plts",
        plt_core_path: "priv/plts",
        plt_add_apps: [:ex_unit, :mix]
      ],

      # Docs
      source_url: "https://github.com/zebbra/ash_pagify",
      homepage_url: "https://hexdocs.pm/ash_pagify",
      docs: docs()
    ]
  end

  # Configuration for the OTP application.
  #
  # Type `mix help compile.app` for more information.
  def application, do: []

  # Configuation for the OTP compiler.
  #
  # Type `mix help compile.elixir` for more information.
  defp elixirc_paths(:test), do: elixirc_paths(:dev) ++ ["test/support"]
  defp elixirc_paths(_), do: ["lib"]

  # Hex package manager configuration.
  #
  # Type `mix help hex.config` for more information.
  def package do
    [
      name: "ash_pagify",
      licenses: ["MIT"],
      files: ~w(lib .formatter.exs mix.exs README.md LICENSE CHANGELOG.md),
      links: %{
        "GitHub" => "https://github.com/zebbra/ash_pagify"
      }
    ]
  end

  defp docs do
    [
      main: "readme",
      source_ref: "v#{@version}",
      extras: [
        {"README.md", title: "Home"},
        "CHANGELOG.md"
      ],
      skip_undefined_reference_warnings_on: [
        "CHANGELOG.md"
      ],
      nest_modules_by_prefix: [
        AshPagify.Components,
        AshPagify.Error
      ],
      groups_for_modules: [
        Core: [
          AshPagify,
          AshPagify.Guards,
          AshPagify.Meta,
          AshPagify.Misc,
          AshPagify.Tsearch,
          AshPagify.Validation
        ],
        Components: [
          AshPagify.Components,
          ~r/AshPagify.Components\./
        ],
        Filters: [
          AshPagify.FilterForm
        ],
        Errors: [
          AshPagify.Error,
          ~r/AshPagify.Error\./
        ]
      ]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      # Ash Framework
      {:ash, "~> 3.3"},
      {:ash_phoenix, "~> 2.1"},
      {:ash_postgres, "~> 2.1"},

      # SAT Solvers
      {:picosat_elixir, "~> 0.2", optional: true},

      # Phoenix Framework
      {:phoenix, "~> 1.7"},

      # Testing and Linting
      {:doctor, "~> 0.23.0", only: [:dev, :test]},
      {:credo, "~> 1.7.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4.3", only: [:dev, :test], runtime: false},
      {:mix_audit, "~> 2.1.4", only: [:dev, :test], runtime: false},
      {:assertions, "~> 0.22.0", only: :test},
      {:styler, "~> 1.1", only: [:dev, :test], runtime: false},
      {:junit_formatter, "~> 3.3", only: :test},
      {:ex_machina, "~> 2.8.0", only: :test},
      {:floki, ">= 0.36.0", only: :test},
      {:sobelow, "~> 0.13", only: [:dev, :test], runtime: false},

      # Misc
      {:sourceror, "~> 1.7", only: [:dev, :test]},

      # Documentation
      {:ex_doc, "~> 0.37", runtime: false}
    ]
  end

  # Aliases are shortcuts or tasks specific to the current project.
  # For example, to install project dependencies and perform other setup tasks, run:
  #
  #     $ mix setup
  #
  # See the documentation for `Mix` for more info on aliases.
  defp aliases do
    [
      # Setup Project
      setup: ["deps.get"],
      lint: [
        "compile --all-warnings --warnings-as-errors",
        "deps.unlock --check-unused",
        "deps.audit",
        "format --check-formatted",
        "credo --strict",
        "sobelow --skip --exit",
        "doctor",
        # HexDocs publishes these docs, so lint builds them.
        "docs"
        # Too slow for lint and precommit; CI runs dialyzer as a step of its own.
        # "dialyzer"
      ],
      precommit: [
        "lint",
        "test"
      ]
    ]
  end

  def cli do
    [
      preferred_envs: [
        lint: :test,
        precommit: :test
      ]
    ]
  end
end
