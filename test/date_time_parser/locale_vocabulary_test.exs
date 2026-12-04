defmodule DateTimeParser.LocaleVocabularyTest do
  # Tests generated from the locale files in priv/locales: each word a locale's vocabulary holds
  # must parse, in that locale alone, in a date or time written the way the locale writes them, and
  # numeric dates must read in the locale's date order. A regional locale that only changes the
  # date order shares its language's words, so only its date order is tested.
  # The test environment compiles in every locale; see config/test.exs.
  use ExUnit.Case, async: true

  alias DateTimeParser.Vocabulary.Source

  # Collects the inputs that don't parse to what they should, so a failure lists all of them.
  defp failures(cases, fun) do
    for {input, expected} <- cases,
        result = fun.(input),
        result != {:ok, expected},
        do: {input, expected, result}
  end

  for data <- Source.read_all!(Source.available()) do
    locale = data.locale

    # A long form of August, to write the dates checking other words with.
    august =
      data.months
      |> Enum.filter(fn {_word, month} -> month == 8 end)
      |> Enum.max_by(fn {word, _month} -> String.length(word) end)
      |> elem(0)

    describe "#{locale}" do
      @describetag locale: locale

      if data.vocabulary == locale do
        test "parses every month name" do
          cases =
            for {word, month} <- unquote(Macro.escape(data.months)),
                do: {"4 #{word} 2020", Date.new!(2020, month, 4)}

          assert failures(cases, &DateTimeParser.parse_date(&1, locales: [unquote(locale)])) == []
        end

        test "parses every weekday name" do
          months = unquote(Macro.escape(data.months))

          # A word that also names a month in the locale is read as the month.
          cases =
            for word <- unquote(data.days),
                not Map.has_key?(months, word),
                do: {"#{word} 4 #{unquote(august)} 2020", ~D[2020-08-04]}

          assert failures(cases, &DateTimeParser.parse_date(&1, locales: [unquote(locale)])) == []
        end

        test "parses every AM and PM marker" do
          cases =
            for {word, period} <- unquote(Macro.escape(data.day_periods)),
                input <- [word | spaced_forms(word)] do
              {"9:30 #{input}", if(period == "am", do: ~T[09:30:00], else: ~T[21:30:00])}
            end

          assert failures(cases, &DateTimeParser.parse_time(&1, locales: [unquote(locale)])) == []
        end

        test "parses every day ordinal" do
          cases =
            for suffix <- unquote(data.ordinals),
                do: {"4#{suffix} #{unquote(august)} 2020", ~D[2020-08-04]}

          assert failures(cases, &DateTimeParser.parse_date(&1, locales: [unquote(locale)])) == []
        end

        test "parses every word written between date fields" do
          cases =
            for filler <- unquote(data.fillers),
                do: {"4 #{filler} #{unquote(august)} #{filler} 2020", ~D[2020-08-04]}

          assert failures(cases, &DateTimeParser.parse_date(&1, locales: [unquote(locale)])) == []
        end
      end

      test "reads numeric dates in #{data.date_order} order" do
        # With a 4-digit year last, only month first differs; with a 2-digit year, every order does.
        {expected, expected_2_digit_year} =
          case unquote(data.date_order) do
            :mdy -> {~D[2020-04-08], ~D[2020-04-08]}
            :dmy -> {~D[2020-08-04], ~D[2020-08-04]}
            :ymd -> {~D[2020-08-04], ~D[2004-08-20]}
          end

        assert DateTimeParser.parse_date("04/08/2020", locales: [unquote(locale)]) ==
                 {:ok, expected}

        assert DateTimeParser.parse_date("04/08/20", locales: [unquote(locale)]) ==
                 {:ok, expected_2_digit_year}
      end
    end
  end

  # A two-letter marker as it is often written with dots and a space: "am" as "a. m." and "a.m.".
  defp spaced_forms(word) do
    case String.graphemes(word) do
      [first, second] -> ["#{first}. #{second}.", "#{first}.#{second}."]
      _ -> []
    end
  end
end
