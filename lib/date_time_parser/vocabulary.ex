defmodule DateTimeParser.Vocabulary do
  @moduledoc false
  # The words the parser recognizes in each locale: month and weekday names, AM/PM markers, day
  # ordinal suffixes, and words written between the fields of a date ("de" in "4 de agosto").
  #
  # The parser grammar in DateTimeParser.Combinators is the same for every locale; it reads a word
  # and asks this module what it means in the locales in use. Only the locales configured with
  # `config :date_time_parser, locales: [...]` (default `[:en]`) are compiled in, from the files in
  # priv/locales, so each locale costs compile time only for those who use it. Locales are
  # languages (:fr) or regional locales (:"fr-CA"), which mostly differ only in date order.

  alias DateTimeParser.Vocabulary.Source

  # Locale names match whatever their case, with "-" or "_": :"en-GB", "en_gb".
  key = fn locale -> locale |> to_string() |> String.replace("_", "-") |> String.downcase() end
  available = Map.new(Source.available(), &{key.(&1), String.to_atom(&1)})

  @locales (case Application.compile_env(:date_time_parser, :locales, [:en]) do
              # English first, so that it decides the order of numeric dates by default.
              :all ->
                [:en | available |> Map.values() |> List.delete(:en) |> Enum.sort()]

              [_ | _] = locales ->
                locales
                |> Enum.map(fn locale ->
                  Map.get_lazy(available, key.(locale), fn ->
                    names = available |> Map.values() |> Enum.map(&Atom.to_string/1)
                    language = locale |> key.() |> String.split("-") |> hd()

                    hint =
                      case Enum.filter(
                             names,
                             &(&1 == language or String.starts_with?(&1, language <> "-"))
                           ) do
                        [] ->
                          "Available languages: #{names |> Enum.reject(&(&1 =~ "-")) |> Enum.sort() |> Enum.join(", ")}. " <>
                            "Regional locales such as en-GB are listed in priv/locales/regions.exs."

                        same_language ->
                          "Locales for #{language}: #{same_language |> Enum.sort() |> Enum.join(", ")}"
                      end

                    raise ArgumentError,
                          "unknown locale #{inspect(locale)} in `config :date_time_parser, :locales`. " <>
                            hint
                  end)
                end)
                |> Enum.uniq()

              other ->
                raise ArgumentError, """
                `config :date_time_parser, :locales` must be a non-empty list of locales or \
                :all, got: #{inspect(other)}\
                """
            end)

  for path <- @locales |> Enum.flat_map(&Source.paths/1) |> Enum.uniq() do
    @external_resource path
  end

  @data Source.read_all!(@locales)

  # A regional locale whose words are its language's shares the language's clauses, so compiling
  # [:en, :"en-GB"], or every regional locale, only compiles each set of words once.
  @vocabularies Enum.uniq_by(@data, & &1.vocabulary)

  @by_key Map.new(@locales, &{key.(&1), &1})

  for data <- @data do
    defp date_order_in(unquote(data.locale)), do: unquote(data.date_order)
  end

  for data <- @data do
    defp vocabulary_of(unquote(data.locale)), do: unquote(data.vocabulary)
  end

  for data <- @vocabularies, {word, month} <- data.months do
    defp month_in(unquote(data.vocabulary), unquote(word)), do: unquote(month)
  end

  for data <- @vocabularies, word <- data.days do
    defp day_in?(unquote(data.vocabulary), unquote(word)), do: true
  end

  for data <- @vocabularies, {word, period} <- data.day_periods do
    defp day_period_in(unquote(data.vocabulary), unquote(word)), do: unquote(period)
  end

  for data <- @vocabularies, suffix <- data.ordinals do
    defp ordinal_in?(unquote(data.vocabulary), unquote(suffix)), do: true
  end

  for data <- @vocabularies, word <- data.fillers do
    defp filler_in?(unquote(data.vocabulary), unquote(word)), do: true
  end

  defp month_in(_locale, _word), do: nil
  defp day_in?(_locale, _word), do: false
  defp day_period_in(_locale, _word), do: nil
  defp ordinal_in?(_locale, _suffix), do: false
  defp filler_in?(_locale, _word), do: false

  @doc "The compiled locales, in configured order. This is the default for parsing."
  def locales, do: @locales

  @doc """
  Validates the locales given to the `:locales` option, defaulting to all compiled locales. Raises
  an `ArgumentError` for a locale that was not compiled in.
  """
  def locales!(nil), do: @locales

  def locales!(locales) do
    case List.wrap(locales) do
      [] -> raise ArgumentError, "the :locales option must name at least one locale"
      locales -> Enum.map(locales, &compiled_locale!/1)
    end
  end

  defp compiled_locale!(locale) do
    key = locale |> to_string() |> String.replace("_", "-") |> String.downcase()

    Map.get_lazy(@by_key, key, fn ->
      raise ArgumentError, """
      locale #{inspect(locale)} is not compiled in. Compiled locales: #{inspect(@locales)}. \
      Add it to `config :date_time_parser, :locales`.\
      """
    end)
  end

  @doc "The month number a word names in the first of `locales` that knows it, or nil."
  def month(locales, word), do: Enum.find_value(locales, &month_in(vocabulary_of(&1), word))

  @doc """
  Whether a word names a weekday in any of `locales`. A word that also names a month in any of them
  is read as the month ("mar" is March in English and Tuesday in Spanish and French).
  """
  def day?(locales, word) do
    Enum.any?(locales, &day_in?(vocabulary_of(&1), word)) and is_nil(month(locales, word))
  end

  @doc ~s|"am" or "pm" for a day period marker, without dots or underscores, or nil.|
  def day_period(locales, word),
    do: Enum.find_value(locales, &day_period_in(vocabulary_of(&1), word))

  @doc ~s|Whether a suffix is a day ordinal in any of `locales`, such as "st" in "1st".|
  def ordinal?(locales, suffix), do: Enum.any?(locales, &ordinal_in?(vocabulary_of(&1), suffix))

  @doc ~s|Whether a word may be written between date fields, such as "de" in "4 de agosto".|
  def filler?(locales, word), do: Enum.any?(locales, &filler_in?(vocabulary_of(&1), word))

  @doc "The order of the fields of a numeric date in the first of `locales`: :mdy, :dmy or :ymd."
  def date_order([locale | _]), do: date_order_in(locale)
end
