# Generates the locale vocabulary files in priv/locales from CLDR data via `localize`.
#
# Run with `mix gen.locales`. This only runs when publishing; neither `localize` nor this script
# is needed by anyone depending on date_time_parser. Each language becomes one plain Elixir map
# literal in priv/locales/<language>.exs, which DateTimeParser.Vocabulary reads at compile time for
# the locales the user configured.
#
# Regional locales (en-GB, fr-CA, sr-Latn, ...) go in priv/locales/regions.exs, each holding its
# date order where that differs from its language's, and the words it adds to its language's:
# usually just the date order. A regional locale reads all its language's words as well as its own,
# so that "Sep" still parses in en-GB, whose CLDR data spells it "Sept". This includes every regional
# locale CLDR covers fully for these languages, and each language's default region (en-US, pt-BR),
# which is the language itself.
#
# Optional arguments restrict generation to the given languages: `mix gen.locales fr de`.

defmodule DateTimeParser.LocaleGenerator do
  @locales ~w[
    af bg bs ca cs cy da de el en es et eu fi fr ga gl hr hu id is it lt lv mk ms nb nl nn pl pt ro
    ru sk sl sq sr sv tr uk
  ]a

  # Common spellings CLDR does not have, layered on top of the CLDR data.
  @extras %{
    en: %{
      months: %{"sept" => 9},
      days: ~w[tues weds thur thurs]
    }
  }

  # Locales whose RBNF (ordinal) rules CLDR keeps in a parent locale, which must be installed too.
  @rbnf_parents %{nb: :no, nn: :no}

  @out_dir Path.expand("../priv/locales", __DIR__)
  @word ~r/^[\p{L}\p{M}]+(?:-[\p{L}\p{M}]+)*$/u
  @letters ~r/^[\p{L}\p{M}]+$/u
  @sample ~D[2020-08-04]

  def run(args) do
    languages = if args == [], do: @locales, else: Enum.map(args, &String.to_atom/1)
    regional = regional_locales(languages)

    downloads =
      Enum.uniq(languages ++ regional ++ Enum.flat_map(languages, &List.wrap(@rbnf_parents[&1])))

    Mix.Task.run("localize.download_locales", Enum.map(downloads -- [:en], &to_string/1))
    {:ok, _} = Application.ensure_all_started(:localize)
    File.mkdir_p!(@out_dir)

    generated =
      for language <- languages,
          {:ok, data} <- [build_language(language)],
          into: %{},
          do: {language, data}

    regions =
      for locale <- regional ++ default_regions(Map.keys(generated)),
          language = language(locale),
          Map.has_key?(generated, language),
          {:ok, data} <- [build(locale, language)],
          into: %{} do
        {Atom.to_string(locale), overrides(data, generated[language])}
      end

    write_regions(regions, languages)
  end

  defp build_language(language) do
    case build(language, language) do
      {:ok, data} ->
        path = Path.join(@out_dir, "#{language}.exs")
        File.write!(path, render(language, data))
        Mix.shell().info("Wrote #{Path.relative_to_cwd(path)}")
        {:ok, data}

      {:error, reason} ->
        Mix.shell().error("Skipped #{language}: #{reason}")
        :error
    end
  end

  # CLDR's fully covered regional locales of these languages, such as en-GB and sr-Latn.
  defp regional_locales(languages) do
    for locale <- Localize.all_locale_ids(:modern),
        language(locale) in languages,
        locale not in languages,
        do: locale
  end

  # Each language's default region, such as en-US and pt-BR. These are the language itself.
  defp default_regions(languages) do
    for language <- languages,
        {:ok, %{territory: territory}} when not is_nil(territory) <- [
          Localize.validate_locale(language)
        ],
        do: :"#{language}-#{territory}"
  end

  defp language(locale), do: locale |> Atom.to_string() |> String.split("-") |> hd() |> String.to_atom()

  # A regional locale's date order if it differs from its language's, and the words it adds.
  defp overrides(data, language_data) do
    for {key, value} <- data,
        added = added(value, Map.fetch!(language_data, key)),
        added not in [nil, [], %{}],
        into: %{},
        do: {key, added}
  end

  defp added(%{} = words, language_words),
    do: Map.reject(words, fn {word, value} -> language_words[word] == value end)

  defp added(words, language_words) when is_list(words), do: words -- language_words
  defp added(value, value), do: nil
  defp added(value, _language_value), do: value

  defp build(locale, language) do
    {:ok, months} = Localize.Calendar.months(locale)
    {:ok, days} = Localize.Calendar.days(locale)
    {:ok, periods} = Localize.Calendar.day_periods(locale)
    extras = Map.get(@extras, language, %{})

    month_words =
      months
      |> names(&(&1 in 1..12))
      |> Enum.flat_map(fn {month, name} -> Enum.map(word_forms(name), &{&1, month}) end)
      |> Enum.concat(Map.get(extras, :months, %{}))
      |> unambiguous()

    covered = month_words |> Map.values() |> Enum.uniq() |> length()

    if covered < 12 do
      {:error, "month names are not plain words"}
    else
      day_words =
        days
        |> names(&(&1 in 1..7))
        |> Enum.flat_map(fn {_day, name} -> word_forms(name) end)
        |> Enum.concat(Map.get(extras, :days, []))
        |> Enum.uniq()
        |> Enum.sort()

      {:ok,
       %{
         date_order: date_order(locale),
         months: month_words,
         days: day_words,
         day_periods: day_periods(periods),
         ordinals: ordinals(locale),
         fillers: fillers(locale, month_words, day_words)
       }}
    end
  end

  # All wide and abbreviated names, in both the format and stand-alone contexts. Format-context
  # month names are often the genitive ("sierpnia") and stand-alone the nominative ("sierpień").
  defp names(data, valid_key?) do
    for context <- [:format, :stand_alone],
        width <- [:wide, :abbreviated],
        {key, name} <- get_in(data, [context, width]) || %{},
        valid_key?.(key),
        do: {key, name}
  end

  # The forms of a name the parser can match: lowercased, without a trailing ".", with an
  # accent-free alias, and the first part of a hyphenated name ("terça" of "terça-feira").
  defp word_forms(name) do
    word = name |> normalize() |> String.trim_trailing(".")

    if Regex.match?(@word, word) do
      [word, hd(String.split(word, "-"))]
      |> Enum.flat_map(&[&1, strip_accents(&1)])
      |> Enum.uniq()
    else
      []
    end
  end

  # Drops a word that names two different values in the same locale.
  defp unambiguous(pairs) do
    pairs
    |> Enum.group_by(&elem(&1, 0), &elem(&1, 1))
    |> Enum.flat_map(fn {word, values} ->
      case Enum.uniq(values) do
        [value] -> [{word, value}]
        _ -> []
      end
    end)
    |> Map.new()
  end

  defp day_periods(periods) do
    for context <- [:format, :stand_alone],
        width <- [:wide, :abbreviated, :narrow],
        period <- [:am, :pm],
        name <- periods |> get_in([context, width, period]) |> period_names(),
        key = period_key(name),
        Regex.match?(@letters, key) do
      {key, Atom.to_string(period)}
    end
    |> unambiguous()
  end

  defp period_names(nil), do: []
  defp period_names(%{} = variants), do: Map.values(variants)
  defp period_names(name) when is_binary(name), do: [name]

  defp period_key(name), do: name |> normalize() |> String.replace(~r/[\s._]/u, "")

  # Suffixes of the locale's digit ordinals for days 1-31, such as "st", "er" or ".".
  defp ordinals(locale) do
    for day <- 1..31,
        {:ok, ordinal} <- [Localize.Number.to_string(day, format: :digits_ordinal, locale: locale)],
        suffix = ordinal |> normalize() |> String.replace_prefix(to_string(day), ""),
        suffix != normalize(ordinal),
        suffix != "",
        not String.match?(suffix, ~r/[\d\s]/u) do
      suffix
    end
    |> Enum.uniq()
    |> Enum.sort()
  end

  # Words written between the fields of a long date, such as "de" in "4 de agosto de 2020". A
  # filler is the same whatever the date, which rules out inflected month and weekday names.
  defp fillers(locale, month_words, day_words) do
    [~D[2020-08-04], ~D[2021-03-17]]
    |> Enum.map(&date_words(&1, locale))
    |> Enum.reduce(&MapSet.intersection/2)
    |> Enum.reject(fn word ->
      word = String.trim_trailing(word, ".")
      Map.has_key?(month_words, word) or word in day_words
    end)
    |> Enum.sort()
  end

  defp date_words(date, locale) do
    for format <- [:medium, :long],
        {:ok, string} <- [Localize.Date.to_string(date, format: format, locale: locale)],
        word <- string |> normalize() |> String.split(~r/[\s,]+/u, trim: true),
        Regex.match?(@letters, word),
        into: MapSet.new(),
        do: word
  end

  # The order of the fields in the locale's short numeric date.
  defp date_order(locale) do
    {:ok, short} = Localize.Date.to_string(@sample, format: :short, locale: locale)

    order =
      ~r/\d+/
      |> Regex.scan(short)
      |> Enum.map(fn [digits] ->
        case String.to_integer(digits) do
          4 -> "d"
          8 -> "m"
          _ -> "y"
        end
      end)
      |> Enum.join()

    if order in ~w[dmy mdy ymd], do: String.to_atom(order), else: :dmy
  end

  defp normalize(string) do
    string
    |> String.replace([" ", " "], " ")
    |> String.downcase()
    |> String.normalize(:nfc)
  end

  defp strip_accents(word) do
    word
    |> String.normalize(:nfd)
    |> String.replace(~r/\p{Mn}/u, "")
    |> String.normalize(:nfc)
  end

  # Regenerating some languages keeps the regions of the others from the existing file.
  defp write_regions(regions, languages) do
    path = Path.join(@out_dir, "regions.exs")

    kept =
      if File.exists?(path) do
        path
        |> DateTimeParser.Vocabulary.Source.read_file!()
        |> Map.reject(fn {locale, _} -> language(String.to_atom(locale)) in languages end)
      else
        %{}
      end

    entries =
      regions
      |> Map.merge(kept)
      |> Enum.sort()
      |> Enum.map_join(",\n", fn {locale, overrides} ->
        "#{inspect(locale)} => %{#{fields(overrides)}}"
      end)

    File.write!(
      path,
      format("""
      # Generated by `mix gen.locales` from CLDR #{cldr_version()} data. Do not edit by hand.
      #
      # Regional locales of the languages in this directory. Each holds its date order where that
      # differs from its language's, and the words it adds to its language's: a regional locale
      # reads its language's words too. An empty map is the same as the language.
      %{
      #{entries}
      }
      """)
    )

    Mix.shell().info("Wrote #{Path.relative_to_cwd(path)} (#{map_size(regions)} regenerated)")
  end

  defp render(locale, data) do
    format("""
    # Generated by `mix gen.locales` from CLDR #{cldr_version()} data. Do not edit by hand;
    # add spellings CLDR lacks to the generator's extras instead.
    %{
      locale: #{inspect(locale)},
      #{fields(data)}
    }
    """)
  end

  @keys [:date_order, :months, :days, :day_periods, :ordinals, :fillers]

  defp fields(data) do
    @keys
    |> Enum.filter(&Map.has_key?(data, &1))
    |> Enum.map_join(",\n", fn key -> "#{key}: #{field(key, Map.fetch!(data, key))}" end)
  end

  defp field(:months, months),
    do: "%{#{months |> Enum.sort_by(fn {word, month} -> {month, word} end) |> pairs()}}"

  defp field(:day_periods, periods),
    do: "%{#{periods |> Enum.sort_by(fn {word, period} -> {period, word} end) |> pairs()}}"

  defp field(_key, value), do: inspect(value, limit: :infinity)

  defp format(source) do
    source |> Code.format_string!() |> IO.iodata_to_binary() |> Kernel.<>("\n")
  end

  defp cldr_version do
    %Version{major: major, minor: minor} = Localize.version()
    "#{major}.#{minor}"
  end

  defp pairs(pairs) do
    Enum.map_join(pairs, ", ", fn {key, value} -> "#{inspect(key)} => #{inspect(value)}" end)
  end
end

DateTimeParser.LocaleGenerator.run(System.argv())
