defmodule DateTimeParser.Combinators do
  @moduledoc false
  # credo:disable-for-this-file

  alias DateTimeParser.Vocabulary

  def to_integer(value) when is_binary(value), do: String.to_integer(value)

  # Word callbacks. The grammar reads a word; these check what it means in the locales given in the
  # parser context (`context: %{locales: [...]}`), failing the branch when it means nothing there.
  # Words arrive lowercased and NFC-normalized by DateTimeParser.Formatters.clean/1.

  def month_word(rest, [word], context, _line, _offset) do
    case Vocabulary.month(locales(context), word) do
      nil -> {:error, "expected a month name"}
      month -> {rest, [month], context}
    end
  end

  def day_word(rest, [word], context, _line, _offset) do
    if Vocabulary.day?(locales(context), word),
      do: {rest, [word], context},
      else: {:error, "expected a weekday name"}
  end

  def day_period_word(rest, [word], context, _line, _offset) do
    key = String.replace(word, [".", "_", " "], "")

    case Vocabulary.day_period(locales(context), key) do
      nil -> {:error, "expected am or pm"}
      period -> {rest, [period], context}
    end
  end

  def ordinal_word(rest, [suffix], context, _line, _offset) do
    if Vocabulary.ordinal?(locales(context), suffix),
      do: {rest, [], context},
      else: {:error, "expected an ordinal suffix"}
  end

  def filler_word(rest, [word], context, _line, _offset) do
    if Vocabulary.filler?(locales(context), word),
      do: {rest, [], context},
      else: {:error, "expected a date separator"}
  end

  defp locales(context), do: Map.get(context, :locales) || Vocabulary.locales()

  # parsec:DateTimeParser.Combinators
  import NimbleParsec

  ### WORDS
  # Locale words are matched by shape here and given meaning by DateTimeParser.Vocabulary, so this
  # grammar is the same whichever locales are compiled in. The alphabet of a word is every letter
  # used by any shipped locale's vocabulary in priv/locales.
  @vocabulary DateTimeParser.Vocabulary.Source.read_all!(
                DateTimeParser.Vocabulary.Source.available()
              )

  to_ranges = fn chars ->
    chars
    |> Enum.uniq()
    |> Enum.sort()
    |> Enum.chunk_while(
      nil,
      fn
        char, nil -> {:cont, char..char//1}
        char, first..last//1 when char == last + 1 -> {:cont, first..char//1}
        char, range -> {:cont, range, char..char//1}
      end,
      fn range -> {:cont, range, nil} end
    )
    |> Enum.map(fn
      char..char//1 -> char
      range -> range
    end)
  end

  @word_chars ((for data <- @vocabulary,
                    word <-
                      Map.keys(data.months) ++
                        data.days ++ data.fillers ++ Map.keys(data.day_periods),
                    char <- String.to_charlist(word),
                    char != ?- do
                  char
                end) ++ Enum.to_list(?a..?z))
              |> to_ranges.()

  @ordinals @vocabulary
            |> Enum.flat_map(& &1.ordinals)
            |> Enum.uniq()
            |> Enum.sort_by(&{-byte_size(&1), &1})

  letters = @word_chars |> utf8_char() |> times(min: 1)

  # A run of letters, with inner hyphens as in "terça-feira".
  defcombinatorp(
    :word,
    letters
    |> repeat(string("-") |> concat(letters))
    |> reduce({List, :to_string, []})
  )

  # Each combinator checking a word with post_traverse is its own defcombinatorp: a post_traverse
  # error stops the parse outright, but one returned across parsec/1 is a failure that choice and
  # optional backtrack from.
  word = parsec(:word)

  ### TIMEZONE
  @time_separator ":"
  @utc ~w[utc gmt zulu z]
  @timezone_abbreviations DateTimeParser.TimezoneAbbreviations.all_abbreviations()
                          |> Enum.map(&String.downcase/1)
                          |> Enum.sort_by(&{byte_size(&1), &1}, :desc)

  time_separator = string(@time_separator)

  offset =
    ["+", "-"]
    |> Enum.map(&string/1)
    |> choice()
    |> concat([?0..?9] |> ascii_char() |> times(min: 1, max: 2))
    |> lookahead_not(ascii_char([?/]))
    |> concat(time_separator |> optional() |> ignore())
    |> concat([?0..?9] |> ascii_char() |> times(2) |> optional())
    |> tag(:utc_offset)
    |> label("offset with +/- and 4 digits")

  utc =
    @utc
    |> Enum.map(&string/1)
    |> choice()
    |> eos()
    |> replace("UTC")
    |> unwrap_and_tag(:zone_abbr)
    |> label("timezone with offset")

  utc_plus_offset = concat(utc, offset)

  timezone_abbreviation =
    @timezone_abbreviations
    |> Enum.map(&string/1)
    |> choice()
    |> unwrap_and_tag(:zone_abbr)
    |> label("timezone abbreviation")

  defcombinatorp(
    :timezone,
    choice([
      utc_plus_offset,
      utc,
      offset,
      timezone_abbreviation
    ])
  )

  timezone = parsec(:timezone)

  ## TIME

  @hour_num ~w(00 01 02 03 04 05 06 07 08 09) ++ Enum.map(23..0//-1, &to_string/1)
  @second_minute_num ~w(00 01 02 03 04 05 06 07 08 09) ++ Enum.map(59..0//-1, &to_string/1)

  invalid_time_first_digit = ascii_char([?6..?9])
  space_separator = string(" ")

  hour =
    @hour_num
    |> Enum.map(&string/1)
    |> choice()
    |> lookahead_not(invalid_time_first_digit)
    |> map(:to_integer)
    |> unwrap_and_tag(:hour)
    |> label("numeric hour from 00-23")

  microsecond =
    [?0..?9]
    |> ascii_char()
    |> times(min: 1, max: 24)
    |> tag(:microsecond)
    |> label("numeric subsecond up to 24 digits")

  second_or_minute =
    @second_minute_num
    |> Enum.map(&string/1)
    |> choice()
    |> lookahead_not(invalid_time_first_digit)
    |> map(:to_integer)

  second =
    second_or_minute
    |> unwrap_and_tag(:second)
    |> label("numeric second from 00-59")
    |> concat("." |> string() |> ignore() |> optional())
    |> concat(microsecond |> optional())

  minute =
    second_or_minute
    |> unwrap_and_tag(:minute)
    |> label("numeric minute from 00-59")

  hour_minute =
    hour
    |> concat(time_separator |> ignore())
    |> concat(minute)

  hour_minute_second =
    hour_minute
    |> concat(time_separator |> ignore())
    |> concat(second)

  # Day period markers spelled with a space, as "a. m." and "p. m." are. Tried before the unspaced
  # form, which stops at the space, so that "10:30 a.m. est" still leaves "est" for the timezone.
  defcombinatorp(
    :spaced_am_pm,
    [?_ | @word_chars]
    |> utf8_char()
    |> times(min: 1)
    |> string(". ")
    |> concat([?_ | @word_chars] |> utf8_char() |> times(min: 1))
    |> concat(string(".") |> optional())
    |> reduce({List, :to_string, []})
    |> post_traverse(:day_period_word)
  )

  defcombinatorp(
    :unspaced_am_pm,
    [?., ?_ | @word_chars]
    |> utf8_char()
    |> times(min: 1)
    |> reduce({List, :to_string, []})
    |> post_traverse(:day_period_word)
  )

  am_pm =
    [parsec(:spaced_am_pm), parsec(:unspaced_am_pm)]
    |> choice()
    |> unwrap_and_tag(:am_pm)
    |> label("am or pm")

  defcombinatorp(
    :time,
    choice([
      hour_minute_second,
      hour_minute |> lookahead_not(time_separator)
    ])
    |> concat(space_separator |> optional() |> ignore())
    |> concat(am_pm |> optional())
  )

  time = parsec(:time)

  defparsec(:parse_time, time)

  ## DATE

  @date_separator [",", ".", "/", "-", " "]

  defcombinatorp(
    :year4,
    [?0..?9]
    |> ascii_char()
    |> times(4)
    |> tag(:year)
    |> label("4 digit year")
  )

  year4 = parsec(:year4)

  defcombinatorp(
    :year,
    [?0..?9]
    |> ascii_char()
    |> times(max: 4, min: 2)
    |> tag(:year)
    |> label("2 or 4 digit year")
  )

  year = parsec(:year)

  defcombinatorp(
    :vocal_month,
    word
    |> concat(string(".") |> optional() |> ignore())
    |> post_traverse(:month_word)
    |> unwrap_and_tag(:month)
    |> label("month name, spelled out or abbreviated")
  )

  vocal_month = parsec(:vocal_month)

  numeric_month2 =
    ~w(01 02 03 04 05 06 07 08 09 10 11 12)
    |> Enum.map(&string/1)
    |> choice()

  numeric_month1 =
    1..9
    |> Enum.map(&to_string/1)
    |> Enum.map(&string/1)
    |> choice()
    |> lookahead_not(integer(1))

  numeric_month =
    choice([numeric_month2, numeric_month1])
    |> map(:to_integer)
    |> unwrap_and_tag(:month)
    |> label("numeric month from 01-12")

  defcombinatorp(
    :ordinal_suffix,
    @ordinals
    |> Enum.map(&string/1)
    |> choice()
    |> post_traverse(:ordinal_word)
    |> label("ordinal suffix, such as st in 1st")
  )

  ordinal_suffix = parsec(:ordinal_suffix)

  day2 =
    (~w(01 02 03 04 05 06 07 08 09) ++ Enum.map(10..31, &to_string/1))
    |> Enum.map(&string/1)
    |> choice()

  day1 =
    1..9
    |> Enum.map(&to_string/1)
    |> Enum.map(&string/1)
    |> choice()
    |> lookahead_not(integer(1))

  defcombinatorp(
    :day,
    choice([day2, day1])
    |> concat(ordinal_suffix |> optional())
    |> map(:to_integer)
    |> unwrap_and_tag(:day)
    |> label("numeric day from 01-31")
  )

  day = parsec(:day)

  # A word between date fields, such as "de" in "4 de agosto de 2020".
  defcombinatorp(
    :filler_separator,
    " "
    |> string()
    |> ignore()
    |> concat(word)
    |> concat(" " |> string() |> ignore())
    |> post_traverse(:filler_word)
  )

  filler_separator = parsec(:filler_separator)

  date_separator =
    @date_separator
    |> Enum.map(&string/1)
    |> then(&choice([filler_separator | &1]))
    |> ignore()
    |> label("date separator")

  defcombinatorp(:month, choice([numeric_month, vocal_month]))

  month = parsec(:month)

  month_day =
    month
    |> concat(date_separator |> optional())
    |> concat(day)

  month_year =
    month
    |> concat(choice([string(" "), string(", ")]) |> ignore() |> optional())
    |> concat(year4)

  day_month =
    day
    |> concat(date_separator |> optional())
    |> concat(month)

  day_long_month_year =
    day
    |> concat(date_separator |> optional())
    |> concat(vocal_month)
    |> concat(date_separator |> optional())
    |> concat(year)

  year4_month_day =
    year4
    |> concat(date_separator |> optional())
    |> concat(month_day)

  year_month_day =
    year
    |> concat(date_separator |> optional())
    |> concat(month_day)

  month_day_year =
    month_day
    |> concat(date_separator |> optional())
    |> concat(year)

  day_month_year4 =
    day_month
    |> concat(date_separator)
    |> concat(year4)

  day_month_year =
    day_month
    |> concat(date_separator |> optional())
    |> concat(year)

  defcombinatorp(
    :formal_date,
    choice([
      day_long_month_year,
      day_month_year4,
      year_month_day,
      day_month_year,
      month_year,
      month_day_year,
      month_day,
      day_month
    ])
  )

  formal_date = parsec(:formal_date)

  defcombinatorp(
    :us_date,
    choice([
      day_long_month_year,
      year4_month_day,
      month_day_year,
      day_month_year,
      month_year,
      year_month_day,
      month_day,
      day_month
    ])
  )

  us_date = parsec(:us_date)

  # Day first, for locales and the :date_order option that read "04/08/20" as 4 August 2020,
  # where formal_date would read a 2-digit year first.
  defcombinatorp(
    :dmy_date,
    choice([
      day_long_month_year,
      year4_month_day,
      day_month_year,
      month_day_year,
      month_year,
      year_month_day,
      day_month,
      month_day
    ])
  )

  dmy_date = parsec(:dmy_date)

  defcombinatorp(
    :vocal_day,
    word
    |> concat(string(".") |> optional() |> ignore())
    |> post_traverse(:day_word)
    |> unwrap_and_tag(:vocal_day)
    |> label("weekday name")
    |> concat(space_separator |> optional() |> ignore())
  )

  vocal_day = parsec(:vocal_day)

  defparsec(
    :parse_date,
    vocal_day
    |> optional()
    |> concat(formal_date)
  )

  defparsec(
    :parse_date_us,
    vocal_day
    |> optional()
    |> concat(us_date)
  )

  defparsec(
    :parse_date_dmy,
    vocal_day
    |> optional()
    |> concat(dmy_date)
  )

  ## DATETIME

  @datetime_separator ~w[t - +] ++ [" "]

  datetime_separator =
    @datetime_separator
    |> Enum.map(&string/1)
    |> choice()

  defcombinatorp(
    :vocal_month_day_time_year,
    vocal_month
    |> concat(space_separator |> ignore())
    |> concat(day)
    |> concat(space_separator |> ignore())
    |> concat(time)
    |> concat(space_separator |> optional() |> ignore())
    |> concat(year4)
  )

  vocal_month_day_time_year = parsec(:vocal_month_day_time_year)

  formal_date_time =
    formal_date
    |> concat(datetime_separator |> optional() |> ignore())
    |> concat(time |> optional())
    |> concat(space_separator |> optional() |> ignore())
    |> concat(timezone |> optional())

  dmy_date_time =
    dmy_date
    |> concat(datetime_separator |> optional() |> ignore())
    |> concat(time)
    |> concat(space_separator |> optional() |> ignore())
    |> concat(timezone |> optional())

  us_date_time =
    us_date
    |> concat(datetime_separator |> optional() |> ignore())
    |> concat(time)
    |> concat(space_separator |> optional() |> ignore())
    |> concat(timezone |> optional())

  defparsec(
    :parse_datetime,
    vocal_day
    |> optional()
    |> choice([
      vocal_month_day_time_year,
      formal_date_time,
      formal_date
    ]),
    export_combinator: true
  )

  defparsec(
    :parse_datetime_us,
    vocal_day
    |> optional()
    |> choice([
      vocal_month_day_time_year,
      us_date_time,
      us_date
    ]),
    export_combinator: true
  )

  defparsec(
    :parse_datetime_dmy,
    vocal_day
    |> optional()
    |> choice([
      vocal_month_day_time_year,
      dmy_date_time,
      dmy_date
    ])
  )

  # parsec:DateTimeParser.Combinators
end
