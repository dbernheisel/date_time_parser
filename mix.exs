defmodule DateTimeParser.MixProject do
  use Mix.Project
  @version "1.5.0"

  def project do
    [
      app: :date_time_parser,
      name: "DateTimeParser",
      version: @version,
      homepage_url: "https://hexdocs.pm/date_time_parser",
      source_url: "https://github.com/dbernheisel/date_time_parser",
      elixir: ">= 1.15.0",
      elixirc_paths: elixirc_paths(Mix.env()),
      aliases: aliases(),
      package: package(),
      docs: docs(),
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: "Parse a string into DateTime, NaiveDateTime, Time, or Date struct."
    ]
  end

  def cli do
    [preferred_envs: [tests: :test, benchmark: :bench, profile: :bench]]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp package do
    [
      files: [
        "lib",
        "mix.exs",
        "CODE_OF_CONDUCT*",
        "CHANGELOG*",
        "README*",
        "LICENSE*",
        "EXAMPLES*",
        "priv/tzdata*/*",
        "priv/locales/*.exs"
      ],
      maintainers: ["David Bernheisel"],
      licenses: ["MIT"],
      links: %{
        "GitHub" => "https://github.com/dbernheisel/date_time_parser",
        "Readme" => "https://github.com/dbernheisel/date_time_parser/blob/#{@version}/README.md",
        "Changelog" =>
          "https://github.com/dbernheisel/date_time_parser/blob/#{@version}/CHANGELOG.md"
      }
    ]
  end

  defp deps() do
    [
      {:exprof, "~> 0.2.0", only: :bench},
      {:kday, "~> 1.0", runtime: false},
      {:benchee, "~> 1.0", only: [:bench], runtime: false},
      {:tz, "~> 0.24", only: [:dev, :test, :bench], runtime: false},
      {:credo, "~> 1.1", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.20", only: :dev, warn_if_outdated: true, runtime: false},
      {:nimble_parsec, "~> 1.4", only: [:dev, :test], runtime: false},
      {:localize, "~> 1.11", only: :dev, runtime: false}
    ]
  end

  defp docs() do
    [
      main: "DateTimeParser",
      source_ref: @version,
      extras: [
        "pages/Future-UTC-DateTime.md",
        "CHANGELOG.md",
        "EXAMPLES.livemd",
        "LICENSE.md"
      ]
    ]
  end

  defp tests() do
    []
    |> add_if("compile --force --warnings-as-errors", !System.get_env("CI"))
    |> add_if("compile.nimble", !System.get_env("CI"))
    |> add_if("format --check-formatted", true)
    |> add_if("credo --strict", true)
    |> add_if("test", true)
  end

  defp aliases() do
    [
      "compile.nimble": [
        "cmd rm -f lib/combinators.ex",
        "nimble_parsec.compile lib/combinators.ex.exs",
        &clean_generated_parsec/1,
        "compile"
      ],
      "gen.locales": ["run scripts/generate_locales.exs"],
      tests: tests(),
      profile: ["run bench/profile.exs"],
      benchmark: [
        "run bench/self.exs",
        "cmd ruby bench/ruby.rb",
        "cmd ruby bench/rails.rb"
      ]
    ]
  end

  # NimbleParsec marks the code it generates as `generated: true`, but that annotation is lost when
  # the code is written out as source with `nimble_parsec.compile`, so the compiler warns about it:
  #
  # * Where the failure branch of a `parsec/1` call discards the error, the bound `error` variable
  #   warns as unused.
  # * Every post_traverse call handles a deprecated `{acc, context}` return, which the type checker
  #   reports as unreachable after the `{:error, reason}` clause. Our callbacks never return it.
  defp clean_generated_parsec(_args) do
    path = "lib/combinators.ex"

    source =
      path
      |> File.read!()
      |> String.replace(~r/= error ->(?!\s*error\n)/, "= _error ->")
      |> String.replace(
        ~r/\n\s*\{acc, context\} ->\n\s*IO\.warn\(\n.*?\n.*?\n\s*\)\n\n\s*\{rest, acc, context\}\n/,
        "\n"
      )

    File.write!(path, source)
    Mix.Task.run("format", [path])
  end

  defp add_if(commands, command, true), do: commands ++ [command]
  defp add_if(commands, _command, ""), do: commands

  defp add_if(commands, command, version) when is_binary(version) do
    add_if(commands, command, Version.match?(System.version(), version))
  end

  defp add_if(commands, _command, _), do: commands
end
