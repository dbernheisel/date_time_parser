# Generated from lib/combinators.ex.exs, do not edit.
# Generated at 2026-12-04 16:13:26Z.

defmodule DateTimeParser.Combinators do
  @moduledoc false
  # credo:disable-for-this-file

  @months_map %{
    "january" => 1,
    "february" => 2,
    "march" => 3,
    "april" => 4,
    "may" => 5,
    "june" => 6,
    "july" => 7,
    "august" => 8,
    "september" => 9,
    "october" => 10,
    "november" => 11,
    "december" => 12,
    "jan" => 1,
    "feb" => 2,
    "mar" => 3,
    "apr" => 4,
    "jun" => 6,
    "jul" => 7,
    "aug" => 8,
    "sept" => 9,
    "sep" => 9,
    "oct" => 10,
    "nov" => 11,
    "dec" => 12
  }

  def to_integer(value) when is_binary(value), do: String.to_integer(value)
  def vocal_month_to_numeric_month(value), do: Map.get(@months_map, value)

  @doc """
  Parses the given `binary` as parse_datetime_us.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_datetime_us (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_datetime_us(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_datetime_us(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_datetime_us__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  def parse_datetime_us__0(rest, acc, stack, context, line, offset) do
    parse_datetime_us__4(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime_us__2(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__3(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_us__2(rest, [], stack, context, line, offset)
  end

  def parse_datetime_us__4(rest, acc, stack, context, line, offset) do
    case vocal_day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_us__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_us__3(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime_us__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__1(rest, acc, stack, context, line, offset) do
    parse_datetime_us__29(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime_us__7(rest, acc, stack, context, line, offset) do
    case us_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_us__8(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  def parse_datetime_us__8(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__9(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_us__7(rest, [], stack, context, line, offset)
  end

  def parse_datetime_us__10(rest, acc, stack, context, line, offset) do
    case us_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_us__11(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_us__9(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime_us__11(rest, acc, stack, context, line, offset) do
    parse_datetime_us__12(rest, [], [acc | stack], context, line, offset)
  end

  def parse_datetime_us__12(rest, acc, stack, context, line, offset) do
    parse_datetime_us__16(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime_us__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__13(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__15(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_us__14(rest, [], stack, context, line, offset)
  end

  def parse_datetime_us__16(<<"t", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_us__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime_us__16(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_us__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime_us__16(<<"+", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_us__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime_us__16(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_us__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime_us__16(rest, acc, stack, context, line, offset) do
    parse_datetime_us__15(rest, acc, stack, context, line, offset)
  end

  def parse_datetime_us__17(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__13(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__13(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    parse_datetime_us__18(rest, [] ++ acc, stack, context, line, offset)
  end

  def parse_datetime_us__18(rest, acc, stack, context, line, offset) do
    case time__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_us__19(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_us__9(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime_us__19(rest, acc, stack, context, line, offset) do
    parse_datetime_us__20(rest, [], [acc | stack], context, line, offset)
  end

  def parse_datetime_us__20(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_us__21(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime_us__20(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_us__21(rest, acc, stack, context, comb__line, comb__offset)
  end

  def parse_datetime_us__21(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    parse_datetime_us__22(rest, [] ++ acc, stack, context, line, offset)
  end

  def parse_datetime_us__22(rest, acc, stack, context, line, offset) do
    parse_datetime_us__26(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime_us__24(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__23(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__25(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_us__24(rest, [], stack, context, line, offset)
  end

  def parse_datetime_us__26(rest, acc, stack, context, line, offset) do
    case timezone__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_us__27(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_us__25(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime_us__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__23(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__23(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__28(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_us__10(rest, [], stack, context, line, offset)
  end

  def parse_datetime_us__29(rest, acc, stack, context, line, offset) do
    case vocal_month_day_time_year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_us__30(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_us__28(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime_us__30(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_us__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime_us__6(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  @doc """
  Parses the given `binary` as parse_datetime.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_datetime (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_datetime(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_datetime(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_datetime__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  def parse_datetime__0(rest, acc, stack, context, line, offset) do
    parse_datetime__4(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime__2(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__3(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime__2(rest, [], stack, context, line, offset)
  end

  def parse_datetime__4(rest, acc, stack, context, line, offset) do
    case vocal_day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime__3(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__1(rest, acc, stack, context, line, offset) do
    parse_datetime__33(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime__7(rest, acc, stack, context, line, offset) do
    case formal_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime__8(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  def parse_datetime__8(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__9(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime__7(rest, [], stack, context, line, offset)
  end

  def parse_datetime__10(rest, acc, stack, context, line, offset) do
    case formal_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime__11(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime__9(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime__11(rest, acc, stack, context, line, offset) do
    parse_datetime__12(rest, [], [acc | stack], context, line, offset)
  end

  def parse_datetime__12(rest, acc, stack, context, line, offset) do
    parse_datetime__16(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__13(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__15(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime__14(rest, [], stack, context, line, offset)
  end

  def parse_datetime__16(<<"t", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime__16(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime__16(<<"+", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime__16(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime__16(rest, acc, stack, context, line, offset) do
    parse_datetime__15(rest, acc, stack, context, line, offset)
  end

  def parse_datetime__17(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__13(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__13(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    parse_datetime__18(rest, [] ++ acc, stack, context, line, offset)
  end

  def parse_datetime__18(rest, acc, stack, context, line, offset) do
    parse_datetime__22(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime__20(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__19(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__21(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime__20(rest, [], stack, context, line, offset)
  end

  def parse_datetime__22(rest, acc, stack, context, line, offset) do
    case time__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime__23(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime__21(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime__23(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__19(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__19(rest, acc, stack, context, line, offset) do
    parse_datetime__24(rest, [], [acc | stack], context, line, offset)
  end

  def parse_datetime__24(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime__25(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  def parse_datetime__24(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime__25(rest, acc, stack, context, comb__line, comb__offset)
  end

  def parse_datetime__25(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    parse_datetime__26(rest, [] ++ acc, stack, context, line, offset)
  end

  def parse_datetime__26(rest, acc, stack, context, line, offset) do
    parse_datetime__30(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  def parse_datetime__28(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__27(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__29(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime__28(rest, [], stack, context, line, offset)
  end

  def parse_datetime__30(rest, acc, stack, context, line, offset) do
    case timezone__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime__31(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime__29(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime__31(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__27(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__32(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime__10(rest, [], stack, context, line, offset)
  end

  def parse_datetime__33(rest, acc, stack, context, line, offset) do
    case vocal_month_day_time_year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime__34(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime__32(rest, acc, stack, context, line, offset)
    end
  end

  def parse_datetime__34(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  def parse_datetime__6(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp vocal_month_day_time_year__0(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        vocal_month_day_time_year__1(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp vocal_month_day_time_year__1(
         <<" ", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    vocal_month_day_time_year__2(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_month_day_time_year__1(rest, _acc, _stack, context, line, offset) do
    {:error, "expected string \" \"", rest, context, line, offset}
  end

  defp vocal_month_day_time_year__2(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        vocal_month_day_time_year__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp vocal_month_day_time_year__3(
         <<" ", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    vocal_month_day_time_year__4(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_month_day_time_year__3(rest, _acc, _stack, context, line, offset) do
    {:error, "expected string \" \"", rest, context, line, offset}
  end

  defp vocal_month_day_time_year__4(rest, acc, stack, context, line, offset) do
    case time__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        vocal_month_day_time_year__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp vocal_month_day_time_year__5(rest, acc, stack, context, line, offset) do
    vocal_month_day_time_year__6(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_month_day_time_year__6(
         <<" ", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    vocal_month_day_time_year__7(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_month_day_time_year__6(
         <<rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    vocal_month_day_time_year__7(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp vocal_month_day_time_year__7(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    vocal_month_day_time_year__8(rest, [] ++ acc, stack, context, line, offset)
  end

  defp vocal_month_day_time_year__8(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        vocal_month_day_time_year__9(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp vocal_month_day_time_year__9(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  @doc """
  Parses the given `binary` as parse_date_us.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_date_us (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_date_us(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_date_us(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_date_us__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_date_us__0(rest, acc, stack, context, line, offset) do
    parse_date_us__4(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp parse_date_us__2(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_date_us__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_date_us__3(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_date_us__2(rest, [], stack, context, line, offset)
  end

  defp parse_date_us__4(rest, acc, stack, context, line, offset) do
    case vocal_day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_date_us__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_date_us__3(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_date_us__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_date_us__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_date_us__1(rest, acc, stack, context, line, offset) do
    case us_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_date_us__6(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_date_us__6(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  @doc """
  Parses the given `binary` as parse_date.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_date (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_date(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_date(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_date__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_date__0(rest, acc, stack, context, line, offset) do
    parse_date__4(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp parse_date__2(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_date__3(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_date__2(rest, [], stack, context, line, offset)
  end

  defp parse_date__4(rest, acc, stack, context, line, offset) do
    case vocal_day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_date__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_date__3(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_date__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_date__1(rest, acc, stack, context, line, offset) do
    case formal_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_date__6(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_date__6(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp vocal_day__0(rest, acc, stack, context, line, offset) do
    vocal_day__1(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_day__1(<<"wednesday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["wednesday"] ++ acc, stack, context, comb__line, comb__offset + 9)
  end

  defp vocal_day__1(<<"thursday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["thursday"] ++ acc, stack, context, comb__line, comb__offset + 8)
  end

  defp vocal_day__1(<<"saturday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["saturday"] ++ acc, stack, context, comb__line, comb__offset + 8)
  end

  defp vocal_day__1(<<"tuesday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["tuesday"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp vocal_day__1(<<"sunday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["sunday"] ++ acc, stack, context, comb__line, comb__offset + 6)
  end

  defp vocal_day__1(<<"monday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["monday"] ++ acc, stack, context, comb__line, comb__offset + 6)
  end

  defp vocal_day__1(<<"friday", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["friday"] ++ acc, stack, context, comb__line, comb__offset + 6)
  end

  defp vocal_day__1(<<"thurs", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["thurs"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp vocal_day__1(<<"weds", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["weds"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp vocal_day__1(<<"tues", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["tues"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp vocal_day__1(<<"thur", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["thur"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp vocal_day__1(<<"wed", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["wed"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(<<"tue", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["tue"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(<<"thu", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["thu"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(<<"sun", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["sun"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(<<"sat", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["sat"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(<<"mon", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["mon"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(<<"fri", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__2(rest, ["fri"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_day__1(rest, _acc, _stack, context, line, offset) do
    {:error, "expected vocal day spelled out", rest, context, line, offset}
  end

  defp vocal_day__2(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    vocal_day__3(
      rest,
      [
        vocal_day:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp vocal_day__3(rest, acc, stack, context, line, offset) do
    vocal_day__4(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_day__4(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__5(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_day__4(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__5(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp vocal_day__5(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    vocal_day__6(rest, [] ++ acc, stack, context, line, offset)
  end

  defp vocal_day__6(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp us_date__0(rest, acc, stack, context, line, offset) do
    us_date__111(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__2(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp us_date__3(rest, acc, stack, context, line, offset) do
    us_date__7(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__6(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__5(rest, [], stack, context, line, offset)
  end

  defp us_date__7(rest, acc, stack, context, line, offset) do
    us_date__8(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__8(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__8(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__8(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__8(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__8(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__8(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__6(rest, acc, stack, context, line, offset)
  end

  defp us_date__9(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__10(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__10(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__4(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__11(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp us_date__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__2(rest, [], stack, context, line, offset)
  end

  defp us_date__13(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__14(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__12(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__14(rest, acc, stack, context, line, offset) do
    us_date__18(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__16(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__15(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__17(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__16(rest, [], stack, context, line, offset)
  end

  defp us_date__18(rest, acc, stack, context, line, offset) do
    us_date__19(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__19(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__19(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__19(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__19(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__19(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__19(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__17(rest, acc, stack, context, line, offset)
  end

  defp us_date__20(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__21(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__21(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__15(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__15(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__22(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__12(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__22(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__23(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__13(rest, [], stack, context, line, offset)
  end

  defp us_date__24(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__25(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__23(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__25(rest, acc, stack, context, line, offset) do
    us_date__29(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__26(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__28(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__27(rest, [], stack, context, line, offset)
  end

  defp us_date__29(rest, acc, stack, context, line, offset) do
    us_date__30(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__30(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__30(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__30(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__30(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__30(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__30(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__28(rest, acc, stack, context, line, offset)
  end

  defp us_date__31(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__32(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__32(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__26(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__26(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__33(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__23(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__33(rest, acc, stack, context, line, offset) do
    us_date__37(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__35(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__34(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__36(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__35(rest, [], stack, context, line, offset)
  end

  defp us_date__37(rest, acc, stack, context, line, offset) do
    us_date__38(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__38(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__38(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__38(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__38(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__38(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__38(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__36(rest, acc, stack, context, line, offset)
  end

  defp us_date__39(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__40(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__40(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__34(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__34(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__41(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__23(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__41(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__42(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__24(rest, [], stack, context, line, offset)
  end

  defp us_date__43(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__44(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__42(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__44(rest, acc, stack, context, line, offset) do
    us_date__48(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__46(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__45(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__47(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__46(rest, [], stack, context, line, offset)
  end

  defp us_date__48(rest, acc, stack, context, line, offset) do
    us_date__49(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__49(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__50(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__49(<<", ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__50(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp us_date__49(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__47(rest, acc, stack, context, line, offset)
  end

  defp us_date__50(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__51(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__51(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__45(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__45(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__52(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__42(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__52(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__53(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__43(rest, [], stack, context, line, offset)
  end

  defp us_date__54(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__55(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__53(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__55(rest, acc, stack, context, line, offset) do
    us_date__59(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__57(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__56(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__58(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__57(rest, [], stack, context, line, offset)
  end

  defp us_date__59(rest, acc, stack, context, line, offset) do
    us_date__60(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__60(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__60(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__60(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__60(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__60(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__60(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__58(rest, acc, stack, context, line, offset)
  end

  defp us_date__61(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__62(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__62(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__56(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__56(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__63(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__53(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__63(rest, acc, stack, context, line, offset) do
    us_date__67(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__65(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__64(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__66(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__65(rest, [], stack, context, line, offset)
  end

  defp us_date__67(rest, acc, stack, context, line, offset) do
    us_date__68(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__68(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__68(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__68(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__68(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__68(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__68(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__66(rest, acc, stack, context, line, offset)
  end

  defp us_date__69(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__70(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__70(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__64(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__64(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__71(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__53(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__71(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__72(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__54(rest, [], stack, context, line, offset)
  end

  defp us_date__73(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__74(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__72(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__74(rest, acc, stack, context, line, offset) do
    us_date__78(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__76(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__75(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__77(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__76(rest, [], stack, context, line, offset)
  end

  defp us_date__78(rest, acc, stack, context, line, offset) do
    us_date__79(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__79(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__79(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__79(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__79(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__79(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__79(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__77(rest, acc, stack, context, line, offset)
  end

  defp us_date__80(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__81(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__81(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__75(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__75(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__82(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__72(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__82(rest, acc, stack, context, line, offset) do
    us_date__86(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__84(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__83(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__85(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__84(rest, [], stack, context, line, offset)
  end

  defp us_date__86(rest, acc, stack, context, line, offset) do
    us_date__87(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__87(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__87(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__87(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__87(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__87(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__87(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__85(rest, acc, stack, context, line, offset)
  end

  defp us_date__88(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__89(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__89(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__83(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__83(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__90(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__72(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__90(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__91(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__73(rest, [], stack, context, line, offset)
  end

  defp us_date__92(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__93(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__91(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__93(rest, acc, stack, context, line, offset) do
    us_date__97(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__95(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__94(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__96(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__95(rest, [], stack, context, line, offset)
  end

  defp us_date__97(rest, acc, stack, context, line, offset) do
    us_date__98(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__98(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__98(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__98(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__98(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__98(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__98(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__96(rest, acc, stack, context, line, offset)
  end

  defp us_date__99(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__100(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__100(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__94(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__94(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__101(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__91(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__101(rest, acc, stack, context, line, offset) do
    us_date__105(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__103(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__102(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__104(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__103(rest, [], stack, context, line, offset)
  end

  defp us_date__105(rest, acc, stack, context, line, offset) do
    us_date__106(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__106(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__107(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__106(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__107(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__106(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__107(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__106(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__107(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__106(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__107(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__106(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__104(rest, acc, stack, context, line, offset)
  end

  defp us_date__107(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__108(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__108(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__102(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__102(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__109(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__91(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__109(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__110(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__92(rest, [], stack, context, line, offset)
  end

  defp us_date__111(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__112(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__112(rest, acc, stack, context, line, offset) do
    us_date__116(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__114(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__113(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__115(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__114(rest, [], stack, context, line, offset)
  end

  defp us_date__116(rest, acc, stack, context, line, offset) do
    us_date__117(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__117(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__117(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__117(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__117(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__117(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__117(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__115(rest, acc, stack, context, line, offset)
  end

  defp us_date__118(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__119(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__119(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__113(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__113(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__120(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__120(rest, acc, stack, context, line, offset) do
    us_date__124(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__122(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__121(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__123(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__122(rest, [], stack, context, line, offset)
  end

  defp us_date__124(rest, acc, stack, context, line, offset) do
    us_date__125(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__125(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__126(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__125(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__126(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__125(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__126(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__125(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__126(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__125(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__126(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__125(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    us_date__123(rest, acc, stack, context, line, offset)
  end

  defp us_date__126(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__127(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__127(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__121(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__121(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__128(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__128(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp formal_date__0(rest, acc, stack, context, line, offset) do
    formal_date__107(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__2(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp formal_date__3(rest, acc, stack, context, line, offset) do
    formal_date__7(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__6(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__5(rest, [], stack, context, line, offset)
  end

  defp formal_date__7(rest, acc, stack, context, line, offset) do
    formal_date__8(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__8(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__8(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__8(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__8(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__8(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__9(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__8(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__6(rest, acc, stack, context, line, offset)
  end

  defp formal_date__9(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__10(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__10(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__4(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__11(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp formal_date__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__2(rest, [], stack, context, line, offset)
  end

  defp formal_date__13(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__14(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__12(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__14(rest, acc, stack, context, line, offset) do
    formal_date__18(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__16(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__15(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__17(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__16(rest, [], stack, context, line, offset)
  end

  defp formal_date__18(rest, acc, stack, context, line, offset) do
    formal_date__19(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__19(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__19(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__19(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__19(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__19(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__19(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__17(rest, acc, stack, context, line, offset)
  end

  defp formal_date__20(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__21(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__21(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__15(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__15(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__22(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__12(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__22(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__23(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__13(rest, [], stack, context, line, offset)
  end

  defp formal_date__24(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__25(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__23(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__25(rest, acc, stack, context, line, offset) do
    formal_date__29(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__26(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__28(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__27(rest, [], stack, context, line, offset)
  end

  defp formal_date__29(rest, acc, stack, context, line, offset) do
    formal_date__30(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__30(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__30(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__30(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__30(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__30(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__31(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__30(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__28(rest, acc, stack, context, line, offset)
  end

  defp formal_date__31(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__32(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__32(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__26(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__26(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__33(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__23(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__33(rest, acc, stack, context, line, offset) do
    formal_date__37(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__35(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__34(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__36(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__35(rest, [], stack, context, line, offset)
  end

  defp formal_date__37(rest, acc, stack, context, line, offset) do
    formal_date__38(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__38(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__38(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__38(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__38(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__38(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__38(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__36(rest, acc, stack, context, line, offset)
  end

  defp formal_date__39(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__40(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__40(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__34(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__34(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__41(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__23(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__41(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__42(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__24(rest, [], stack, context, line, offset)
  end

  defp formal_date__43(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__44(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__42(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__44(rest, acc, stack, context, line, offset) do
    formal_date__48(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__46(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__45(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__47(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__46(rest, [], stack, context, line, offset)
  end

  defp formal_date__48(rest, acc, stack, context, line, offset) do
    formal_date__49(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__49(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__50(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__49(<<", ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__50(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp formal_date__49(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__47(rest, acc, stack, context, line, offset)
  end

  defp formal_date__50(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__51(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__51(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__45(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__45(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__52(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__42(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__52(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__53(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__43(rest, [], stack, context, line, offset)
  end

  defp formal_date__54(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__55(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__53(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__55(rest, acc, stack, context, line, offset) do
    formal_date__59(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__57(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__56(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__58(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__57(rest, [], stack, context, line, offset)
  end

  defp formal_date__59(rest, acc, stack, context, line, offset) do
    formal_date__60(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__60(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__60(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__60(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__60(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__60(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__61(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__60(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__58(rest, acc, stack, context, line, offset)
  end

  defp formal_date__61(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__62(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__62(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__56(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__56(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__63(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__53(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__63(rest, acc, stack, context, line, offset) do
    formal_date__67(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__65(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__64(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__66(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__65(rest, [], stack, context, line, offset)
  end

  defp formal_date__67(rest, acc, stack, context, line, offset) do
    formal_date__68(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__68(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__68(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__68(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__68(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__68(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__69(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__68(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__66(rest, acc, stack, context, line, offset)
  end

  defp formal_date__69(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__70(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__70(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__64(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__64(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__71(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__53(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__71(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__72(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__54(rest, [], stack, context, line, offset)
  end

  defp formal_date__73(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__74(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__72(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__74(rest, acc, stack, context, line, offset) do
    formal_date__78(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__76(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__75(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__77(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__76(rest, [], stack, context, line, offset)
  end

  defp formal_date__78(rest, acc, stack, context, line, offset) do
    formal_date__79(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__79(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__79(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__79(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__79(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__79(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__80(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__79(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__77(rest, acc, stack, context, line, offset)
  end

  defp formal_date__80(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__81(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__81(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__75(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__75(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__82(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__72(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__82(rest, acc, stack, context, line, offset) do
    formal_date__86(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__84(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__83(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__85(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__84(rest, [], stack, context, line, offset)
  end

  defp formal_date__86(rest, acc, stack, context, line, offset) do
    formal_date__87(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__87(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__87(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__87(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__87(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__87(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__88(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__87(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__85(rest, acc, stack, context, line, offset)
  end

  defp formal_date__88(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__89(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__89(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__83(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__83(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__90(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__72(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__90(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__91(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__73(rest, [], stack, context, line, offset)
  end

  defp formal_date__92(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__93(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__91(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__93(rest, acc, stack, context, line, offset) do
    formal_date__97(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__95(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__94(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__96(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__95(rest, [], stack, context, line, offset)
  end

  defp formal_date__97(rest, acc, stack, context, line, offset) do
    formal_date__98(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__98(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__98(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__98(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__98(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__98(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__99(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__98(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__96(rest, acc, stack, context, line, offset)
  end

  defp formal_date__99(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__100(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__100(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__94(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__94(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__101(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__91(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__101(rest, acc, stack, context, line, offset) do
    formal_date__102(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__102(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__103(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__102(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__103(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__102(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__103(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__102(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__103(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__102(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__103(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__102(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__91(rest, acc, stack, context, line, offset)
  end

  defp formal_date__103(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__104(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__104(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__105(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__91(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__105(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__106(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__92(rest, [], stack, context, line, offset)
  end

  defp formal_date__107(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__108(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__106(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__108(rest, acc, stack, context, line, offset) do
    formal_date__112(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__110(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__109(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__111(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__110(rest, [], stack, context, line, offset)
  end

  defp formal_date__112(rest, acc, stack, context, line, offset) do
    formal_date__113(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__113(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__114(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__113(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__114(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__113(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__114(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__113(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__114(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__113(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__114(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__113(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__111(rest, acc, stack, context, line, offset)
  end

  defp formal_date__114(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__115(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__115(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__109(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__109(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__116(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__106(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__116(rest, acc, stack, context, line, offset) do
    formal_date__120(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__118(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__117(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__119(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__118(rest, [], stack, context, line, offset)
  end

  defp formal_date__120(rest, acc, stack, context, line, offset) do
    formal_date__121(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__121(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__122(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__121(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__122(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__121(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__122(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__121(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__122(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__121(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__122(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__121(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__119(rest, acc, stack, context, line, offset)
  end

  defp formal_date__122(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__123(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__123(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__117(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__117(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__124(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__106(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__124(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp month__0(rest, acc, stack, context, line, offset) do
    month__5(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp month__2(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} -> month__3(rest, acc, stack, context, line, offset)
      {:error, _, _, _, _, _} = error -> error
    end
  end

  defp month__3(rest, acc, [_, previous_acc | stack], context, line, offset) do
    month__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp month__4(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    month__2(rest, [], stack, context, line, offset)
  end

  defp month__5(rest, acc, stack, context, line, offset) do
    month__6(rest, [], [acc | stack], context, line, offset)
  end

  defp month__6(rest, acc, stack, context, line, offset) do
    month__7(rest, [], [acc | stack], context, line, offset)
  end

  defp month__7(rest, acc, stack, context, line, offset) do
    month__13(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp month__9(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__10(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp month__9(rest, _acc, stack, context, line, offset) do
    [_, _, _, acc | stack] = stack
    month__4(rest, acc, stack, context, line, offset)
  end

  defp month__10(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 >= 48 and x0 <= 57 do
    [_, _, _, acc | stack] = stack
    month__4(rest, acc, stack, context, line, offset)
  end

  defp month__10(rest, acc, stack, context, line, offset) do
    month__11(rest, acc, stack, context, line, offset)
  end

  defp month__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    month__8(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp month__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    month__9(rest, [], stack, context, line, offset)
  end

  defp month__13(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    month__14(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp month__13(rest, acc, stack, context, line, offset) do
    month__12(rest, acc, stack, context, line, offset)
  end

  defp month__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    month__8(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp month__8(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    month__15(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp month__15(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    month__16(
      rest,
      [
        month:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp month__16(rest, acc, [_, previous_acc | stack], context, line, offset) do
    month__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp month__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp day__0(rest, acc, stack, context, line, offset) do
    day__1(rest, [], [acc | stack], context, line, offset)
  end

  defp day__1(rest, acc, stack, context, line, offset) do
    day__2(rest, [], [acc | stack], context, line, offset)
  end

  defp day__2(rest, acc, stack, context, line, offset) do
    day__8(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp day__4(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__5(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp day__4(rest, _acc, _stack, context, line, offset) do
    {:error, "expected numeric day from 01-31", rest, context, line, offset}
  end

  defp day__5(<<x0, _::binary>> = rest, _acc, _stack, context, line, offset)
       when x0 >= 48 and x0 <= 57 do
    {:error, "did not expect numeric day from 01-31", rest, context, line, offset}
  end

  defp day__5(rest, acc, stack, context, line, offset) do
    day__6(rest, acc, stack, context, line, offset)
  end

  defp day__6(rest, acc, [_, previous_acc | stack], context, line, offset) do
    day__3(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp day__7(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    day__4(rest, [], stack, context, line, offset)
  end

  defp day__8(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["13"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["14"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"15", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["15"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"16", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["16"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"17", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["17"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"18", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["18"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"19", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["19"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"20", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["20"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"21", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["21"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"22", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["22"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"23", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["23"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"24", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["24"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"25", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["25"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"26", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["26"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"27", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["27"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"28", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["28"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"29", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["29"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"30", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["30"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(<<"31", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__9(rest, ["31"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__8(rest, acc, stack, context, line, offset) do
    day__7(rest, acc, stack, context, line, offset)
  end

  defp day__9(rest, acc, [_, previous_acc | stack], context, line, offset) do
    day__3(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp day__3(rest, acc, stack, context, line, offset) do
    day__13(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp day__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    day__10(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp day__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    day__11(rest, [], stack, context, line, offset)
  end

  defp day__13(rest, acc, stack, context, line, offset) do
    day__14(rest, [], [acc | stack], context, line, offset)
  end

  defp day__14(<<"st", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__15(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__14(<<"nd", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__15(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__14(<<"rd", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__15(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__14(<<"th", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    day__15(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp day__14(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    day__12(rest, acc, stack, context, line, offset)
  end

  defp day__15(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    day__16(rest, [] ++ acc, stack, context, line, offset)
  end

  defp day__16(rest, acc, [_, previous_acc | stack], context, line, offset) do
    day__10(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp day__10(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    day__17(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp day__17(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    day__18(
      rest,
      [
        day:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp day__18(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp vocal_month__0(rest, acc, stack, context, line, offset) do
    vocal_month__1(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_month__1(rest, acc, stack, context, line, offset) do
    vocal_month__2(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_month__2(
         <<"september", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    vocal_month__3(rest, ["september"] ++ acc, stack, context, comb__line, comb__offset + 9)
  end

  defp vocal_month__2(<<"november", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["november"] ++ acc, stack, context, comb__line, comb__offset + 8)
  end

  defp vocal_month__2(<<"february", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["february"] ++ acc, stack, context, comb__line, comb__offset + 8)
  end

  defp vocal_month__2(<<"december", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["december"] ++ acc, stack, context, comb__line, comb__offset + 8)
  end

  defp vocal_month__2(<<"october", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["october"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp vocal_month__2(<<"january", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["january"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp vocal_month__2(<<"august", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["august"] ++ acc, stack, context, comb__line, comb__offset + 6)
  end

  defp vocal_month__2(<<"march", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["march"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp vocal_month__2(<<"april", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["april"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp vocal_month__2(<<"sept", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["sept"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp vocal_month__2(<<"june", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["june"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp vocal_month__2(<<"july", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["july"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp vocal_month__2(<<"sep", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["sep"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"oct", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["oct"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"nov", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["nov"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"may", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["may"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"mar", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["mar"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"jun", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["jun"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"jul", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["jul"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"jan", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["jan"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"feb", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["feb"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"dec", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["dec"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"aug", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["aug"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(<<"apr", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__3(rest, ["apr"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp vocal_month__2(rest, _acc, _stack, context, line, offset) do
    {:error, "expected word month either fully spelled or 3-letter abbreviation", rest, context,
     line, offset}
  end

  defp vocal_month__3(rest, acc, stack, context, line, offset) do
    vocal_month__4(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_month__4(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__5(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_month__4(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_month__5(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp vocal_month__5(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    vocal_month__6(rest, [] ++ acc, stack, context, line, offset)
  end

  defp vocal_month__6(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    vocal_month__7(
      rest,
      Enum.map(user_acc, fn var -> vocal_month_to_numeric_month(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp vocal_month__7(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    vocal_month__8(
      rest,
      [
        month:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp vocal_month__8(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp year__0(rest, acc, stack, context, line, offset) do
    year__1(rest, [], [acc | stack], context, line, offset)
  end

  defp year__1(<<x0, x1, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 and (x1 >= 48 and x1 <= 57) do
    year__2(rest, [x1, x0] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp year__1(rest, _acc, _stack, context, line, offset) do
    {:error, "expected 2 or 4 digit year", rest, context, line, offset}
  end

  defp year__2(rest, acc, stack, context, line, offset) do
    year__4(rest, acc, [2 | stack], context, line, offset)
  end

  defp year__4(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    year__5(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp year__4(rest, acc, stack, context, line, offset) do
    year__3(rest, acc, stack, context, line, offset)
  end

  defp year__3(rest, acc, [_ | stack], context, line, offset) do
    year__6(rest, acc, stack, context, line, offset)
  end

  defp year__5(rest, acc, [1 | stack], context, line, offset) do
    year__6(rest, acc, stack, context, line, offset)
  end

  defp year__5(rest, acc, [count | stack], context, line, offset) do
    year__4(rest, acc, [count - 1 | stack], context, line, offset)
  end

  defp year__6(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    year__7(rest, [year: :lists.reverse(user_acc)] ++ acc, stack, context, line, offset)
  end

  defp year__7(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp year4__0(<<x0, x1, x2, x3, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 and (x1 >= 48 and x1 <= 57) and (x2 >= 48 and x2 <= 57) and
              (x3 >= 48 and x3 <= 57) do
    year4__1(rest, [year: [x0, x1, x2, x3]] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp year4__0(rest, _acc, _stack, context, line, offset) do
    {:error, "expected 4 digit year", rest, context, line, offset}
  end

  defp year4__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  @doc """
  Parses the given `binary` as parse_time.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_time (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_time(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_time(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_time__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_time__0(rest, acc, stack, context, line, offset) do
    case time__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_time__1(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_time__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp time__0(rest, acc, stack, context, line, offset) do
    time__18(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp time__2(rest, acc, stack, context, line, offset) do
    time__3(rest, [], [acc | stack], context, line, offset)
  end

  defp time__3(rest, acc, stack, context, line, offset) do
    time__4(rest, [], [acc | stack], context, line, offset)
  end

  defp time__4(<<"00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["00"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"23", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["23"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"22", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["22"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"21", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["21"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"20", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["20"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"19", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["19"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"18", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["18"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"17", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["17"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"16", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["16"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"15", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["15"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["14"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["13"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__4(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(<<"0", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__5(rest, ["0"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__4(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected numeric hour from 00-23 while processing numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\", followed by numeric second from 00-59, followed by string \".\" or nothing, followed by numeric subsecond up to 24 digits or nothing or numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\"",
     rest, context, line, offset}
  end

  defp time__5(<<x0, _::binary>> = rest, _acc, _stack, context, line, offset)
       when x0 >= 54 and x0 <= 57 do
    {:error,
     "did not expect numeric hour from 00-23 while processing numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\", followed by numeric second from 00-59, followed by string \".\" or nothing, followed by numeric subsecond up to 24 digits or nothing or numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\"",
     rest, context, line, offset}
  end

  defp time__5(rest, acc, stack, context, line, offset) do
    time__6(rest, acc, stack, context, line, offset)
  end

  defp time__6(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__7(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__7(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__8(
      rest,
      [
        hour:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__8(<<":", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__9(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__8(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\", followed by numeric second from 00-59, followed by string \".\" or nothing, followed by numeric subsecond up to 24 digits or nothing or numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\"",
     rest, context, line, offset}
  end

  defp time__9(rest, acc, stack, context, line, offset) do
    time__10(rest, [], [acc | stack], context, line, offset)
  end

  defp time__10(rest, acc, stack, context, line, offset) do
    time__11(rest, [], [acc | stack], context, line, offset)
  end

  defp time__11(<<"00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["00"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"59", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["59"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"58", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["58"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"57", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["57"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"56", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["56"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"55", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["55"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"54", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["54"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"53", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["53"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"52", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["52"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"51", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["51"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"50", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["50"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"49", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["49"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"48", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["48"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"47", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["47"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"46", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["46"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"45", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["45"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"44", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["44"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"43", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["43"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"42", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["42"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"41", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["41"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"40", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["40"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"39", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["39"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"38", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["38"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"37", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["37"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"36", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["36"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"35", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["35"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"34", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["34"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"33", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["33"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"32", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["32"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"31", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["31"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"30", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["30"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"29", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["29"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"28", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["28"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"27", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["27"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"26", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["26"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"25", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["25"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"24", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["24"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"23", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["23"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"22", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["22"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"21", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["21"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"20", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["20"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"19", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["19"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"18", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["18"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"17", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["17"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"16", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["16"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"15", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["15"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["14"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["13"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__11(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(<<"0", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__12(rest, ["0"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__11(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected numeric minute from 00-59 while processing numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\", followed by numeric second from 00-59, followed by string \".\" or nothing, followed by numeric subsecond up to 24 digits or nothing or numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\"",
     rest, context, line, offset}
  end

  defp time__12(<<x0, _::binary>> = rest, _acc, _stack, context, line, offset)
       when x0 >= 54 and x0 <= 57 do
    {:error,
     "did not expect numeric minute from 00-59 while processing numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\", followed by numeric second from 00-59, followed by string \".\" or nothing, followed by numeric subsecond up to 24 digits or nothing or numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\"",
     rest, context, line, offset}
  end

  defp time__12(rest, acc, stack, context, line, offset) do
    time__13(rest, acc, stack, context, line, offset)
  end

  defp time__13(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__14(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__14(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__15(
      rest,
      [
        minute:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__15(<<":", _::binary>> = rest, _acc, _stack, context, line, offset) do
    {:error,
     "did not expect numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\", followed by numeric second from 00-59, followed by string \".\" or nothing, followed by numeric subsecond up to 24 digits or nothing or numeric hour from 00-23, followed by string \":\", followed by numeric minute from 00-59, followed by string \":\"",
     rest, context, line, offset}
  end

  defp time__15(rest, acc, stack, context, line, offset) do
    time__16(rest, acc, stack, context, line, offset)
  end

  defp time__16(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__17(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    time__2(rest, [], stack, context, line, offset)
  end

  defp time__18(rest, acc, stack, context, line, offset) do
    time__19(rest, [], [acc | stack], context, line, offset)
  end

  defp time__19(rest, acc, stack, context, line, offset) do
    time__20(rest, [], [acc | stack], context, line, offset)
  end

  defp time__20(<<"00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["00"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"23", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["23"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"22", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["22"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"21", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["21"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"20", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["20"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"19", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["19"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"18", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["18"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"17", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["17"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"16", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["16"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"15", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["15"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["14"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["13"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__20(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(<<"0", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__21(rest, ["0"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__20(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__21(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 >= 54 and x0 <= 57 do
    [_, acc | stack] = stack
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__21(rest, acc, stack, context, line, offset) do
    time__22(rest, acc, stack, context, line, offset)
  end

  defp time__22(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__23(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__23(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__24(
      rest,
      [
        hour:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__24(<<":", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__25(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__24(rest, acc, stack, context, line, offset) do
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__25(rest, acc, stack, context, line, offset) do
    time__26(rest, [], [acc | stack], context, line, offset)
  end

  defp time__26(rest, acc, stack, context, line, offset) do
    time__27(rest, [], [acc | stack], context, line, offset)
  end

  defp time__27(<<"00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["00"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"59", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["59"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"58", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["58"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"57", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["57"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"56", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["56"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"55", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["55"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"54", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["54"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"53", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["53"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"52", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["52"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"51", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["51"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"50", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["50"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"49", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["49"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"48", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["48"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"47", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["47"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"46", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["46"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"45", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["45"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"44", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["44"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"43", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["43"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"42", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["42"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"41", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["41"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"40", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["40"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"39", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["39"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"38", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["38"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"37", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["37"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"36", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["36"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"35", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["35"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"34", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["34"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"33", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["33"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"32", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["32"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"31", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["31"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"30", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["30"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"29", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["29"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"28", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["28"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"27", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["27"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"26", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["26"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"25", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["25"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"24", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["24"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"23", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["23"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"22", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["22"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"21", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["21"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"20", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["20"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"19", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["19"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"18", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["18"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"17", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["17"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"16", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["16"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"15", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["15"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["14"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["13"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__27(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(<<"0", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__28(rest, ["0"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__27(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__28(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 >= 54 and x0 <= 57 do
    [_, acc | stack] = stack
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__28(rest, acc, stack, context, line, offset) do
    time__29(rest, acc, stack, context, line, offset)
  end

  defp time__29(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__30(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__30(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__31(
      rest,
      [
        minute:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__31(<<":", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__32(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__31(rest, acc, stack, context, line, offset) do
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__32(rest, acc, stack, context, line, offset) do
    time__33(rest, [], [acc | stack], context, line, offset)
  end

  defp time__33(rest, acc, stack, context, line, offset) do
    time__34(rest, [], [acc | stack], context, line, offset)
  end

  defp time__34(<<"00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["00"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["01"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["02"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["03"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["04"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["05"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["06"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["07"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["08"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["09"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"59", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["59"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"58", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["58"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"57", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["57"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"56", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["56"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"55", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["55"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"54", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["54"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"53", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["53"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"52", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["52"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"51", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["51"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"50", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["50"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"49", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["49"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"48", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["48"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"47", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["47"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"46", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["46"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"45", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["45"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"44", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["44"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"43", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["43"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"42", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["42"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"41", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["41"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"40", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["40"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"39", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["39"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"38", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["38"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"37", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["37"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"36", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["36"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"35", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["35"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"34", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["34"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"33", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["33"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"32", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["32"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"31", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["31"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"30", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["30"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"29", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["29"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"28", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["28"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"27", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["27"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"26", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["26"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"25", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["25"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"24", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["24"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"23", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["23"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"22", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["22"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"21", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["21"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"20", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["20"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"19", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["19"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"18", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["18"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"17", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["17"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"16", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["16"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"15", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["15"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["14"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["13"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["12"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["11"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["10"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__34(<<"9", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["9"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"8", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["8"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"7", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["7"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"6", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["6"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"5", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["5"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"4", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["4"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"3", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["3"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"2", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["2"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"1", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["1"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(<<"0", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__35(rest, ["0"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__34(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__35(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 >= 54 and x0 <= 57 do
    [_, acc | stack] = stack
    time__17(rest, acc, stack, context, line, offset)
  end

  defp time__35(rest, acc, stack, context, line, offset) do
    time__36(rest, acc, stack, context, line, offset)
  end

  defp time__36(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__37(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__37(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__38(
      rest,
      [
        second:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__38(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__39(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__38(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__39(rest, [] ++ acc, stack, context, comb__line, comb__offset)
  end

  defp time__39(rest, acc, stack, context, line, offset) do
    time__43(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp time__41(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__40(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__42(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    time__41(rest, [], stack, context, line, offset)
  end

  defp time__43(rest, acc, stack, context, line, offset) do
    time__44(rest, [], [acc | stack], context, line, offset)
  end

  defp time__44(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    time__45(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__44(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    time__42(rest, acc, stack, context, line, offset)
  end

  defp time__45(rest, acc, stack, context, line, offset) do
    time__47(rest, acc, [23 | stack], context, line, offset)
  end

  defp time__47(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    time__48(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__47(rest, acc, stack, context, line, offset) do
    time__46(rest, acc, stack, context, line, offset)
  end

  defp time__46(rest, acc, [_ | stack], context, line, offset) do
    time__49(rest, acc, stack, context, line, offset)
  end

  defp time__48(rest, acc, [1 | stack], context, line, offset) do
    time__49(rest, acc, stack, context, line, offset)
  end

  defp time__48(rest, acc, [count | stack], context, line, offset) do
    time__47(rest, acc, [count - 1 | stack], context, line, offset)
  end

  defp time__49(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    time__50(rest, [microsecond: :lists.reverse(user_acc)] ++ acc, stack, context, line, offset)
  end

  defp time__50(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__40(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__40(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__1(rest, acc, stack, context, line, offset) do
    time__51(rest, [], [acc | stack], context, line, offset)
  end

  defp time__51(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__52(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__51(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__52(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp time__52(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    time__53(rest, [] ++ acc, stack, context, line, offset)
  end

  defp time__53(rest, acc, stack, context, line, offset) do
    time__57(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp time__55(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__54(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__56(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    time__55(rest, [], stack, context, line, offset)
  end

  defp time__57(rest, acc, stack, context, line, offset) do
    time__58(rest, [], [acc | stack], context, line, offset)
  end

  defp time__58(<<"am", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["am"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__58(<<"a.m", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["a.m"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp time__58(<<"a.m.", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["a.m."] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp time__58(<<"a_m", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["a_m"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp time__58(<<"pm", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["pm"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp time__58(<<"p.m", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["p.m"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp time__58(<<"p.m.", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["p.m."] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp time__58(<<"p_m", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["p_m"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp time__58(<<"a", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["a"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__58(<<"p", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    time__59(rest, ["p"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp time__58(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    time__56(rest, acc, stack, context, line, offset)
  end

  defp time__59(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 === 49 or x0 === 48 or x0 === 115 or x0 === 109 or x0 === 105 or x0 === 101 or
              x0 === 97 or
              x0 === 107 or x0 === 122 or x0 === 100 or x0 === 104 or x0 === 119 or x0 === 99 or
              x0 === 116 or
              x0 === 112 do
    [acc | stack] = stack
    time__56(rest, acc, stack, context, line, offset)
  end

  defp time__59(rest, acc, stack, context, line, offset) do
    time__60(rest, acc, stack, context, line, offset)
  end

  defp time__60(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__61(
      rest,
      [
        am_pm:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp time__61(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__54(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__54(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp timezone__0(rest, acc, stack, context, line, offset) do
    timezone__30(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp timezone__2(rest, acc, stack, context, line, offset) do
    timezone__3(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__3(<<"+1245/+1345", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+1245/+1345"] ++ acc, stack, context, comb__line, comb__offset + 11)
  end

  defp timezone__3(<<"+0845/+0945", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+0845/+0945"] ++ acc, stack, context, comb__line, comb__offset + 11)
  end

  defp timezone__3(<<"+0330/+0430", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+0330/+0430"] ++ acc, stack, context, comb__line, comb__offset + 11)
  end

  defp timezone__3(<<"-10/-0930", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-10/-0930"] ++ acc, stack, context, comb__line, comb__offset + 9)
  end

  defp timezone__3(<<"+1030/+11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+1030/+11"] ++ acc, stack, context, comb__line, comb__offset + 9)
  end

  defp timezone__3(<<"ist/gmt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ist/gmt"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"gmt/bst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["gmt/bst"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"-06/-05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-06/-05"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"-05/-04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-05/-04"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"-04/-03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-04/-03"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"-03/-02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-03/-02"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"-01/+00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-01/+00"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+13/+14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+13/+14"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+12/+13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+12/+13"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+11/+12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+11/+12"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+08/+09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+08/+09"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+07/+08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+07/+08"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+06/+07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+06/+07"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+04/+05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+04/+05"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+03/+04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+03/+04"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"+01/+00", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+01/+00"] ++ acc, stack, context, comb__line, comb__offset + 7)
  end

  defp timezone__3(<<"-0930", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-0930"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp timezone__3(<<"-0530", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-0530"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp timezone__3(<<"+0630", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+0630"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp timezone__3(<<"+0545", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+0545"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp timezone__3(<<"+0530", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+0530"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp timezone__3(<<"+0430", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+0430"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp timezone__3(<<"wita", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["wita"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"west", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["west"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"sast", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["sast"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"pkst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["pkst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"nzst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["nzst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"nzdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["nzdt"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"mest", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["mest"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"iddt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["iddt"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"hkst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["hkst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"eest", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["eest"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"chst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["chst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"cest", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cest"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"awst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["awst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"awdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["awdt"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"akst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["akst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"akdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["akdt"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"aest", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["aest"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"aedt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["aedt"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"acst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["acst"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"acdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["acdt"] ++ acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__3(<<"wit", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["wit"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"wib", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["wib"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"wat", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["wat"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"utc", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["utc"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"sst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["sst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"pwt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["pwt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"pst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["pst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"ppt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ppt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"pdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["pdt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"nst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["nst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"ndt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ndt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"mwt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["mwt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"mst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["mst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"msk", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["msk"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"mpt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["mpt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"mdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["mdt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"kst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["kst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"kdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["kdt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"jst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["jst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"jdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["jdt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"ist", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ist"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"idt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["idt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"hst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["hst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"hdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["hdt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"gmt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["gmt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"ewt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ewt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"est", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["est"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"ept", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ept"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"eet", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["eet"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"edt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["edt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"eat", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["eat"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"cwt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cwt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"cst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"cpt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cpt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"cet", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cet"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"cdt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cdt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"cat", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["cat"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"ast", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["ast"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"adt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["adt"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-12"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-11"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-10"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-09"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-08"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-07"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-06"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-05"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-04"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-03"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-02"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"-01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-01"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+14", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+14"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+13", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+13"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+12", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+12"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+11", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+11"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+10", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+10"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+09", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+09"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+08", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+08"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+07", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+07"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+06", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+06"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+05", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+05"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+04", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+04"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+03", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+03"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+02", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+02"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"+01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["+01"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected timezone abbreviation while processing timezone with offset, followed by offset with +/- and 4 digits or timezone with offset or offset with +/- and 4 digits or timezone abbreviation",
     rest, context, line, offset}
  end

  defp timezone__4(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    timezone__5(
      rest,
      [
        zone_abbr:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp timezone__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    timezone__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp timezone__6(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    timezone__2(rest, [], stack, context, line, offset)
  end

  defp timezone__7(rest, acc, stack, context, line, offset) do
    timezone__8(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__8(<<"+", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__9(rest, ["+"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__8(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__9(rest, ["-"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__8(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    timezone__6(rest, acc, stack, context, line, offset)
  end

  defp timezone__9(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    timezone__10(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__9(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    timezone__6(rest, acc, stack, context, line, offset)
  end

  defp timezone__10(rest, acc, stack, context, line, offset) do
    timezone__12(rest, acc, [1 | stack], context, line, offset)
  end

  defp timezone__12(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    timezone__13(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__12(rest, acc, stack, context, line, offset) do
    timezone__11(rest, acc, stack, context, line, offset)
  end

  defp timezone__11(rest, acc, [_ | stack], context, line, offset) do
    timezone__14(rest, acc, stack, context, line, offset)
  end

  defp timezone__13(rest, acc, [1 | stack], context, line, offset) do
    timezone__14(rest, acc, stack, context, line, offset)
  end

  defp timezone__13(rest, acc, [count | stack], context, line, offset) do
    timezone__12(rest, acc, [count - 1 | stack], context, line, offset)
  end

  defp timezone__14(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 === 47 do
    [acc | stack] = stack
    timezone__6(rest, acc, stack, context, line, offset)
  end

  defp timezone__14(rest, acc, stack, context, line, offset) do
    timezone__15(rest, acc, stack, context, line, offset)
  end

  defp timezone__15(rest, acc, stack, context, line, offset) do
    timezone__16(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__16(<<":", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__16(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__17(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp timezone__17(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    timezone__18(rest, [] ++ acc, stack, context, line, offset)
  end

  defp timezone__18(<<x0, x1, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 and (x1 >= 48 and x1 <= 57) do
    timezone__19(rest, [x1, x0] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp timezone__18(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__19(rest, [] ++ acc, stack, context, comb__line, comb__offset)
  end

  defp timezone__19(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    timezone__20(
      rest,
      [utc_offset: :lists.reverse(user_acc)] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp timezone__20(rest, acc, [_, previous_acc | stack], context, line, offset) do
    timezone__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp timezone__21(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    timezone__7(rest, [], stack, context, line, offset)
  end

  defp timezone__22(rest, acc, stack, context, line, offset) do
    timezone__23(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__23(rest, acc, stack, context, line, offset) do
    timezone__24(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__24(<<"utc", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__25(rest, acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__24(<<"gmt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__25(rest, acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__24(<<"zulu", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__25(rest, acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__24(<<"z", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__25(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__24(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    timezone__21(rest, acc, stack, context, line, offset)
  end

  defp timezone__25(<<""::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__26("", acc, stack, context, comb__line, comb__offset)
  end

  defp timezone__25(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    timezone__21(rest, acc, stack, context, line, offset)
  end

  defp timezone__26(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    timezone__27(rest, ["UTC"] ++ acc, stack, context, line, offset)
  end

  defp timezone__27(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    timezone__28(
      rest,
      [
        zone_abbr:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp timezone__28(rest, acc, [_, previous_acc | stack], context, line, offset) do
    timezone__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp timezone__29(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    timezone__22(rest, [], stack, context, line, offset)
  end

  defp timezone__30(rest, acc, stack, context, line, offset) do
    timezone__31(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__31(rest, acc, stack, context, line, offset) do
    timezone__32(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__32(<<"utc", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__33(rest, acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__32(<<"gmt", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__33(rest, acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__32(<<"zulu", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__33(rest, acc, stack, context, comb__line, comb__offset + 4)
  end

  defp timezone__32(<<"z", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__33(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__32(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    timezone__29(rest, acc, stack, context, line, offset)
  end

  defp timezone__33(<<""::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__34("", acc, stack, context, comb__line, comb__offset)
  end

  defp timezone__33(rest, _acc, stack, context, line, offset) do
    [_, acc | stack] = stack
    timezone__29(rest, acc, stack, context, line, offset)
  end

  defp timezone__34(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    timezone__35(rest, ["UTC"] ++ acc, stack, context, line, offset)
  end

  defp timezone__35(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    timezone__36(
      rest,
      [
        zone_abbr:
          case :lists.reverse(user_acc) do
            [one] -> one
            many -> raise "unwrap_and_tag/3 expected a single token, got: #{inspect(many)}"
          end
      ] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp timezone__36(rest, acc, stack, context, line, offset) do
    timezone__37(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__37(<<"+", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__38(rest, ["+"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__37(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__38(rest, ["-"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__37(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    timezone__29(rest, acc, stack, context, line, offset)
  end

  defp timezone__38(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    timezone__39(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__38(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    timezone__29(rest, acc, stack, context, line, offset)
  end

  defp timezone__39(rest, acc, stack, context, line, offset) do
    timezone__41(rest, acc, [1 | stack], context, line, offset)
  end

  defp timezone__41(<<x0, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 do
    timezone__42(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__41(rest, acc, stack, context, line, offset) do
    timezone__40(rest, acc, stack, context, line, offset)
  end

  defp timezone__40(rest, acc, [_ | stack], context, line, offset) do
    timezone__43(rest, acc, stack, context, line, offset)
  end

  defp timezone__42(rest, acc, [1 | stack], context, line, offset) do
    timezone__43(rest, acc, stack, context, line, offset)
  end

  defp timezone__42(rest, acc, [count | stack], context, line, offset) do
    timezone__41(rest, acc, [count - 1 | stack], context, line, offset)
  end

  defp timezone__43(<<x0, _::binary>> = rest, _acc, stack, context, line, offset)
       when x0 === 47 do
    [acc | stack] = stack
    timezone__29(rest, acc, stack, context, line, offset)
  end

  defp timezone__43(rest, acc, stack, context, line, offset) do
    timezone__44(rest, acc, stack, context, line, offset)
  end

  defp timezone__44(rest, acc, stack, context, line, offset) do
    timezone__45(rest, [], [acc | stack], context, line, offset)
  end

  defp timezone__45(<<":", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__46(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp timezone__45(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__46(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp timezone__46(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    timezone__47(rest, [] ++ acc, stack, context, line, offset)
  end

  defp timezone__47(<<x0, x1, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 >= 48 and x0 <= 57 and (x1 >= 48 and x1 <= 57) do
    timezone__48(rest, [x1, x0] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp timezone__47(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__48(rest, [] ++ acc, stack, context, comb__line, comb__offset)
  end

  defp timezone__48(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    timezone__49(
      rest,
      [utc_offset: :lists.reverse(user_acc)] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp timezone__49(rest, acc, [_, previous_acc | stack], context, line, offset) do
    timezone__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp timezone__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end
end
