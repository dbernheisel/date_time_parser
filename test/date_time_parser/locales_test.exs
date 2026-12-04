defmodule DateTimeParser.LocalesTest do
  # The test environment compiles in every locale, English first; see config/test.exs.
  use ExUnit.Case, async: true

  alias DateTimeParser.Vocabulary
  alias DateTimeParser.Vocabulary.Source

  @moduletag :tmp_dir

  describe "parse_date/2 with locales" do
    test "parses French dates" do
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04 août 2020", locales: [:fr])

      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("mardi 4 août 2020", locales: [:fr])

      assert {:ok, ~D[2020-08-01]} = DateTimeParser.parse_date("1er août 2020", locales: [:fr])
      assert {:ok, ~D[2020-02-14]} = DateTimeParser.parse_date("14 févr. 2020", locales: [:fr])
    end

    test "parses month names written without their accents" do
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("4 aout 2020", locales: [:fr])
      assert {:ok, ~D[2020-03-04]} = DateTimeParser.parse_date("4. Marz 2020", locales: [:de])
    end

    test "parses month names in decomposed Unicode" do
      decomposed = String.normalize("4 août 2020", :nfd)
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date(decomposed, locales: [:fr])
    end

    test "parses German dates with ordinal days" do
      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("Dienstag, 4. August 2020", locales: [:de])

      assert {:ok, ~D[2020-03-17]} = DateTimeParser.parse_date("17. März 2020", locales: [:de])
    end

    test "parses Spanish and Portuguese dates with words between the fields" do
      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("martes, 4 de agosto de 2020", locales: [:es])

      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("terça-feira, 4 de agosto de 2020", locales: [:pt])

      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("4 de ago. de 2020", locales: [:pt])
    end

    test "parses Italian and Dutch dates" do
      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("martedì 4 agosto 2020", locales: [:it])

      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("4e augustus 2020", locales: [:nl])
    end

    test "reads numeric dates in the date order of the first locale" do
      assert {:ok, ~D[2020-04-08]} = DateTimeParser.parse_date("04/08/2020", locales: [:en])
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04/08/2020", locales: [:fr])
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04/08/2020", locales: [:fr, :en])
    end

    test "reads numeric dates in the date order of a regional locale" do
      assert {:ok, ~D[2020-04-08]} = DateTimeParser.parse_date("04/08/2020", locales: [:"en-US"])
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04/08/2020", locales: [:"en-GB"])
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04/08/2020", locales: [:"en-AU"])

      assert {:ok, ~N[2020-08-04 09:30:00]} =
               DateTimeParser.parse_datetime("04/08/2020 9:30", locales: [:"en-GB"])
    end

    test "reads a regional locale's words as well as its language's" do
      # CLDR spells September "Sept" in en-GB, but "Sep" is still English.
      assert {:ok, ~D[2020-09-04]} = DateTimeParser.parse_date("4 Sep 2020", locales: [:"en-GB"])

      assert {:ok, ~D[2020-01-04]} =
               DateTimeParser.parse_date("4. Jänner 2020", locales: [:"de-AT"])

      assert {:ok, ~D[2020-01-04]} =
               DateTimeParser.parse_date("4. Januar 2020", locales: [:"de-AT"])

      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("4. avgust 2020", locales: [:"sr-Latn"])

      assert {:error, _} = DateTimeParser.parse_date("4. Jänner 2020", locales: [:de])
    end

    test "matches locale names whatever their case or separator" do
      for name <- [:"en-GB", "en-GB", "en_GB", "EN-gb", :en_gb] do
        assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04/08/2020", locales: [name])
      end
    end

    test "only reads words in the given locales" do
      assert {:error, _} = DateTimeParser.parse_date("4 août 2020", locales: [:en])
      assert {:error, _} = DateTimeParser.parse_date("August 4, 2020", locales: [:fr])
    end

    test "accepts a single locale and locale strings" do
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("4 août 2020", locales: :fr)
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("4 août 2020", locales: ["fr"])
    end

    test "defaults to every compiled locale" do
      assert [:en | _] = Vocabulary.locales()
      assert length(Vocabulary.locales()) == length(Source.available())
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04 août 2020")
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("4 de agosto de 2020")
    end

    test "reads a word naming a month in one locale and a weekday in another as the month" do
      # "mar" is March in English, and Tuesday in French and Spanish.
      assert {:ok, ~D[2020-03-04]} = DateTimeParser.parse_date("Mar 4 2020")
    end

    test "raises for a locale that was not compiled in" do
      assert_raise ArgumentError, ~r/locale :ja is not compiled in/, fn ->
        DateTimeParser.parse_date("4 août 2020", locales: [:ja])
      end

      assert_raise ArgumentError, ~r/at least one locale/, fn ->
        DateTimeParser.parse_date("4 août 2020", locales: [])
      end
    end
  end

  describe "the :date_order option" do
    test "overrides the date order of the locales" do
      assert {:ok, ~D[2020-08-04]} =
               DateTimeParser.parse_date("04/08/2020", locales: [:en], date_order: :dmy)

      assert {:ok, ~D[2020-04-08]} =
               DateTimeParser.parse_date("04/08/2020", locales: [:fr], date_order: :mdy)

      assert {:ok, ~D[2020-04-08]} =
               DateTimeParser.parse_date("04/08/2020", locales: [:"en-GB"], date_order: :mdy)

      assert {:ok, ~N[2020-08-04 10:00:00]} =
               DateTimeParser.parse_datetime("04/08/2020 10:00", date_order: :dmy)

      assert {:ok, ~N[2020-08-04 10:00:00]} =
               DateTimeParser.parse("04/08/2020 10:00", date_order: :dmy)
    end

    test "reads 2-digit years in the chosen order" do
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04/08/20", date_order: :dmy)
      assert {:ok, ~D[2020-04-08]} = DateTimeParser.parse_date("04/08/20", date_order: :mdy)
      assert {:ok, ~D[2004-08-20]} = DateTimeParser.parse_date("04/08/20", date_order: :ymd)
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04-08-20", date_order: :dmy)
      assert {:ok, ~D[2020-08-04]} = DateTimeParser.parse_date("04.08.20", locales: [:de])

      assert {:ok, ~N[2020-08-04 10:30:00]} =
               DateTimeParser.parse_datetime("04/08/20 10:30", locales: [:fr])
    end

    test "keeps the leading zero of a 2-digit year" do
      assert {:ok, ~D[2004-08-20]} = DateTimeParser.parse_date("04-08-20")
      assert {:ok, ~D[2008-04-05]} = DateTimeParser.parse_date("04/05/08")
    end

    test "still reads a date that only fits the other order" do
      assert {:ok, ~D[2020-08-13]} = DateTimeParser.parse_date("08/13/2020", date_order: :dmy)
      assert {:ok, ~D[2020-08-13]} = DateTimeParser.parse_date("13/08/2020", date_order: :mdy)
    end

    test "raises for an unknown order" do
      assert_raise ArgumentError, ~r/:date_order option must be :dmy, :mdy or :ymd/, fn ->
        DateTimeParser.parse_date("04/08/2020", date_order: :myd)
      end
    end
  end

  describe "parse_datetime/2 and parse_time/2 with locales" do
    test "parses localized dates with times" do
      assert {:ok, ~N[2020-08-04 14:30:00]} =
               DateTimeParser.parse_datetime("4 août 2020 14:30", locales: [:fr])

      assert {:ok, ~N[2020-08-04 21:30:00]} =
               DateTimeParser.parse_datetime("4 de agosto de 2020 9:30 pm", locales: [:es])

      assert {:ok, ~N[2020-08-04 21:30:00]} =
               DateTimeParser.parse("4 août 2020 9:30 PM", locales: [:fr])
    end

    test "parses localized AM and PM markers" do
      assert {:ok, ~T[21:30:00]} = DateTimeParser.parse_time("9:30 p.m.", locales: [:en])
      assert {:ok, ~T[09:30:00]} = DateTimeParser.parse_time("9:30 a", locales: [:en])
      assert {:ok, ~T[09:30:00]} = DateTimeParser.parse_time("9:30 a. m.", locales: [:es])
      assert {:ok, ~T[21:30:00]} = DateTimeParser.parse_time("9:30 p. m.", locales: [:es])

      assert {:ok, ~N[2020-08-04 21:30:00]} =
               DateTimeParser.parse_datetime("4 de agosto de 2020 9:30 p. m.", locales: [:es])
    end

    test "leaves a timezone after a dotted AM or PM marker" do
      assert {:ok, %DateTime{hour: 21, zone_abbr: "EDT"}} =
               DateTimeParser.parse_datetime("2020-08-04 9:30 p.m. est")

      assert {:ok, %DateTime{hour: 21, zone_abbr: "EDT"}} =
               DateTimeParser.parse_datetime("2020-08-04 9:30 p. m. est")
    end
  end

  describe "locale vocabulary files" do
    test "every file is a literal map with the expected keys" do
      for locale <- Source.available() do
        data = Source.read!(locale)

        assert Atom.to_string(data.locale) == locale
        assert data.date_order in [:mdy, :dmy, :ymd]
        assert data.months |> Map.values() |> Enum.uniq() |> Enum.sort() == Enum.to_list(1..12)
        assert Enum.all?(Map.values(data.day_periods), &(&1 in ["am", "pm"]))

        for key <- [:days, :ordinals, :fillers] do
          assert is_list(Map.fetch!(data, key))
        end
      end
    end

    test "refuses a file containing code", %{tmp_dir: tmp_dir} do
      path = Path.join(tmp_dir, "evil.exs")
      File.write!(path, "%{months: System.halt()}")

      assert_raise ArgumentError, ~r/must contain only a literal map/, fn ->
        Source.read_file!(path)
      end
    end
  end
end
