defmodule DateTimeParser.Parser.Tokenizer do
  @moduledoc """
  This parser doesn't parse, instead it checks the string and assigns the appropriate parser during
  preflight. The appropriate parser is determined by whether there is a `"/"` present in the string
  and whether numeric dates are read month first: by the `:date_order` option if given, or else by
  the first of the `:locales`, as with US English. If both, it will assume the string is a US-formatted date or datetime, and therefore use the
  US-optimized tokenizer module (ie, `DateTimeParser.Parser.DateUS` or
  `DateTimeParser.Parser.DateTimeUS`) for them. Time will always be parsed with
  `DateTimeParser.Parser.Time`.
  """
  @behaviour DateTimeParser.Parser

  alias DateTimeParser.Parser

  @impl DateTimeParser.Parser
  def preflight(%{string: string, context: context} = parser) do
    us? = String.contains?(string, "/") and Parser.date_order(parser) == :mdy
    {:ok, %{parser | mod: get_token_parser(context, us?)}}
  end

  @impl DateTimeParser.Parser
  def parse(_parser) do
    raise DateTimeParser.ParseError, "Cannot parse with DateTimeParser.Parser.Tokenizer"
  end

  defp get_token_parser(:datetime, true), do: Parser.DateTimeUS
  defp get_token_parser(:datetime, false), do: Parser.DateTime
  defp get_token_parser(:date, true), do: Parser.DateUS
  defp get_token_parser(:date, false), do: Parser.Date
  defp get_token_parser(:time, _us?), do: Parser.Time
end
