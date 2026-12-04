defmodule DateTimeParser.RegexEquivalenceTest do
  # Every string to parse goes through Formatters.clean/1 and the Epoch, Serial and Time preflights,
  # which match with binary patterns instead of the regexes they once used, for speed. These tests
  # check each against its former regex, on the fixtures and on generated strings.
  use ExUnit.Case, async: true

  require DateTimeParser.Formatters

  alias DateTimeParser.Formatters
  alias DateTimeParser.Parser.{Epoch, Serial, Time}

  @samples ["test/fixture/date_formats_samples.txt", "test/fixture/localized_samples.txt"]
           |> Enum.flat_map(&(&1 |> File.read!() |> String.split("\n")))

  defp old_clean(string) do
    string
    |> String.trim()
    |> String.replace(" @ ", "T")
    |> String.replace(~r{[[:space:]]+}u, " ")
    |> String.replace(" - ", "-")
    |> String.replace("//", "/")
    |> String.replace(~r{=|"|'|,|\\}, "")
    |> String.downcase()
    |> String.normalize(:nfc)
  end

  defp old_epoch(string) do
    ~r|\A(?<sign>-)?(?<seconds>\d{10,11})(?:\.(?<subseconds>\d{1,10}))?\z|
    |> Regex.named_captures(string)
    |> Kernel.||(:error)
  end

  defp old_serial(string) do
    ~r|\A(?<days>-?\d{1,5})(?:\.(?<time>\d{1,10}))?\z|
    |> Regex.named_captures(string)
    |> Kernel.||(:error)
  end

  defp old_extract_time(string) do
    case Regex.named_captures(~r|(?<time>\d{1,2}:\d{2}(?::\d{2})?(?:.*)?)|, string) do
      %{"time" => time} -> time
      _ -> string
    end
  end

  # Deterministic random strings of up to `max_length` graphemes drawn from `alphabet`.
  defp generate(alphabet, max_length, count \\ 5_000) do
    :rand.seed(:exsss, {1, 2, 3})

    for _ <- 1..count do
      length = :rand.uniform(max_length + 1) - 1
      for _ <- 1..length//1, into: "", do: Enum.random(alphabet)
    end
  end

  defp differences(inputs, new, old) do
    for input <- inputs, new.(input) != old.(input), do: {input, new.(input), old.(input)}
  end

  test "is_whitespace/1 matches [[:space:]] for every codepoint" do
    regex = ~r/\A[[:space:]]\z/u

    mismatches =
      for codepoint <- Enum.concat(0..0xD7FF, 0xE000..0x10FFFF),
          Formatters.is_whitespace(codepoint) != Regex.match?(regex, <<codepoint::utf8>>),
          do: codepoint

    assert mismatches == []
  end

  test "clean/1 matches the regex version" do
    alphabet =
      String.graphemes(~s|aZ09 @-/=",'\\.:é|) ++
        ["\t", "\n", "\u00A0", "\u202F", "\u2003", "\u3000", "e\u0301", "\u00C9"]

    inputs = @samples ++ generate(alphabet, 20)
    assert differences(inputs, &Formatters.clean/1, &old_clean/1) == []
  end

  test "the Epoch preflight matches the regex version" do
    # Mostly digits, so that many of the strings are epochs.
    alphabet = String.graphemes(String.duplicate("0123456789", 6) <> "-. a")
    inputs = @samples ++ generate(alphabet, 24) ++ ["1234567890", "-12345678901.1234567890"]
    assert differences(inputs, &Epoch.split/1, &old_epoch/1) == []
  end

  test "the Serial preflight matches the regex version" do
    alphabet = String.graphemes("0123456789-. a")
    inputs = @samples ++ generate(alphabet, 18) ++ ["41261.6013888889", "-45103.1454398148"]
    assert differences(inputs, &Serial.split/1, &old_serial/1) == []
  end

  test "Time.extract_time/1 matches the regex version" do
    alphabet = String.graphemes("0123456789: apm")
    inputs = @samples ++ generate(alphabet, 16)
    assert differences(inputs, &Time.extract_time/1, &old_extract_time/1) == []
  end
end
