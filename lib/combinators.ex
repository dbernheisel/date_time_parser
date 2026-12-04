# Generated from lib/combinators.ex.exs, do not edit.
# Generated at 2026-12-04 19:56:52Z.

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

  @doc """
  Parses the given `binary` as parse_datetime_dmy.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_datetime_dmy (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_datetime_dmy(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_datetime_dmy(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_datetime_dmy__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_datetime_dmy__0(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__4(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp parse_datetime_dmy__2(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__3(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_dmy__2(rest, [], stack, context, line, offset)
  end

  defp parse_datetime_dmy__4(rest, acc, stack, context, line, offset) do
    case vocal_day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_dmy__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_dmy__3(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_datetime_dmy__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__1(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__29(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp parse_datetime_dmy__7(rest, acc, stack, context, line, offset) do
    case dmy_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_dmy__8(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_datetime_dmy__8(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__9(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_dmy__7(rest, [], stack, context, line, offset)
  end

  defp parse_datetime_dmy__10(rest, acc, stack, context, line, offset) do
    case dmy_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_dmy__11(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_dmy__9(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_datetime_dmy__11(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__12(rest, [], [acc | stack], context, line, offset)
  end

  defp parse_datetime_dmy__12(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__16(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp parse_datetime_dmy__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__13(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__15(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_dmy__14(rest, [], stack, context, line, offset)
  end

  defp parse_datetime_dmy__16(
         <<"t", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    parse_datetime_dmy__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp parse_datetime_dmy__16(
         <<"-", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    parse_datetime_dmy__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp parse_datetime_dmy__16(
         <<"+", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    parse_datetime_dmy__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp parse_datetime_dmy__16(
         <<" ", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    parse_datetime_dmy__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp parse_datetime_dmy__16(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__15(rest, acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__17(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__13(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__13(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    parse_datetime_dmy__18(rest, [] ++ acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__18(rest, acc, stack, context, line, offset) do
    case time__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_dmy__19(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_dmy__9(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_datetime_dmy__19(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__20(rest, [], [acc | stack], context, line, offset)
  end

  defp parse_datetime_dmy__20(
         <<" ", rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       ) do
    parse_datetime_dmy__21(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp parse_datetime_dmy__20(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    parse_datetime_dmy__21(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp parse_datetime_dmy__21(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    parse_datetime_dmy__22(rest, [] ++ acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__22(rest, acc, stack, context, line, offset) do
    parse_datetime_dmy__26(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp parse_datetime_dmy__24(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__23(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__25(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_dmy__24(rest, [], stack, context, line, offset)
  end

  defp parse_datetime_dmy__26(rest, acc, stack, context, line, offset) do
    case timezone__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_dmy__27(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_dmy__25(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_datetime_dmy__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__23(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__23(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__28(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_datetime_dmy__10(rest, [], stack, context, line, offset)
  end

  defp parse_datetime_dmy__29(rest, acc, stack, context, line, offset) do
    case vocal_month_day_time_year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_datetime_dmy__30(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_datetime_dmy__28(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_datetime_dmy__30(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_datetime_dmy__6(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_datetime_dmy__6(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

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
  Parses the given `binary` as parse_date_dmy.

  Returns `{:ok, [token], rest, context, position, byte_offset}` or
  `{:error, reason, rest, context, line, byte_offset}` where `position`
  describes the location of the parse_date_dmy (start position) as `{line, offset_to_start_of_line}`.

  To column where the error occurred can be inferred from `byte_offset - offset_to_start_of_line`.

  ## Options

    * `:byte_offset` - the byte offset for the whole binary, defaults to 0
    * `:line` - the line and the byte offset into that line, defaults to `{1, byte_offset}`
    * `:context` - the initial context value. It will be converted to a map

  """
  @spec parse_date_dmy(binary, keyword) ::
          {:ok, [term], rest, context, line, byte_offset}
          | {:error, reason, rest, context, line, byte_offset}
        when line: {pos_integer, byte_offset},
             byte_offset: non_neg_integer,
             rest: binary,
             reason: String.t(),
             context: map
  def parse_date_dmy(binary, opts \\ []) when is_binary(binary) do
    context = Map.new(Keyword.get(opts, :context, []))
    byte_offset = Keyword.get(opts, :byte_offset, 0)

    line =
      case Keyword.get(opts, :line, 1) do
        {_, _} = line -> line
        line -> {line, byte_offset}
      end

    case parse_date_dmy__0(binary, [], [], context, line, byte_offset) do
      {:ok, acc, rest, context, line, offset} ->
        {:ok, :lists.reverse(acc), rest, context, line, offset}

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_date_dmy__0(rest, acc, stack, context, line, offset) do
    parse_date_dmy__4(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp parse_date_dmy__2(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_date_dmy__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_date_dmy__3(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    parse_date_dmy__2(rest, [], stack, context, line, offset)
  end

  defp parse_date_dmy__4(rest, acc, stack, context, line, offset) do
    case vocal_day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_date_dmy__5(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        parse_date_dmy__3(rest, acc, stack, context, line, offset)
    end
  end

  defp parse_date_dmy__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    parse_date_dmy__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp parse_date_dmy__1(rest, acc, stack, context, line, offset) do
    case dmy_date__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        parse_date_dmy__6(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp parse_date_dmy__6(rest, acc, _stack, context, line, offset) do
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

  defp vocal_day__1(rest, acc, stack, context, line, offset) do
    vocal_day__2(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_day__2(rest, acc, stack, context, line, offset) do
    case word__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        vocal_day__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp vocal_day__3(rest, acc, stack, context, line, offset) do
    vocal_day__4(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_day__4(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__5(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_day__4(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__5(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp vocal_day__5(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    vocal_day__6(rest, [] ++ acc, stack, context, line, offset)
  end

  defp vocal_day__6(rest, user_acc, [acc | stack], context, line, offset) do
    case (case day_word(rest, user_acc, context, line, offset) do
            {_, _, _} = res ->
              res

            {:error, reason} ->
              {:error, reason}
          end) do
      {rest, user_acc, context} when is_list(user_acc) ->
        vocal_day__7(rest, user_acc ++ acc, stack, context, line, offset)

      {:error, reason} ->
        {:error, reason, rest, context, line, offset}
    end
  end

  defp vocal_day__7(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    vocal_day__8(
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

  defp vocal_day__8(rest, acc, stack, context, line, offset) do
    vocal_day__9(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_day__9(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__10(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp vocal_day__9(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    vocal_day__10(rest, acc, stack, context, comb__line, comb__offset)
  end

  defp vocal_day__10(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    vocal_day__11(rest, [] ++ acc, stack, context, line, offset)
  end

  defp vocal_day__11(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp dmy_date__0(rest, acc, stack, context, line, offset) do
    dmy_date__281(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__2(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp dmy_date__3(rest, acc, stack, context, line, offset) do
    dmy_date__7(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__5(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__6(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__5(rest, [], stack, context, line, offset)
  end

  defp dmy_date__7(rest, acc, stack, context, line, offset) do
    dmy_date__8(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__8(rest, acc, stack, context, line, offset) do
    dmy_date__25(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__10(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__11(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__10(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__6(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__10(rest, [], stack, context, line, offset)
  end

  defp dmy_date__13(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__14(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__13(rest, acc, stack, context, line, offset) do
    dmy_date__12(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__15(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__13(rest, [], stack, context, line, offset)
  end

  defp dmy_date__16(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__16(rest, acc, stack, context, line, offset) do
    dmy_date__15(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__17(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__18(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__16(rest, [], stack, context, line, offset)
  end

  defp dmy_date__19(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__19(rest, acc, stack, context, line, offset) do
    dmy_date__18(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__20(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__21(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__19(rest, [], stack, context, line, offset)
  end

  defp dmy_date__22(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__23(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__22(rest, acc, stack, context, line, offset) do
    dmy_date__21(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__23(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__24(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__22(rest, [], stack, context, line, offset)
  end

  defp dmy_date__25(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__26(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__24(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__26(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__9(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__27(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__4(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__28(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp dmy_date__28(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__29(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__2(rest, [], stack, context, line, offset)
  end

  defp dmy_date__30(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__31(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__29(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__31(rest, acc, stack, context, line, offset) do
    dmy_date__35(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__33(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__32(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__34(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__33(rest, [], stack, context, line, offset)
  end

  defp dmy_date__35(rest, acc, stack, context, line, offset) do
    dmy_date__36(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__36(rest, acc, stack, context, line, offset) do
    dmy_date__53(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__38(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__38(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__34(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__39(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__40(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__38(rest, [], stack, context, line, offset)
  end

  defp dmy_date__41(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__42(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__41(rest, acc, stack, context, line, offset) do
    dmy_date__40(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__42(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__43(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__41(rest, [], stack, context, line, offset)
  end

  defp dmy_date__44(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__45(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__44(rest, acc, stack, context, line, offset) do
    dmy_date__43(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__45(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__46(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__44(rest, [], stack, context, line, offset)
  end

  defp dmy_date__47(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__48(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__47(rest, acc, stack, context, line, offset) do
    dmy_date__46(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__48(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__49(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__47(rest, [], stack, context, line, offset)
  end

  defp dmy_date__50(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__51(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__50(rest, acc, stack, context, line, offset) do
    dmy_date__49(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__51(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__52(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__50(rest, [], stack, context, line, offset)
  end

  defp dmy_date__53(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__54(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__52(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__54(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__37(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__55(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__55(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__32(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__32(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__56(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__29(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__56(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__57(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__30(rest, [], stack, context, line, offset)
  end

  defp dmy_date__58(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__59(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__59(rest, acc, stack, context, line, offset) do
    dmy_date__63(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__61(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__60(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__62(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__61(rest, [], stack, context, line, offset)
  end

  defp dmy_date__63(rest, acc, stack, context, line, offset) do
    dmy_date__64(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__64(rest, acc, stack, context, line, offset) do
    dmy_date__81(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__66(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__67(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__66(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__62(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__67(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__68(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__66(rest, [], stack, context, line, offset)
  end

  defp dmy_date__69(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__70(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__69(rest, acc, stack, context, line, offset) do
    dmy_date__68(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__70(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__71(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__69(rest, [], stack, context, line, offset)
  end

  defp dmy_date__72(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__73(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__72(rest, acc, stack, context, line, offset) do
    dmy_date__71(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__73(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__74(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__72(rest, [], stack, context, line, offset)
  end

  defp dmy_date__75(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__76(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__75(rest, acc, stack, context, line, offset) do
    dmy_date__74(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__76(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__77(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__75(rest, [], stack, context, line, offset)
  end

  defp dmy_date__78(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__79(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__78(rest, acc, stack, context, line, offset) do
    dmy_date__77(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__79(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__80(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__78(rest, [], stack, context, line, offset)
  end

  defp dmy_date__81(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__82(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__80(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__82(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__65(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__83(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__83(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__60(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__60(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__84(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__84(rest, acc, stack, context, line, offset) do
    dmy_date__88(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__86(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__85(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__87(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__86(rest, [], stack, context, line, offset)
  end

  defp dmy_date__88(rest, acc, stack, context, line, offset) do
    dmy_date__89(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__89(rest, acc, stack, context, line, offset) do
    dmy_date__106(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__91(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__92(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__91(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__87(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__92(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__93(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__91(rest, [], stack, context, line, offset)
  end

  defp dmy_date__94(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__95(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__94(rest, acc, stack, context, line, offset) do
    dmy_date__93(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__95(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__96(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__94(rest, [], stack, context, line, offset)
  end

  defp dmy_date__97(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__98(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__97(rest, acc, stack, context, line, offset) do
    dmy_date__96(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__98(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__99(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__97(rest, [], stack, context, line, offset)
  end

  defp dmy_date__100(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__101(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__100(rest, acc, stack, context, line, offset) do
    dmy_date__99(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__101(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__102(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__100(rest, [], stack, context, line, offset)
  end

  defp dmy_date__103(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__104(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__103(rest, acc, stack, context, line, offset) do
    dmy_date__102(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__104(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__105(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__103(rest, [], stack, context, line, offset)
  end

  defp dmy_date__106(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__107(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__105(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__107(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__90(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__108(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__108(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__85(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__85(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__109(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__109(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__110(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__58(rest, [], stack, context, line, offset)
  end

  defp dmy_date__111(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__112(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__112(rest, acc, stack, context, line, offset) do
    dmy_date__116(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__114(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__113(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__115(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__114(rest, [], stack, context, line, offset)
  end

  defp dmy_date__116(rest, acc, stack, context, line, offset) do
    dmy_date__117(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__117(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__117(<<", ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__118(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp dmy_date__117(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    dmy_date__115(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__118(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__119(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__119(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__113(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__113(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__120(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__120(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__121(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__111(rest, [], stack, context, line, offset)
  end

  defp dmy_date__122(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__123(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__123(rest, acc, stack, context, line, offset) do
    dmy_date__127(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__125(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__124(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__126(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__125(rest, [], stack, context, line, offset)
  end

  defp dmy_date__127(rest, acc, stack, context, line, offset) do
    dmy_date__128(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__128(rest, acc, stack, context, line, offset) do
    dmy_date__145(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__130(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__131(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__130(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__126(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__131(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__132(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__130(rest, [], stack, context, line, offset)
  end

  defp dmy_date__133(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__134(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__133(rest, acc, stack, context, line, offset) do
    dmy_date__132(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__134(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__135(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__133(rest, [], stack, context, line, offset)
  end

  defp dmy_date__136(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__137(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__136(rest, acc, stack, context, line, offset) do
    dmy_date__135(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__137(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__138(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__136(rest, [], stack, context, line, offset)
  end

  defp dmy_date__139(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__140(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__139(rest, acc, stack, context, line, offset) do
    dmy_date__138(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__140(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__141(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__139(rest, [], stack, context, line, offset)
  end

  defp dmy_date__142(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__143(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__142(rest, acc, stack, context, line, offset) do
    dmy_date__141(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__143(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__144(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__142(rest, [], stack, context, line, offset)
  end

  defp dmy_date__145(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__146(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__144(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__146(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__129(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__147(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__147(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__124(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__124(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__148(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__148(rest, acc, stack, context, line, offset) do
    dmy_date__152(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__150(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__149(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__151(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__150(rest, [], stack, context, line, offset)
  end

  defp dmy_date__152(rest, acc, stack, context, line, offset) do
    dmy_date__153(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__153(rest, acc, stack, context, line, offset) do
    dmy_date__170(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__155(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__156(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__155(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__151(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__156(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__157(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__155(rest, [], stack, context, line, offset)
  end

  defp dmy_date__158(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__159(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__158(rest, acc, stack, context, line, offset) do
    dmy_date__157(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__159(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__160(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__158(rest, [], stack, context, line, offset)
  end

  defp dmy_date__161(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__162(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__161(rest, acc, stack, context, line, offset) do
    dmy_date__160(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__162(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__163(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__161(rest, [], stack, context, line, offset)
  end

  defp dmy_date__164(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__165(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__164(rest, acc, stack, context, line, offset) do
    dmy_date__163(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__165(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__166(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__164(rest, [], stack, context, line, offset)
  end

  defp dmy_date__167(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__168(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__167(rest, acc, stack, context, line, offset) do
    dmy_date__166(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__168(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__169(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__167(rest, [], stack, context, line, offset)
  end

  defp dmy_date__170(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__171(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__169(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__171(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__154(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__172(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__172(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__149(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__149(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__173(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__173(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__174(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__122(rest, [], stack, context, line, offset)
  end

  defp dmy_date__175(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__176(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__176(rest, acc, stack, context, line, offset) do
    dmy_date__180(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__178(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__177(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__179(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__178(rest, [], stack, context, line, offset)
  end

  defp dmy_date__180(rest, acc, stack, context, line, offset) do
    dmy_date__181(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__181(rest, acc, stack, context, line, offset) do
    dmy_date__198(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__183(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__184(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__183(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__179(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__184(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__185(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__183(rest, [], stack, context, line, offset)
  end

  defp dmy_date__186(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__187(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__186(rest, acc, stack, context, line, offset) do
    dmy_date__185(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__187(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__188(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__186(rest, [], stack, context, line, offset)
  end

  defp dmy_date__189(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__190(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__189(rest, acc, stack, context, line, offset) do
    dmy_date__188(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__190(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__191(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__189(rest, [], stack, context, line, offset)
  end

  defp dmy_date__192(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__193(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__192(rest, acc, stack, context, line, offset) do
    dmy_date__191(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__193(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__194(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__192(rest, [], stack, context, line, offset)
  end

  defp dmy_date__195(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__196(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__195(rest, acc, stack, context, line, offset) do
    dmy_date__194(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__196(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__197(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__195(rest, [], stack, context, line, offset)
  end

  defp dmy_date__198(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__199(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__197(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__199(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__182(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__200(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__200(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__177(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__177(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__201(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__201(rest, acc, stack, context, line, offset) do
    dmy_date__205(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__203(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__202(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__204(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__203(rest, [], stack, context, line, offset)
  end

  defp dmy_date__205(rest, acc, stack, context, line, offset) do
    dmy_date__206(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__206(rest, acc, stack, context, line, offset) do
    dmy_date__223(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__208(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__209(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__208(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__204(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__209(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__210(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__208(rest, [], stack, context, line, offset)
  end

  defp dmy_date__211(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__212(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__211(rest, acc, stack, context, line, offset) do
    dmy_date__210(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__212(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__213(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__211(rest, [], stack, context, line, offset)
  end

  defp dmy_date__214(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__215(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__214(rest, acc, stack, context, line, offset) do
    dmy_date__213(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__215(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__216(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__214(rest, [], stack, context, line, offset)
  end

  defp dmy_date__217(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__218(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__217(rest, acc, stack, context, line, offset) do
    dmy_date__216(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__218(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__219(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__217(rest, [], stack, context, line, offset)
  end

  defp dmy_date__220(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__221(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__220(rest, acc, stack, context, line, offset) do
    dmy_date__219(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__221(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__222(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__220(rest, [], stack, context, line, offset)
  end

  defp dmy_date__223(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__224(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__222(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__224(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__207(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__225(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__225(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__202(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__202(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__226(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__226(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__227(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__175(rest, [], stack, context, line, offset)
  end

  defp dmy_date__228(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__229(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__229(rest, acc, stack, context, line, offset) do
    dmy_date__233(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__231(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__230(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__232(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__231(rest, [], stack, context, line, offset)
  end

  defp dmy_date__233(rest, acc, stack, context, line, offset) do
    dmy_date__234(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__234(rest, acc, stack, context, line, offset) do
    dmy_date__251(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__236(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__237(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__236(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__232(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__237(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__238(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__236(rest, [], stack, context, line, offset)
  end

  defp dmy_date__239(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__240(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__239(rest, acc, stack, context, line, offset) do
    dmy_date__238(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__240(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__241(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__239(rest, [], stack, context, line, offset)
  end

  defp dmy_date__242(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__243(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__242(rest, acc, stack, context, line, offset) do
    dmy_date__241(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__243(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__244(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__242(rest, [], stack, context, line, offset)
  end

  defp dmy_date__245(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__246(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__245(rest, acc, stack, context, line, offset) do
    dmy_date__244(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__246(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__247(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__245(rest, [], stack, context, line, offset)
  end

  defp dmy_date__248(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__249(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__248(rest, acc, stack, context, line, offset) do
    dmy_date__247(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__249(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__250(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__248(rest, [], stack, context, line, offset)
  end

  defp dmy_date__251(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__252(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__250(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__252(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__235(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__253(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__253(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__230(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__230(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__254(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__254(rest, acc, stack, context, line, offset) do
    dmy_date__258(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__256(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__255(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__257(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__256(rest, [], stack, context, line, offset)
  end

  defp dmy_date__258(rest, acc, stack, context, line, offset) do
    dmy_date__259(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__259(rest, acc, stack, context, line, offset) do
    dmy_date__276(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__261(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__262(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__261(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__257(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__262(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__263(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__261(rest, [], stack, context, line, offset)
  end

  defp dmy_date__264(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__265(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__264(rest, acc, stack, context, line, offset) do
    dmy_date__263(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__265(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__266(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__264(rest, [], stack, context, line, offset)
  end

  defp dmy_date__267(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__268(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__267(rest, acc, stack, context, line, offset) do
    dmy_date__266(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__268(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__269(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__267(rest, [], stack, context, line, offset)
  end

  defp dmy_date__270(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__271(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__270(rest, acc, stack, context, line, offset) do
    dmy_date__269(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__271(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__272(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__270(rest, [], stack, context, line, offset)
  end

  defp dmy_date__273(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__274(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__273(rest, acc, stack, context, line, offset) do
    dmy_date__272(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__274(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__275(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__273(rest, [], stack, context, line, offset)
  end

  defp dmy_date__276(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__277(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__275(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__277(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__260(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__278(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__278(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__255(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__255(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__279(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__279(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__280(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__228(rest, [], stack, context, line, offset)
  end

  defp dmy_date__281(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__282(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__280(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__282(rest, acc, stack, context, line, offset) do
    dmy_date__286(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__284(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__283(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__285(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__284(rest, [], stack, context, line, offset)
  end

  defp dmy_date__286(rest, acc, stack, context, line, offset) do
    dmy_date__287(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__287(rest, acc, stack, context, line, offset) do
    dmy_date__304(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__289(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__290(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__289(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__285(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__290(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__291(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__289(rest, [], stack, context, line, offset)
  end

  defp dmy_date__292(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__293(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__292(rest, acc, stack, context, line, offset) do
    dmy_date__291(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__293(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__294(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__292(rest, [], stack, context, line, offset)
  end

  defp dmy_date__295(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__296(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__295(rest, acc, stack, context, line, offset) do
    dmy_date__294(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__296(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__297(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__295(rest, [], stack, context, line, offset)
  end

  defp dmy_date__298(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__299(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__298(rest, acc, stack, context, line, offset) do
    dmy_date__297(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__299(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__300(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__298(rest, [], stack, context, line, offset)
  end

  defp dmy_date__301(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__302(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__301(rest, acc, stack, context, line, offset) do
    dmy_date__300(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__302(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__303(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__301(rest, [], stack, context, line, offset)
  end

  defp dmy_date__304(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__305(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__303(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__305(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__288(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__306(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__306(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__283(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__283(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__307(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__280(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__307(rest, acc, stack, context, line, offset) do
    dmy_date__311(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__309(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__308(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__310(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__309(rest, [], stack, context, line, offset)
  end

  defp dmy_date__311(rest, acc, stack, context, line, offset) do
    dmy_date__312(rest, [], [acc | stack], context, line, offset)
  end

  defp dmy_date__312(rest, acc, stack, context, line, offset) do
    dmy_date__329(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp dmy_date__314(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__315(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__314(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    dmy_date__310(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__315(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__316(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__314(rest, [], stack, context, line, offset)
  end

  defp dmy_date__317(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__318(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__317(rest, acc, stack, context, line, offset) do
    dmy_date__316(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__318(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__319(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__317(rest, [], stack, context, line, offset)
  end

  defp dmy_date__320(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__321(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__320(rest, acc, stack, context, line, offset) do
    dmy_date__319(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__321(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__322(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__320(rest, [], stack, context, line, offset)
  end

  defp dmy_date__323(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__324(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__323(rest, acc, stack, context, line, offset) do
    dmy_date__322(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__324(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__325(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__323(rest, [], stack, context, line, offset)
  end

  defp dmy_date__326(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    dmy_date__327(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp dmy_date__326(rest, acc, stack, context, line, offset) do
    dmy_date__325(rest, acc, stack, context, line, offset)
  end

  defp dmy_date__327(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__328(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    dmy_date__326(rest, [], stack, context, line, offset)
  end

  defp dmy_date__329(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__330(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__328(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__330(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__313(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    dmy_date__331(rest, [] ++ acc, stack, context, line, offset)
  end

  defp dmy_date__331(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__308(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__308(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        dmy_date__332(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        dmy_date__280(rest, acc, stack, context, line, offset)
    end
  end

  defp dmy_date__332(rest, acc, [_, previous_acc | stack], context, line, offset) do
    dmy_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp dmy_date__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp us_date__0(rest, acc, stack, context, line, offset) do
    us_date__281(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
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

  defp us_date__8(rest, acc, stack, context, line, offset) do
    us_date__25(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__10(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__11(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__10(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__6(rest, acc, stack, context, line, offset)
  end

  defp us_date__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__10(rest, [], stack, context, line, offset)
  end

  defp us_date__13(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__14(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__13(rest, acc, stack, context, line, offset) do
    us_date__12(rest, acc, stack, context, line, offset)
  end

  defp us_date__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__15(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__13(rest, [], stack, context, line, offset)
  end

  defp us_date__16(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__16(rest, acc, stack, context, line, offset) do
    us_date__15(rest, acc, stack, context, line, offset)
  end

  defp us_date__17(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__18(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__16(rest, [], stack, context, line, offset)
  end

  defp us_date__19(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__19(rest, acc, stack, context, line, offset) do
    us_date__18(rest, acc, stack, context, line, offset)
  end

  defp us_date__20(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__21(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__19(rest, [], stack, context, line, offset)
  end

  defp us_date__22(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__23(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__22(rest, acc, stack, context, line, offset) do
    us_date__21(rest, acc, stack, context, line, offset)
  end

  defp us_date__23(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__24(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__22(rest, [], stack, context, line, offset)
  end

  defp us_date__25(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__26(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__24(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__26(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__9(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__27(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__4(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__28(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp us_date__28(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__29(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__2(rest, [], stack, context, line, offset)
  end

  defp us_date__30(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__31(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__29(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__31(rest, acc, stack, context, line, offset) do
    us_date__35(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__33(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__32(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__34(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__33(rest, [], stack, context, line, offset)
  end

  defp us_date__35(rest, acc, stack, context, line, offset) do
    us_date__36(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__36(rest, acc, stack, context, line, offset) do
    us_date__53(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__38(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__38(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__34(rest, acc, stack, context, line, offset)
  end

  defp us_date__39(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__40(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__38(rest, [], stack, context, line, offset)
  end

  defp us_date__41(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__42(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__41(rest, acc, stack, context, line, offset) do
    us_date__40(rest, acc, stack, context, line, offset)
  end

  defp us_date__42(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__43(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__41(rest, [], stack, context, line, offset)
  end

  defp us_date__44(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__45(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__44(rest, acc, stack, context, line, offset) do
    us_date__43(rest, acc, stack, context, line, offset)
  end

  defp us_date__45(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__46(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__44(rest, [], stack, context, line, offset)
  end

  defp us_date__47(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__48(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__47(rest, acc, stack, context, line, offset) do
    us_date__46(rest, acc, stack, context, line, offset)
  end

  defp us_date__48(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__49(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__47(rest, [], stack, context, line, offset)
  end

  defp us_date__50(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__51(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__50(rest, acc, stack, context, line, offset) do
    us_date__49(rest, acc, stack, context, line, offset)
  end

  defp us_date__51(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__52(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__50(rest, [], stack, context, line, offset)
  end

  defp us_date__53(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__54(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__52(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__54(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__37(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__55(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__55(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__32(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__32(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__56(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__29(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__56(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__57(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__30(rest, [], stack, context, line, offset)
  end

  defp us_date__58(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__59(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__59(rest, acc, stack, context, line, offset) do
    us_date__63(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__61(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__60(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__62(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__61(rest, [], stack, context, line, offset)
  end

  defp us_date__63(rest, acc, stack, context, line, offset) do
    us_date__64(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__64(rest, acc, stack, context, line, offset) do
    us_date__81(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__66(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__67(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__66(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__62(rest, acc, stack, context, line, offset)
  end

  defp us_date__67(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__68(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__66(rest, [], stack, context, line, offset)
  end

  defp us_date__69(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__70(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__69(rest, acc, stack, context, line, offset) do
    us_date__68(rest, acc, stack, context, line, offset)
  end

  defp us_date__70(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__71(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__69(rest, [], stack, context, line, offset)
  end

  defp us_date__72(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__73(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__72(rest, acc, stack, context, line, offset) do
    us_date__71(rest, acc, stack, context, line, offset)
  end

  defp us_date__73(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__74(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__72(rest, [], stack, context, line, offset)
  end

  defp us_date__75(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__76(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__75(rest, acc, stack, context, line, offset) do
    us_date__74(rest, acc, stack, context, line, offset)
  end

  defp us_date__76(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__77(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__75(rest, [], stack, context, line, offset)
  end

  defp us_date__78(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__79(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__78(rest, acc, stack, context, line, offset) do
    us_date__77(rest, acc, stack, context, line, offset)
  end

  defp us_date__79(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__80(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__78(rest, [], stack, context, line, offset)
  end

  defp us_date__81(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__82(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__80(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__82(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__65(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__83(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__83(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__60(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__60(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__84(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__84(rest, acc, stack, context, line, offset) do
    us_date__88(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__86(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__85(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__87(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__86(rest, [], stack, context, line, offset)
  end

  defp us_date__88(rest, acc, stack, context, line, offset) do
    us_date__89(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__89(rest, acc, stack, context, line, offset) do
    us_date__106(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__91(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__92(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__91(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__87(rest, acc, stack, context, line, offset)
  end

  defp us_date__92(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__93(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__91(rest, [], stack, context, line, offset)
  end

  defp us_date__94(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__95(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__94(rest, acc, stack, context, line, offset) do
    us_date__93(rest, acc, stack, context, line, offset)
  end

  defp us_date__95(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__96(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__94(rest, [], stack, context, line, offset)
  end

  defp us_date__97(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__98(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__97(rest, acc, stack, context, line, offset) do
    us_date__96(rest, acc, stack, context, line, offset)
  end

  defp us_date__98(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__99(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__97(rest, [], stack, context, line, offset)
  end

  defp us_date__100(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__101(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__100(rest, acc, stack, context, line, offset) do
    us_date__99(rest, acc, stack, context, line, offset)
  end

  defp us_date__101(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__102(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__100(rest, [], stack, context, line, offset)
  end

  defp us_date__103(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__104(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__103(rest, acc, stack, context, line, offset) do
    us_date__102(rest, acc, stack, context, line, offset)
  end

  defp us_date__104(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__105(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__103(rest, [], stack, context, line, offset)
  end

  defp us_date__106(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__107(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__105(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__107(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__90(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__108(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__108(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__85(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__85(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__109(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__109(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__110(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__58(rest, [], stack, context, line, offset)
  end

  defp us_date__111(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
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

  defp us_date__117(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__117(<<", ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__118(rest, acc, stack, context, comb__line, comb__offset + 2)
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
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__120(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__120(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__121(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__111(rest, [], stack, context, line, offset)
  end

  defp us_date__122(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__123(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__123(rest, acc, stack, context, line, offset) do
    us_date__127(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__125(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__124(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__126(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__125(rest, [], stack, context, line, offset)
  end

  defp us_date__127(rest, acc, stack, context, line, offset) do
    us_date__128(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__128(rest, acc, stack, context, line, offset) do
    us_date__145(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__130(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__131(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__130(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__126(rest, acc, stack, context, line, offset)
  end

  defp us_date__131(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__132(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__130(rest, [], stack, context, line, offset)
  end

  defp us_date__133(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__134(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__133(rest, acc, stack, context, line, offset) do
    us_date__132(rest, acc, stack, context, line, offset)
  end

  defp us_date__134(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__135(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__133(rest, [], stack, context, line, offset)
  end

  defp us_date__136(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__137(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__136(rest, acc, stack, context, line, offset) do
    us_date__135(rest, acc, stack, context, line, offset)
  end

  defp us_date__137(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__138(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__136(rest, [], stack, context, line, offset)
  end

  defp us_date__139(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__140(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__139(rest, acc, stack, context, line, offset) do
    us_date__138(rest, acc, stack, context, line, offset)
  end

  defp us_date__140(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__141(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__139(rest, [], stack, context, line, offset)
  end

  defp us_date__142(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__143(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__142(rest, acc, stack, context, line, offset) do
    us_date__141(rest, acc, stack, context, line, offset)
  end

  defp us_date__143(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__144(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__142(rest, [], stack, context, line, offset)
  end

  defp us_date__145(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__146(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__144(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__146(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__129(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__147(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__147(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__124(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__124(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__148(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__148(rest, acc, stack, context, line, offset) do
    us_date__152(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__150(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__149(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__151(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__150(rest, [], stack, context, line, offset)
  end

  defp us_date__152(rest, acc, stack, context, line, offset) do
    us_date__153(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__153(rest, acc, stack, context, line, offset) do
    us_date__170(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__155(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__156(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__155(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__151(rest, acc, stack, context, line, offset)
  end

  defp us_date__156(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__157(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__155(rest, [], stack, context, line, offset)
  end

  defp us_date__158(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__159(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__158(rest, acc, stack, context, line, offset) do
    us_date__157(rest, acc, stack, context, line, offset)
  end

  defp us_date__159(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__160(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__158(rest, [], stack, context, line, offset)
  end

  defp us_date__161(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__162(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__161(rest, acc, stack, context, line, offset) do
    us_date__160(rest, acc, stack, context, line, offset)
  end

  defp us_date__162(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__163(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__161(rest, [], stack, context, line, offset)
  end

  defp us_date__164(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__165(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__164(rest, acc, stack, context, line, offset) do
    us_date__163(rest, acc, stack, context, line, offset)
  end

  defp us_date__165(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__166(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__164(rest, [], stack, context, line, offset)
  end

  defp us_date__167(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__168(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__167(rest, acc, stack, context, line, offset) do
    us_date__166(rest, acc, stack, context, line, offset)
  end

  defp us_date__168(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__169(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__167(rest, [], stack, context, line, offset)
  end

  defp us_date__170(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__171(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__169(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__171(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__154(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__172(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__172(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__149(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__149(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__173(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__173(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__174(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__122(rest, [], stack, context, line, offset)
  end

  defp us_date__175(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__176(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__176(rest, acc, stack, context, line, offset) do
    us_date__180(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__178(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__177(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__179(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__178(rest, [], stack, context, line, offset)
  end

  defp us_date__180(rest, acc, stack, context, line, offset) do
    us_date__181(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__181(rest, acc, stack, context, line, offset) do
    us_date__198(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__183(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__184(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__183(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__179(rest, acc, stack, context, line, offset)
  end

  defp us_date__184(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__185(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__183(rest, [], stack, context, line, offset)
  end

  defp us_date__186(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__187(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__186(rest, acc, stack, context, line, offset) do
    us_date__185(rest, acc, stack, context, line, offset)
  end

  defp us_date__187(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__188(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__186(rest, [], stack, context, line, offset)
  end

  defp us_date__189(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__190(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__189(rest, acc, stack, context, line, offset) do
    us_date__188(rest, acc, stack, context, line, offset)
  end

  defp us_date__190(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__191(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__189(rest, [], stack, context, line, offset)
  end

  defp us_date__192(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__193(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__192(rest, acc, stack, context, line, offset) do
    us_date__191(rest, acc, stack, context, line, offset)
  end

  defp us_date__193(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__194(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__192(rest, [], stack, context, line, offset)
  end

  defp us_date__195(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__196(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__195(rest, acc, stack, context, line, offset) do
    us_date__194(rest, acc, stack, context, line, offset)
  end

  defp us_date__196(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__197(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__195(rest, [], stack, context, line, offset)
  end

  defp us_date__198(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__199(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__197(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__199(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__182(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__200(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__200(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__177(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__177(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__201(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__201(rest, acc, stack, context, line, offset) do
    us_date__205(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__203(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__202(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__204(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__203(rest, [], stack, context, line, offset)
  end

  defp us_date__205(rest, acc, stack, context, line, offset) do
    us_date__206(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__206(rest, acc, stack, context, line, offset) do
    us_date__223(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__208(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__209(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__208(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__204(rest, acc, stack, context, line, offset)
  end

  defp us_date__209(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__210(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__208(rest, [], stack, context, line, offset)
  end

  defp us_date__211(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__212(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__211(rest, acc, stack, context, line, offset) do
    us_date__210(rest, acc, stack, context, line, offset)
  end

  defp us_date__212(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__213(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__211(rest, [], stack, context, line, offset)
  end

  defp us_date__214(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__215(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__214(rest, acc, stack, context, line, offset) do
    us_date__213(rest, acc, stack, context, line, offset)
  end

  defp us_date__215(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__216(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__214(rest, [], stack, context, line, offset)
  end

  defp us_date__217(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__218(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__217(rest, acc, stack, context, line, offset) do
    us_date__216(rest, acc, stack, context, line, offset)
  end

  defp us_date__218(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__219(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__217(rest, [], stack, context, line, offset)
  end

  defp us_date__220(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__221(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__220(rest, acc, stack, context, line, offset) do
    us_date__219(rest, acc, stack, context, line, offset)
  end

  defp us_date__221(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__222(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__220(rest, [], stack, context, line, offset)
  end

  defp us_date__223(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__224(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__222(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__224(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__207(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__225(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__225(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__202(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__202(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__226(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__226(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__227(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__175(rest, [], stack, context, line, offset)
  end

  defp us_date__228(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__229(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__229(rest, acc, stack, context, line, offset) do
    us_date__233(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__231(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__230(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__232(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__231(rest, [], stack, context, line, offset)
  end

  defp us_date__233(rest, acc, stack, context, line, offset) do
    us_date__234(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__234(rest, acc, stack, context, line, offset) do
    us_date__251(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__236(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__237(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__236(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__232(rest, acc, stack, context, line, offset)
  end

  defp us_date__237(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__238(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__236(rest, [], stack, context, line, offset)
  end

  defp us_date__239(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__240(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__239(rest, acc, stack, context, line, offset) do
    us_date__238(rest, acc, stack, context, line, offset)
  end

  defp us_date__240(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__241(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__239(rest, [], stack, context, line, offset)
  end

  defp us_date__242(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__243(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__242(rest, acc, stack, context, line, offset) do
    us_date__241(rest, acc, stack, context, line, offset)
  end

  defp us_date__243(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__244(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__242(rest, [], stack, context, line, offset)
  end

  defp us_date__245(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__246(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__245(rest, acc, stack, context, line, offset) do
    us_date__244(rest, acc, stack, context, line, offset)
  end

  defp us_date__246(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__247(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__245(rest, [], stack, context, line, offset)
  end

  defp us_date__248(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__249(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__248(rest, acc, stack, context, line, offset) do
    us_date__247(rest, acc, stack, context, line, offset)
  end

  defp us_date__249(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__250(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__248(rest, [], stack, context, line, offset)
  end

  defp us_date__251(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__252(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__250(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__252(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__235(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__253(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__253(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__230(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__230(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__254(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__254(rest, acc, stack, context, line, offset) do
    us_date__258(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__256(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__255(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__257(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__256(rest, [], stack, context, line, offset)
  end

  defp us_date__258(rest, acc, stack, context, line, offset) do
    us_date__259(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__259(rest, acc, stack, context, line, offset) do
    us_date__276(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__261(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__262(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__261(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__257(rest, acc, stack, context, line, offset)
  end

  defp us_date__262(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__263(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__261(rest, [], stack, context, line, offset)
  end

  defp us_date__264(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__265(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__264(rest, acc, stack, context, line, offset) do
    us_date__263(rest, acc, stack, context, line, offset)
  end

  defp us_date__265(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__266(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__264(rest, [], stack, context, line, offset)
  end

  defp us_date__267(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__268(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__267(rest, acc, stack, context, line, offset) do
    us_date__266(rest, acc, stack, context, line, offset)
  end

  defp us_date__268(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__269(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__267(rest, [], stack, context, line, offset)
  end

  defp us_date__270(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__271(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__270(rest, acc, stack, context, line, offset) do
    us_date__269(rest, acc, stack, context, line, offset)
  end

  defp us_date__271(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__272(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__270(rest, [], stack, context, line, offset)
  end

  defp us_date__273(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__274(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__273(rest, acc, stack, context, line, offset) do
    us_date__272(rest, acc, stack, context, line, offset)
  end

  defp us_date__274(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__275(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__273(rest, [], stack, context, line, offset)
  end

  defp us_date__276(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__277(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__275(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__277(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__260(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__260(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__278(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__278(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__255(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__255(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__279(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__279(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__280(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__228(rest, [], stack, context, line, offset)
  end

  defp us_date__281(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__282(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__280(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__282(rest, acc, stack, context, line, offset) do
    us_date__286(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__284(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__283(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__285(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__284(rest, [], stack, context, line, offset)
  end

  defp us_date__286(rest, acc, stack, context, line, offset) do
    us_date__287(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__287(rest, acc, stack, context, line, offset) do
    us_date__304(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__289(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__290(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__289(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__285(rest, acc, stack, context, line, offset)
  end

  defp us_date__290(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__291(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__289(rest, [], stack, context, line, offset)
  end

  defp us_date__292(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__293(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__292(rest, acc, stack, context, line, offset) do
    us_date__291(rest, acc, stack, context, line, offset)
  end

  defp us_date__293(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__294(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__292(rest, [], stack, context, line, offset)
  end

  defp us_date__295(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__296(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__295(rest, acc, stack, context, line, offset) do
    us_date__294(rest, acc, stack, context, line, offset)
  end

  defp us_date__296(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__297(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__295(rest, [], stack, context, line, offset)
  end

  defp us_date__298(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__299(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__298(rest, acc, stack, context, line, offset) do
    us_date__297(rest, acc, stack, context, line, offset)
  end

  defp us_date__299(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__300(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__298(rest, [], stack, context, line, offset)
  end

  defp us_date__301(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__302(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__301(rest, acc, stack, context, line, offset) do
    us_date__300(rest, acc, stack, context, line, offset)
  end

  defp us_date__302(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__303(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__301(rest, [], stack, context, line, offset)
  end

  defp us_date__304(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__305(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__303(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__305(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__288(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__288(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__306(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__306(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__283(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__283(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__307(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__280(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__307(rest, acc, stack, context, line, offset) do
    us_date__311(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__309(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__308(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__310(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__309(rest, [], stack, context, line, offset)
  end

  defp us_date__311(rest, acc, stack, context, line, offset) do
    us_date__312(rest, [], [acc | stack], context, line, offset)
  end

  defp us_date__312(rest, acc, stack, context, line, offset) do
    us_date__329(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp us_date__314(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__315(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__314(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    us_date__310(rest, acc, stack, context, line, offset)
  end

  defp us_date__315(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__316(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__314(rest, [], stack, context, line, offset)
  end

  defp us_date__317(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__318(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__317(rest, acc, stack, context, line, offset) do
    us_date__316(rest, acc, stack, context, line, offset)
  end

  defp us_date__318(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__319(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__317(rest, [], stack, context, line, offset)
  end

  defp us_date__320(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__321(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__320(rest, acc, stack, context, line, offset) do
    us_date__319(rest, acc, stack, context, line, offset)
  end

  defp us_date__321(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__322(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__320(rest, [], stack, context, line, offset)
  end

  defp us_date__323(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__324(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__323(rest, acc, stack, context, line, offset) do
    us_date__322(rest, acc, stack, context, line, offset)
  end

  defp us_date__324(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__325(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__323(rest, [], stack, context, line, offset)
  end

  defp us_date__326(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    us_date__327(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp us_date__326(rest, acc, stack, context, line, offset) do
    us_date__325(rest, acc, stack, context, line, offset)
  end

  defp us_date__327(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__328(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    us_date__326(rest, [], stack, context, line, offset)
  end

  defp us_date__329(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__330(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__328(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__330(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__313(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__313(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    us_date__331(rest, [] ++ acc, stack, context, line, offset)
  end

  defp us_date__331(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__308(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__308(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        us_date__332(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        us_date__280(rest, acc, stack, context, line, offset)
    end
  end

  defp us_date__332(rest, acc, [_, previous_acc | stack], context, line, offset) do
    us_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp us_date__1(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp formal_date__0(rest, acc, stack, context, line, offset) do
    formal_date__277(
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

  defp formal_date__8(rest, acc, stack, context, line, offset) do
    formal_date__25(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__10(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__11(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__10(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__6(rest, acc, stack, context, line, offset)
  end

  defp formal_date__11(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__12(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__10(rest, [], stack, context, line, offset)
  end

  defp formal_date__13(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__14(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__13(rest, acc, stack, context, line, offset) do
    formal_date__12(rest, acc, stack, context, line, offset)
  end

  defp formal_date__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__15(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__13(rest, [], stack, context, line, offset)
  end

  defp formal_date__16(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__17(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__16(rest, acc, stack, context, line, offset) do
    formal_date__15(rest, acc, stack, context, line, offset)
  end

  defp formal_date__17(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__18(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__16(rest, [], stack, context, line, offset)
  end

  defp formal_date__19(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__20(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__19(rest, acc, stack, context, line, offset) do
    formal_date__18(rest, acc, stack, context, line, offset)
  end

  defp formal_date__20(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__21(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__19(rest, [], stack, context, line, offset)
  end

  defp formal_date__22(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__23(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__22(rest, acc, stack, context, line, offset) do
    formal_date__21(rest, acc, stack, context, line, offset)
  end

  defp formal_date__23(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__24(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__22(rest, [], stack, context, line, offset)
  end

  defp formal_date__25(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__26(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__24(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__26(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__9(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__9(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__27(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__27(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__4(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__4(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__28(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp formal_date__28(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__29(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__2(rest, [], stack, context, line, offset)
  end

  defp formal_date__30(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__31(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__29(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__31(rest, acc, stack, context, line, offset) do
    formal_date__35(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__33(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__32(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__34(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__33(rest, [], stack, context, line, offset)
  end

  defp formal_date__35(rest, acc, stack, context, line, offset) do
    formal_date__36(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__36(rest, acc, stack, context, line, offset) do
    formal_date__53(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__38(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__39(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__38(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__34(rest, acc, stack, context, line, offset)
  end

  defp formal_date__39(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__40(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__38(rest, [], stack, context, line, offset)
  end

  defp formal_date__41(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__42(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__41(rest, acc, stack, context, line, offset) do
    formal_date__40(rest, acc, stack, context, line, offset)
  end

  defp formal_date__42(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__43(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__41(rest, [], stack, context, line, offset)
  end

  defp formal_date__44(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__45(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__44(rest, acc, stack, context, line, offset) do
    formal_date__43(rest, acc, stack, context, line, offset)
  end

  defp formal_date__45(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__46(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__44(rest, [], stack, context, line, offset)
  end

  defp formal_date__47(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__48(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__47(rest, acc, stack, context, line, offset) do
    formal_date__46(rest, acc, stack, context, line, offset)
  end

  defp formal_date__48(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__49(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__47(rest, [], stack, context, line, offset)
  end

  defp formal_date__50(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__51(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__50(rest, acc, stack, context, line, offset) do
    formal_date__49(rest, acc, stack, context, line, offset)
  end

  defp formal_date__51(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__52(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__50(rest, [], stack, context, line, offset)
  end

  defp formal_date__53(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__54(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__52(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__54(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__37(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__37(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__55(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__55(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__32(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__32(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__56(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__29(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__56(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__57(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__30(rest, [], stack, context, line, offset)
  end

  defp formal_date__58(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__59(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__59(rest, acc, stack, context, line, offset) do
    formal_date__63(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__61(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__60(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__62(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__61(rest, [], stack, context, line, offset)
  end

  defp formal_date__63(rest, acc, stack, context, line, offset) do
    formal_date__64(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__64(rest, acc, stack, context, line, offset) do
    formal_date__81(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__66(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__67(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__66(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__62(rest, acc, stack, context, line, offset)
  end

  defp formal_date__67(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__68(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__66(rest, [], stack, context, line, offset)
  end

  defp formal_date__69(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__70(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__69(rest, acc, stack, context, line, offset) do
    formal_date__68(rest, acc, stack, context, line, offset)
  end

  defp formal_date__70(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__71(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__69(rest, [], stack, context, line, offset)
  end

  defp formal_date__72(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__73(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__72(rest, acc, stack, context, line, offset) do
    formal_date__71(rest, acc, stack, context, line, offset)
  end

  defp formal_date__73(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__74(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__72(rest, [], stack, context, line, offset)
  end

  defp formal_date__75(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__76(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__75(rest, acc, stack, context, line, offset) do
    formal_date__74(rest, acc, stack, context, line, offset)
  end

  defp formal_date__76(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__77(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__75(rest, [], stack, context, line, offset)
  end

  defp formal_date__78(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__79(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__78(rest, acc, stack, context, line, offset) do
    formal_date__77(rest, acc, stack, context, line, offset)
  end

  defp formal_date__79(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__80(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__78(rest, [], stack, context, line, offset)
  end

  defp formal_date__81(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__82(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__80(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__82(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__65(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__65(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__83(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__83(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__60(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__60(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__84(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__84(rest, acc, stack, context, line, offset) do
    formal_date__88(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp formal_date__86(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__85(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__87(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__86(rest, [], stack, context, line, offset)
  end

  defp formal_date__88(rest, acc, stack, context, line, offset) do
    formal_date__89(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__89(rest, acc, stack, context, line, offset) do
    formal_date__106(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__91(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__92(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__91(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__87(rest, acc, stack, context, line, offset)
  end

  defp formal_date__92(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__93(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__91(rest, [], stack, context, line, offset)
  end

  defp formal_date__94(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__95(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__94(rest, acc, stack, context, line, offset) do
    formal_date__93(rest, acc, stack, context, line, offset)
  end

  defp formal_date__95(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__96(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__94(rest, [], stack, context, line, offset)
  end

  defp formal_date__97(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__98(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__97(rest, acc, stack, context, line, offset) do
    formal_date__96(rest, acc, stack, context, line, offset)
  end

  defp formal_date__98(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__99(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__97(rest, [], stack, context, line, offset)
  end

  defp formal_date__100(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__101(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__100(rest, acc, stack, context, line, offset) do
    formal_date__99(rest, acc, stack, context, line, offset)
  end

  defp formal_date__101(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__102(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__100(rest, [], stack, context, line, offset)
  end

  defp formal_date__103(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__104(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__103(rest, acc, stack, context, line, offset) do
    formal_date__102(rest, acc, stack, context, line, offset)
  end

  defp formal_date__104(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__105(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__103(rest, [], stack, context, line, offset)
  end

  defp formal_date__106(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__107(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__105(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__107(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__90(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__90(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__108(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__108(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__85(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__85(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__109(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__57(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__109(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__110(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__58(rest, [], stack, context, line, offset)
  end

  defp formal_date__111(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__112(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__112(rest, acc, stack, context, line, offset) do
    formal_date__116(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__114(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__113(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__115(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__114(rest, [], stack, context, line, offset)
  end

  defp formal_date__116(rest, acc, stack, context, line, offset) do
    formal_date__117(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__117(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__118(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__117(<<", ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__118(rest, acc, stack, context, comb__line, comb__offset + 2)
  end

  defp formal_date__117(rest, _acc, stack, context, line, offset) do
    [acc | stack] = stack
    formal_date__115(rest, acc, stack, context, line, offset)
  end

  defp formal_date__118(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__119(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__119(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__113(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__113(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__120(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__110(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__120(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__121(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__111(rest, [], stack, context, line, offset)
  end

  defp formal_date__122(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__123(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__123(rest, acc, stack, context, line, offset) do
    formal_date__127(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__125(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__124(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__126(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__125(rest, [], stack, context, line, offset)
  end

  defp formal_date__127(rest, acc, stack, context, line, offset) do
    formal_date__128(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__128(rest, acc, stack, context, line, offset) do
    formal_date__145(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__130(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__131(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__130(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__126(rest, acc, stack, context, line, offset)
  end

  defp formal_date__131(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__132(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__130(rest, [], stack, context, line, offset)
  end

  defp formal_date__133(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__134(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__133(rest, acc, stack, context, line, offset) do
    formal_date__132(rest, acc, stack, context, line, offset)
  end

  defp formal_date__134(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__135(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__133(rest, [], stack, context, line, offset)
  end

  defp formal_date__136(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__137(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__136(rest, acc, stack, context, line, offset) do
    formal_date__135(rest, acc, stack, context, line, offset)
  end

  defp formal_date__137(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__138(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__136(rest, [], stack, context, line, offset)
  end

  defp formal_date__139(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__140(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__139(rest, acc, stack, context, line, offset) do
    formal_date__138(rest, acc, stack, context, line, offset)
  end

  defp formal_date__140(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__141(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__139(rest, [], stack, context, line, offset)
  end

  defp formal_date__142(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__143(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__142(rest, acc, stack, context, line, offset) do
    formal_date__141(rest, acc, stack, context, line, offset)
  end

  defp formal_date__143(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__144(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__142(rest, [], stack, context, line, offset)
  end

  defp formal_date__145(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__146(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__144(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__146(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__129(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__129(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__147(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__147(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__124(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__124(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__148(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__148(rest, acc, stack, context, line, offset) do
    formal_date__152(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__150(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__149(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__151(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__150(rest, [], stack, context, line, offset)
  end

  defp formal_date__152(rest, acc, stack, context, line, offset) do
    formal_date__153(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__153(rest, acc, stack, context, line, offset) do
    formal_date__170(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__155(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__156(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__155(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__151(rest, acc, stack, context, line, offset)
  end

  defp formal_date__156(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__157(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__155(rest, [], stack, context, line, offset)
  end

  defp formal_date__158(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__159(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__158(rest, acc, stack, context, line, offset) do
    formal_date__157(rest, acc, stack, context, line, offset)
  end

  defp formal_date__159(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__160(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__158(rest, [], stack, context, line, offset)
  end

  defp formal_date__161(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__162(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__161(rest, acc, stack, context, line, offset) do
    formal_date__160(rest, acc, stack, context, line, offset)
  end

  defp formal_date__162(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__163(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__161(rest, [], stack, context, line, offset)
  end

  defp formal_date__164(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__165(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__164(rest, acc, stack, context, line, offset) do
    formal_date__163(rest, acc, stack, context, line, offset)
  end

  defp formal_date__165(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__166(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__164(rest, [], stack, context, line, offset)
  end

  defp formal_date__167(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__168(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__167(rest, acc, stack, context, line, offset) do
    formal_date__166(rest, acc, stack, context, line, offset)
  end

  defp formal_date__168(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__169(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__167(rest, [], stack, context, line, offset)
  end

  defp formal_date__170(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__171(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__169(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__171(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__154(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__154(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__172(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__172(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__149(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__149(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__173(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__121(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__173(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__174(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__122(rest, [], stack, context, line, offset)
  end

  defp formal_date__175(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__176(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__176(rest, acc, stack, context, line, offset) do
    formal_date__180(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__178(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__177(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__179(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__178(rest, [], stack, context, line, offset)
  end

  defp formal_date__180(rest, acc, stack, context, line, offset) do
    formal_date__181(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__181(rest, acc, stack, context, line, offset) do
    formal_date__198(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__183(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__184(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__183(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__179(rest, acc, stack, context, line, offset)
  end

  defp formal_date__184(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__185(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__183(rest, [], stack, context, line, offset)
  end

  defp formal_date__186(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__187(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__186(rest, acc, stack, context, line, offset) do
    formal_date__185(rest, acc, stack, context, line, offset)
  end

  defp formal_date__187(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__188(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__186(rest, [], stack, context, line, offset)
  end

  defp formal_date__189(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__190(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__189(rest, acc, stack, context, line, offset) do
    formal_date__188(rest, acc, stack, context, line, offset)
  end

  defp formal_date__190(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__191(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__189(rest, [], stack, context, line, offset)
  end

  defp formal_date__192(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__193(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__192(rest, acc, stack, context, line, offset) do
    formal_date__191(rest, acc, stack, context, line, offset)
  end

  defp formal_date__193(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__194(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__192(rest, [], stack, context, line, offset)
  end

  defp formal_date__195(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__196(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__195(rest, acc, stack, context, line, offset) do
    formal_date__194(rest, acc, stack, context, line, offset)
  end

  defp formal_date__196(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__197(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__195(rest, [], stack, context, line, offset)
  end

  defp formal_date__198(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__199(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__197(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__199(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__182(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__182(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__200(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__200(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__177(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__177(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__201(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__201(rest, acc, stack, context, line, offset) do
    formal_date__205(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__203(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__202(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__204(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__203(rest, [], stack, context, line, offset)
  end

  defp formal_date__205(rest, acc, stack, context, line, offset) do
    formal_date__206(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__206(rest, acc, stack, context, line, offset) do
    formal_date__223(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__208(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__209(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__208(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__204(rest, acc, stack, context, line, offset)
  end

  defp formal_date__209(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__210(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__208(rest, [], stack, context, line, offset)
  end

  defp formal_date__211(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__212(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__211(rest, acc, stack, context, line, offset) do
    formal_date__210(rest, acc, stack, context, line, offset)
  end

  defp formal_date__212(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__213(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__211(rest, [], stack, context, line, offset)
  end

  defp formal_date__214(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__215(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__214(rest, acc, stack, context, line, offset) do
    formal_date__213(rest, acc, stack, context, line, offset)
  end

  defp formal_date__215(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__216(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__214(rest, [], stack, context, line, offset)
  end

  defp formal_date__217(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__218(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__217(rest, acc, stack, context, line, offset) do
    formal_date__216(rest, acc, stack, context, line, offset)
  end

  defp formal_date__218(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__219(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__217(rest, [], stack, context, line, offset)
  end

  defp formal_date__220(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__221(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__220(rest, acc, stack, context, line, offset) do
    formal_date__219(rest, acc, stack, context, line, offset)
  end

  defp formal_date__221(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__222(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__220(rest, [], stack, context, line, offset)
  end

  defp formal_date__223(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__224(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__222(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__224(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__207(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__207(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__225(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__225(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__202(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__202(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__226(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__174(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__226(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__227(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__175(rest, [], stack, context, line, offset)
  end

  defp formal_date__228(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__229(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__229(rest, acc, stack, context, line, offset) do
    formal_date__233(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__231(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__230(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__232(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__231(rest, [], stack, context, line, offset)
  end

  defp formal_date__233(rest, acc, stack, context, line, offset) do
    formal_date__234(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__234(rest, acc, stack, context, line, offset) do
    formal_date__251(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__236(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__237(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__236(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__232(rest, acc, stack, context, line, offset)
  end

  defp formal_date__237(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__238(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__236(rest, [], stack, context, line, offset)
  end

  defp formal_date__239(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__240(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__239(rest, acc, stack, context, line, offset) do
    formal_date__238(rest, acc, stack, context, line, offset)
  end

  defp formal_date__240(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__241(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__239(rest, [], stack, context, line, offset)
  end

  defp formal_date__242(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__243(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__242(rest, acc, stack, context, line, offset) do
    formal_date__241(rest, acc, stack, context, line, offset)
  end

  defp formal_date__243(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__244(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__242(rest, [], stack, context, line, offset)
  end

  defp formal_date__245(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__246(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__245(rest, acc, stack, context, line, offset) do
    formal_date__244(rest, acc, stack, context, line, offset)
  end

  defp formal_date__246(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__247(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__245(rest, [], stack, context, line, offset)
  end

  defp formal_date__248(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__249(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__248(rest, acc, stack, context, line, offset) do
    formal_date__247(rest, acc, stack, context, line, offset)
  end

  defp formal_date__249(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__250(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__248(rest, [], stack, context, line, offset)
  end

  defp formal_date__251(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__252(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__250(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__252(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__235(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__235(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__253(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__253(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__230(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__230(rest, acc, stack, context, line, offset) do
    case month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__254(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__254(rest, acc, stack, context, line, offset) do
    formal_date__255(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__255(rest, acc, stack, context, line, offset) do
    formal_date__272(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__257(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__258(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__257(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__227(rest, acc, stack, context, line, offset)
  end

  defp formal_date__258(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__256(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__259(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__257(rest, [], stack, context, line, offset)
  end

  defp formal_date__260(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__261(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__260(rest, acc, stack, context, line, offset) do
    formal_date__259(rest, acc, stack, context, line, offset)
  end

  defp formal_date__261(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__256(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__262(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__260(rest, [], stack, context, line, offset)
  end

  defp formal_date__263(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__264(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__263(rest, acc, stack, context, line, offset) do
    formal_date__262(rest, acc, stack, context, line, offset)
  end

  defp formal_date__264(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__256(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__265(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__263(rest, [], stack, context, line, offset)
  end

  defp formal_date__266(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__267(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__266(rest, acc, stack, context, line, offset) do
    formal_date__265(rest, acc, stack, context, line, offset)
  end

  defp formal_date__267(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__256(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__268(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__266(rest, [], stack, context, line, offset)
  end

  defp formal_date__269(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__270(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__269(rest, acc, stack, context, line, offset) do
    formal_date__268(rest, acc, stack, context, line, offset)
  end

  defp formal_date__270(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__256(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__271(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__269(rest, [], stack, context, line, offset)
  end

  defp formal_date__272(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__273(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__271(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__273(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__256(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__256(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__274(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__274(rest, acc, stack, context, line, offset) do
    case year4__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__275(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__227(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__275(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__1(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__276(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__228(rest, [], stack, context, line, offset)
  end

  defp formal_date__277(rest, acc, stack, context, line, offset) do
    case day__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__278(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__276(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__278(rest, acc, stack, context, line, offset) do
    formal_date__282(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__280(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__279(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__281(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__280(rest, [], stack, context, line, offset)
  end

  defp formal_date__282(rest, acc, stack, context, line, offset) do
    formal_date__283(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__283(rest, acc, stack, context, line, offset) do
    formal_date__300(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__285(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__286(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__285(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__281(rest, acc, stack, context, line, offset)
  end

  defp formal_date__286(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__284(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__287(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__285(rest, [], stack, context, line, offset)
  end

  defp formal_date__288(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__289(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__288(rest, acc, stack, context, line, offset) do
    formal_date__287(rest, acc, stack, context, line, offset)
  end

  defp formal_date__289(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__284(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__290(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__288(rest, [], stack, context, line, offset)
  end

  defp formal_date__291(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__292(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__291(rest, acc, stack, context, line, offset) do
    formal_date__290(rest, acc, stack, context, line, offset)
  end

  defp formal_date__292(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__284(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__293(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__291(rest, [], stack, context, line, offset)
  end

  defp formal_date__294(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__295(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__294(rest, acc, stack, context, line, offset) do
    formal_date__293(rest, acc, stack, context, line, offset)
  end

  defp formal_date__295(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__284(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__296(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__294(rest, [], stack, context, line, offset)
  end

  defp formal_date__297(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__298(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__297(rest, acc, stack, context, line, offset) do
    formal_date__296(rest, acc, stack, context, line, offset)
  end

  defp formal_date__298(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__284(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__299(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__297(rest, [], stack, context, line, offset)
  end

  defp formal_date__300(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__301(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__299(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__301(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__284(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__284(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__302(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__302(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__279(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__279(rest, acc, stack, context, line, offset) do
    case vocal_month__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__303(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__276(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__303(rest, acc, stack, context, line, offset) do
    formal_date__307(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__305(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__304(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__306(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__305(rest, [], stack, context, line, offset)
  end

  defp formal_date__307(rest, acc, stack, context, line, offset) do
    formal_date__308(rest, [], [acc | stack], context, line, offset)
  end

  defp formal_date__308(rest, acc, stack, context, line, offset) do
    formal_date__325(
      rest,
      [],
      [{rest, context, line, offset}, acc | stack],
      context,
      line,
      offset
    )
  end

  defp formal_date__310(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__311(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__310(rest, _acc, stack, context, line, offset) do
    [_, _, acc | stack] = stack
    formal_date__306(rest, acc, stack, context, line, offset)
  end

  defp formal_date__311(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__309(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__312(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__310(rest, [], stack, context, line, offset)
  end

  defp formal_date__313(<<"-", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__314(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__313(rest, acc, stack, context, line, offset) do
    formal_date__312(rest, acc, stack, context, line, offset)
  end

  defp formal_date__314(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__309(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__315(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__313(rest, [], stack, context, line, offset)
  end

  defp formal_date__316(<<"/", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__317(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__316(rest, acc, stack, context, line, offset) do
    formal_date__315(rest, acc, stack, context, line, offset)
  end

  defp formal_date__317(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__309(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__318(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__316(rest, [], stack, context, line, offset)
  end

  defp formal_date__319(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__320(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__319(rest, acc, stack, context, line, offset) do
    formal_date__318(rest, acc, stack, context, line, offset)
  end

  defp formal_date__320(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__309(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__321(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__319(rest, [], stack, context, line, offset)
  end

  defp formal_date__322(<<",", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    formal_date__323(rest, acc, stack, context, comb__line, comb__offset + 1)
  end

  defp formal_date__322(rest, acc, stack, context, line, offset) do
    formal_date__321(rest, acc, stack, context, line, offset)
  end

  defp formal_date__323(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__309(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__324(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    formal_date__322(rest, [], stack, context, line, offset)
  end

  defp formal_date__325(rest, acc, stack, context, line, offset) do
    case filler_separator__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__326(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__324(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__326(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__309(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__309(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc
    formal_date__327(rest, [] ++ acc, stack, context, line, offset)
  end

  defp formal_date__327(rest, acc, [_, previous_acc | stack], context, line, offset) do
    formal_date__304(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp formal_date__304(rest, acc, stack, context, line, offset) do
    case year__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        formal_date__328(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        formal_date__276(rest, acc, stack, context, line, offset)
    end
  end

  defp formal_date__328(rest, acc, [_, previous_acc | stack], context, line, offset) do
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

  defp filler_separator__0(rest, acc, stack, context, line, offset) do
    filler_separator__1(rest, [], [acc | stack], context, line, offset)
  end

  defp filler_separator__1(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    filler_separator__2(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp filler_separator__1(rest, _acc, _stack, context, line, offset) do
    {:error, "expected string \" \"", rest, context, line, offset}
  end

  defp filler_separator__2(rest, acc, stack, context, line, offset) do
    case word__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        filler_separator__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
  end

  defp filler_separator__3(<<" ", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    filler_separator__4(rest, [] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp filler_separator__3(rest, _acc, _stack, context, line, offset) do
    {:error, "expected string \" \"", rest, context, line, offset}
  end

  defp filler_separator__4(rest, user_acc, [acc | stack], context, line, offset) do
    case (case filler_word(rest, user_acc, context, line, offset) do
            {_, _, _} = res ->
              res

            {:error, reason} ->
              {:error, reason}
          end) do
      {rest, user_acc, context} when is_list(user_acc) ->
        filler_separator__5(rest, user_acc ++ acc, stack, context, line, offset)

      {:error, reason} ->
        {:error, reason, rest, context, line, offset}
    end
  end

  defp filler_separator__5(rest, acc, _stack, context, line, offset) do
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
    case ordinal_suffix__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} -> day__14(rest, acc, stack, context, line, offset)
      {:error, _, _, _, _, _} = _error -> day__12(rest, acc, stack, context, line, offset)
    end
  end

  defp day__14(rest, acc, [_, previous_acc | stack], context, line, offset) do
    day__10(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp day__10(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    day__15(
      rest,
      Enum.map(user_acc, fn var -> to_integer(var) end) ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp day__15(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    day__16(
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

  defp day__16(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp ordinal_suffix__0(rest, acc, stack, context, line, offset) do
    ordinal_suffix__1(rest, [], [acc | stack], context, line, offset)
  end

  defp ordinal_suffix__1(<<"-ий", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["-ий"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp ordinal_suffix__1(<<"-ій", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["-ій"] ++ acc, stack, context, comb__line, comb__offset + 5)
  end

  defp ordinal_suffix__1(<<".º", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, [".º"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp ordinal_suffix__1(<<"ste", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["ste"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp ordinal_suffix__1(<<"º.", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["º."] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp ordinal_suffix__1(<<":a", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, [":a"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<":e", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, [":e"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"de", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["de"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"er", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["er"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"nd", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["nd"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"rd", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["rd"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"st", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["st"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"th", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["th"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"º", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["º"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"è", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["è"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<"ú", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["ú"] ++ acc, stack, context, comb__line, comb__offset + 2)
  end

  defp ordinal_suffix__1(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["."] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp ordinal_suffix__1(<<"a", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["a"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp ordinal_suffix__1(<<"e", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["e"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp ordinal_suffix__1(<<"n", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["n"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp ordinal_suffix__1(<<"r", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["r"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp ordinal_suffix__1(<<"t", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    ordinal_suffix__2(rest, ["t"] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp ordinal_suffix__1(rest, _acc, _stack, context, line, offset) do
    {:error, "expected ordinal suffix, such as st in 1st", rest, context, line, offset}
  end

  defp ordinal_suffix__2(rest, user_acc, [acc | stack], context, line, offset) do
    case (case ordinal_word(rest, user_acc, context, line, offset) do
            {_, _, _} = res ->
              res

            {:error, reason} ->
              {:error, reason}
          end) do
      {rest, user_acc, context} when is_list(user_acc) ->
        ordinal_suffix__3(rest, user_acc ++ acc, stack, context, line, offset)

      {:error, reason} ->
        {:error, reason, rest, context, line, offset}
    end
  end

  defp ordinal_suffix__3(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp vocal_month__0(rest, acc, stack, context, line, offset) do
    vocal_month__1(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_month__1(rest, acc, stack, context, line, offset) do
    vocal_month__2(rest, [], [acc | stack], context, line, offset)
  end

  defp vocal_month__2(rest, acc, stack, context, line, offset) do
    case word__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        vocal_month__3(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = error ->
        error
    end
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
    case (case month_word(rest, user_acc, context, line, offset) do
            {_, _, _} = res ->
              res

            {:error, reason} ->
              {:error, reason}
          end) do
      {rest, user_acc, context} when is_list(user_acc) ->
        vocal_month__7(rest, user_acc ++ acc, stack, context, line, offset)

      {:error, reason} ->
        {:error, reason, rest, context, line, offset}
    end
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

  defp time__58(rest, acc, stack, context, line, offset) do
    time__63(rest, [], [{rest, context, line, offset}, acc | stack], context, line, offset)
  end

  defp time__60(rest, acc, stack, context, line, offset) do
    case unspaced_am_pm__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} ->
        time__61(rest, acc, stack, context, line, offset)

      {:error, _, _, _, _, _} = _error ->
        [_, _, acc | stack] = stack
        time__56(rest, acc, stack, context, line, offset)
    end
  end

  defp time__61(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__59(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__62(_, _, [{rest, context, line, offset} | _] = stack, _, _, _) do
    time__60(rest, [], stack, context, line, offset)
  end

  defp time__63(rest, acc, stack, context, line, offset) do
    case spaced_am_pm__0(rest, acc, [], context, line, offset) do
      {:ok, acc, rest, context, line, offset} -> time__64(rest, acc, stack, context, line, offset)
      {:error, _, _, _, _, _} = _error -> time__62(rest, acc, stack, context, line, offset)
    end
  end

  defp time__64(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__59(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__59(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    time__65(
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

  defp time__65(rest, acc, [_, previous_acc | stack], context, line, offset) do
    time__54(rest, acc ++ previous_acc, stack, context, line, offset)
  end

  defp time__54(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp unspaced_am_pm__0(rest, acc, stack, context, line, offset) do
    unspaced_am_pm__1(rest, [], [acc | stack], context, line, offset)
  end

  defp unspaced_am_pm__1(rest, acc, stack, context, line, offset) do
    unspaced_am_pm__2(rest, [], [acc | stack], context, line, offset)
  end

  defp unspaced_am_pm__2(
         <<x0::utf8, rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       )
       when x0 === 46 or x0 === 95 or (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or
              x0 === 231 or
              x0 === 233 or (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or
              x0 === 246 or
              x0 === 248 or (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or
              x0 === 269 or
              x0 === 275 or x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or
              x0 === 318 or
              x0 === 322 or x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or
              x0 === 353 or
              x0 === 363 or x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or (x0 >= 945 and x0 <= 949) or x0 === 951 or
              (x0 >= 953 and x0 <= 957) or (x0 >= 959 and x0 <= 966) or x0 === 969 or
              (x0 >= 973 and x0 <= 974) or (x0 >= 1072 and x0 <= 1092) or
              (x0 >= 1094 and x0 <= 1095) or
              x0 === 1098 or x0 === 1100 or (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or
              (x0 >= 1112 and x0 <= 1113) or x0 === 8000 or x0 === 8016 or x0 === 8020 do
    unspaced_am_pm__3(
      rest,
      [x0] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + byte_size(<<x0::utf8>>)
    )
  end

  defp unspaced_am_pm__2(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected utf8 codepoint equal to \".\" or equal to \"_\" or in the range \"a\" to \"z\" or in the range \"á\" to \"å\" or equal to \"ç\" or equal to \"é\" or in the range \"ë\" to \"í\" or in the range \"ð\" to \"ñ\" or equal to \"ó\" or equal to \"ö\" or equal to \"ø\" or in the range \"ú\" to \"þ\" or equal to \"ā\" or equal to \"ă\" or equal to \"ą\" or equal to \"č\" or equal to \"ē\" or equal to \"ė\" or equal to \"ě\" or equal to \"ğ\" or equal to \"ī\" or equal to \"ı\" or equal to \"ľ\" or equal to \"ł\" or equal to \"ń\" or equal to \"ő\" or equal to \"ř\" or equal to \"ś\" or equal to \"ş\" or equal to \"š\" or equal to \"ū\" or equal to \"ź\" or equal to \"ž\" or equal to \"ț\" or equal to \"ʼ\" or equal to \"ΐ\" or in the range \"ά\" to \"ί\" or in the range \"α\" to \"ε\" or equal to \"η\" or in the range \"ι\" to \"ν\" or in the range \"ο\" to \"φ\" or equal to \"ω\" or in the range \"ύ\" to \"ώ\" or in the range \"а\" to \"ф\" or in the range \"ц\" to \"ч\" or equal to \"ъ\" or equal to \"ь\" or in the range \"ю\" to \"я\" or equal to \"і\" or in the range \"ј\" to \"љ\" or equal to \"ὀ\" or equal to \"ὐ\" or equal to \"ὔ\"",
     rest, context, line, offset}
  end

  defp unspaced_am_pm__3(
         <<x0::utf8, rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       )
       when x0 === 46 or x0 === 95 or (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or
              x0 === 231 or
              x0 === 233 or (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or
              x0 === 246 or
              x0 === 248 or (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or
              x0 === 269 or
              x0 === 275 or x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or
              x0 === 318 or
              x0 === 322 or x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or
              x0 === 353 or
              x0 === 363 or x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or (x0 >= 945 and x0 <= 949) or x0 === 951 or
              (x0 >= 953 and x0 <= 957) or (x0 >= 959 and x0 <= 966) or x0 === 969 or
              (x0 >= 973 and x0 <= 974) or (x0 >= 1072 and x0 <= 1092) or
              (x0 >= 1094 and x0 <= 1095) or
              x0 === 1098 or x0 === 1100 or (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or
              (x0 >= 1112 and x0 <= 1113) or x0 === 8000 or x0 === 8016 or x0 === 8020 do
    unspaced_am_pm__5(
      rest,
      [x0] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + byte_size(<<x0::utf8>>)
    )
  end

  defp unspaced_am_pm__3(rest, acc, stack, context, line, offset) do
    unspaced_am_pm__4(rest, acc, stack, context, line, offset)
  end

  defp unspaced_am_pm__5(rest, acc, stack, context, line, offset) do
    unspaced_am_pm__3(rest, acc, stack, context, line, offset)
  end

  defp unspaced_am_pm__4(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    unspaced_am_pm__6(
      rest,
      [List.to_string(:lists.reverse(user_acc))] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp unspaced_am_pm__6(rest, user_acc, [acc | stack], context, line, offset) do
    case (case day_period_word(rest, user_acc, context, line, offset) do
            {_, _, _} = res ->
              res

            {:error, reason} ->
              {:error, reason}
          end) do
      {rest, user_acc, context} when is_list(user_acc) ->
        unspaced_am_pm__7(rest, user_acc ++ acc, stack, context, line, offset)

      {:error, reason} ->
        {:error, reason, rest, context, line, offset}
    end
  end

  defp unspaced_am_pm__7(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end

  defp spaced_am_pm__0(rest, acc, stack, context, line, offset) do
    spaced_am_pm__1(rest, [], [acc | stack], context, line, offset)
  end

  defp spaced_am_pm__1(rest, acc, stack, context, line, offset) do
    spaced_am_pm__2(rest, [], [acc | stack], context, line, offset)
  end

  defp spaced_am_pm__2(<<x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 === 95 or (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or
              x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    spaced_am_pm__3(
      rest,
      [x0] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + byte_size(<<x0::utf8>>)
    )
  end

  defp spaced_am_pm__2(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected utf8 codepoint equal to \"_\" or in the range \"a\" to \"z\" or in the range \"á\" to \"å\" or equal to \"ç\" or equal to \"é\" or in the range \"ë\" to \"í\" or in the range \"ð\" to \"ñ\" or equal to \"ó\" or equal to \"ö\" or equal to \"ø\" or in the range \"ú\" to \"þ\" or equal to \"ā\" or equal to \"ă\" or equal to \"ą\" or equal to \"č\" or equal to \"ē\" or equal to \"ė\" or equal to \"ě\" or equal to \"ğ\" or equal to \"ī\" or equal to \"ı\" or equal to \"ľ\" or equal to \"ł\" or equal to \"ń\" or equal to \"ő\" or equal to \"ř\" or equal to \"ś\" or equal to \"ş\" or equal to \"š\" or equal to \"ū\" or equal to \"ź\" or equal to \"ž\" or equal to \"ț\" or equal to \"ʼ\" or equal to \"ΐ\" or in the range \"ά\" to \"ί\" or in the range \"α\" to \"ε\" or equal to \"η\" or in the range \"ι\" to \"ν\" or in the range \"ο\" to \"φ\" or equal to \"ω\" or in the range \"ύ\" to \"ώ\" or in the range \"а\" to \"ф\" or in the range \"ц\" to \"ч\" or equal to \"ъ\" or equal to \"ь\" or in the range \"ю\" to \"я\" or equal to \"і\" or in the range \"ј\" to \"љ\" or equal to \"ὀ\" or equal to \"ὐ\" or equal to \"ὔ\"",
     rest, context, line, offset}
  end

  defp spaced_am_pm__3(<<x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 === 95 or (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or
              x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    spaced_am_pm__5(
      rest,
      [x0] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + byte_size(<<x0::utf8>>)
    )
  end

  defp spaced_am_pm__3(rest, acc, stack, context, line, offset) do
    spaced_am_pm__4(rest, acc, stack, context, line, offset)
  end

  defp spaced_am_pm__5(rest, acc, stack, context, line, offset) do
    spaced_am_pm__3(rest, acc, stack, context, line, offset)
  end

  defp spaced_am_pm__4(
         <<". ", x0::utf8, rest::binary>>,
         acc,
         stack,
         context,
         comb__line,
         comb__offset
       )
       when x0 === 95 or (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or
              x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    spaced_am_pm__6(
      rest,
      [x0, ". "] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + 2 + byte_size(<<x0::utf8>>)
    )
  end

  defp spaced_am_pm__4(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected string \". \", followed by utf8 codepoint equal to \"_\" or in the range \"a\" to \"z\" or in the range \"á\" to \"å\" or equal to \"ç\" or equal to \"é\" or in the range \"ë\" to \"í\" or in the range \"ð\" to \"ñ\" or equal to \"ó\" or equal to \"ö\" or equal to \"ø\" or in the range \"ú\" to \"þ\" or equal to \"ā\" or equal to \"ă\" or equal to \"ą\" or equal to \"č\" or equal to \"ē\" or equal to \"ė\" or equal to \"ě\" or equal to \"ğ\" or equal to \"ī\" or equal to \"ı\" or equal to \"ľ\" or equal to \"ł\" or equal to \"ń\" or equal to \"ő\" or equal to \"ř\" or equal to \"ś\" or equal to \"ş\" or equal to \"š\" or equal to \"ū\" or equal to \"ź\" or equal to \"ž\" or equal to \"ț\" or equal to \"ʼ\" or equal to \"ΐ\" or in the range \"ά\" to \"ί\" or in the range \"α\" to \"ε\" or equal to \"η\" or in the range \"ι\" to \"ν\" or in the range \"ο\" to \"φ\" or equal to \"ω\" or in the range \"ύ\" to \"ώ\" or in the range \"а\" to \"ф\" or in the range \"ц\" to \"ч\" or equal to \"ъ\" or equal to \"ь\" or in the range \"ю\" to \"я\" or equal to \"і\" or in the range \"ј\" to \"љ\" or equal to \"ὀ\" or equal to \"ὐ\" or equal to \"ὔ\"",
     rest, context, line, offset}
  end

  defp spaced_am_pm__6(<<x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when x0 === 95 or (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or
              x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    spaced_am_pm__8(
      rest,
      [x0] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + byte_size(<<x0::utf8>>)
    )
  end

  defp spaced_am_pm__6(rest, acc, stack, context, line, offset) do
    spaced_am_pm__7(rest, acc, stack, context, line, offset)
  end

  defp spaced_am_pm__8(rest, acc, stack, context, line, offset) do
    spaced_am_pm__6(rest, acc, stack, context, line, offset)
  end

  defp spaced_am_pm__7(<<".", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    spaced_am_pm__9(rest, ["."] ++ acc, stack, context, comb__line, comb__offset + 1)
  end

  defp spaced_am_pm__7(<<rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    spaced_am_pm__9(rest, [] ++ acc, stack, context, comb__line, comb__offset)
  end

  defp spaced_am_pm__9(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    spaced_am_pm__10(
      rest,
      [List.to_string(:lists.reverse(user_acc))] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp spaced_am_pm__10(rest, user_acc, [acc | stack], context, line, offset) do
    case (case day_period_word(rest, user_acc, context, line, offset) do
            {_, _, _} = res ->
              res

            {:error, reason} ->
              {:error, reason}
          end) do
      {rest, user_acc, context} when is_list(user_acc) ->
        spaced_am_pm__11(rest, user_acc ++ acc, stack, context, line, offset)

      {:error, reason} ->
        {:error, reason, rest, context, line, offset}
    end
  end

  defp spaced_am_pm__11(rest, acc, _stack, context, line, offset) do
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

  defp timezone__3(<<"-02/-01", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["-02/-01"] ++ acc, stack, context, comb__line, comb__offset + 7)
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

  defp timezone__3(<<"pst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["pst"] ++ acc, stack, context, comb__line, comb__offset + 3)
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

  defp timezone__3(<<"mst", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["mst"] ++ acc, stack, context, comb__line, comb__offset + 3)
  end

  defp timezone__3(<<"msk", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["msk"] ++ acc, stack, context, comb__line, comb__offset + 3)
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

  defp timezone__3(<<"est", rest::binary>>, acc, stack, context, comb__line, comb__offset) do
    timezone__4(rest, ["est"] ++ acc, stack, context, comb__line, comb__offset + 3)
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

  defp word__0(rest, acc, stack, context, line, offset) do
    word__1(rest, [], [acc | stack], context, line, offset)
  end

  defp word__1(<<x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    word__2(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + byte_size(<<x0::utf8>>))
  end

  defp word__1(rest, _acc, _stack, context, line, offset) do
    {:error,
     "expected utf8 codepoint in the range \"a\" to \"z\" or in the range \"á\" to \"å\" or equal to \"ç\" or equal to \"é\" or in the range \"ë\" to \"í\" or in the range \"ð\" to \"ñ\" or equal to \"ó\" or equal to \"ö\" or equal to \"ø\" or in the range \"ú\" to \"þ\" or equal to \"ā\" or equal to \"ă\" or equal to \"ą\" or equal to \"č\" or equal to \"ē\" or equal to \"ė\" or equal to \"ě\" or equal to \"ğ\" or equal to \"ī\" or equal to \"ı\" or equal to \"ľ\" or equal to \"ł\" or equal to \"ń\" or equal to \"ő\" or equal to \"ř\" or equal to \"ś\" or equal to \"ş\" or equal to \"š\" or equal to \"ū\" or equal to \"ź\" or equal to \"ž\" or equal to \"ț\" or equal to \"ʼ\" or equal to \"ΐ\" or in the range \"ά\" to \"ί\" or in the range \"α\" to \"ε\" or equal to \"η\" or in the range \"ι\" to \"ν\" or in the range \"ο\" to \"φ\" or equal to \"ω\" or in the range \"ύ\" to \"ώ\" or in the range \"а\" to \"ф\" or in the range \"ц\" to \"ч\" or equal to \"ъ\" or equal to \"ь\" or in the range \"ю\" to \"я\" or equal to \"і\" or in the range \"ј\" to \"љ\" or equal to \"ὀ\" or equal to \"ὐ\" or equal to \"ὔ\"",
     rest, context, line, offset}
  end

  defp word__2(<<x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    word__4(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + byte_size(<<x0::utf8>>))
  end

  defp word__2(rest, acc, stack, context, line, offset) do
    word__3(rest, acc, stack, context, line, offset)
  end

  defp word__4(rest, acc, stack, context, line, offset) do
    word__2(rest, acc, stack, context, line, offset)
  end

  defp word__3(rest, acc, stack, context, line, offset) do
    word__6(rest, [], [{rest, acc, context, line, offset} | stack], context, line, offset)
  end

  defp word__6(<<"-", x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    word__7(
      rest,
      [x0, "-"] ++ acc,
      stack,
      context,
      comb__line,
      comb__offset + 1 + byte_size(<<x0::utf8>>)
    )
  end

  defp word__6(rest, acc, stack, context, line, offset) do
    word__5(rest, acc, stack, context, line, offset)
  end

  defp word__7(<<x0::utf8, rest::binary>>, acc, stack, context, comb__line, comb__offset)
       when (x0 >= 97 and x0 <= 122) or (x0 >= 225 and x0 <= 229) or x0 === 231 or x0 === 233 or
              (x0 >= 235 and x0 <= 237) or (x0 >= 240 and x0 <= 241) or x0 === 243 or x0 === 246 or
              x0 === 248 or
              (x0 >= 250 and x0 <= 254) or x0 === 257 or x0 === 259 or x0 === 261 or x0 === 269 or
              x0 === 275 or
              x0 === 279 or x0 === 283 or x0 === 287 or x0 === 299 or x0 === 305 or x0 === 318 or
              x0 === 322 or
              x0 === 324 or x0 === 337 or x0 === 345 or x0 === 347 or x0 === 351 or x0 === 353 or
              x0 === 363 or
              x0 === 378 or x0 === 382 or x0 === 539 or x0 === 700 or x0 === 912 or
              (x0 >= 940 and x0 <= 943) or
              (x0 >= 945 and x0 <= 949) or x0 === 951 or (x0 >= 953 and x0 <= 957) or
              (x0 >= 959 and x0 <= 966) or x0 === 969 or (x0 >= 973 and x0 <= 974) or
              (x0 >= 1072 and x0 <= 1092) or (x0 >= 1094 and x0 <= 1095) or x0 === 1098 or
              x0 === 1100 or
              (x0 >= 1102 and x0 <= 1103) or x0 === 1110 or (x0 >= 1112 and x0 <= 1113) or
              x0 === 8000 or
              x0 === 8016 or x0 === 8020 do
    word__9(rest, [x0] ++ acc, stack, context, comb__line, comb__offset + byte_size(<<x0::utf8>>))
  end

  defp word__7(rest, acc, stack, context, line, offset) do
    word__8(rest, acc, stack, context, line, offset)
  end

  defp word__9(rest, acc, stack, context, line, offset) do
    word__7(rest, acc, stack, context, line, offset)
  end

  defp word__5(_, _, [{rest, acc, context, line, offset} | stack], _, _, _) do
    word__10(rest, acc, stack, context, line, offset)
  end

  defp word__8(
         inner_rest,
         inner_acc,
         [{rest, acc, context, line, offset} | stack],
         inner_context,
         inner_line,
         inner_offset
       ) do
    _ = {rest, acc, context, line, offset}

    word__6(
      inner_rest,
      [],
      [{inner_rest, inner_acc ++ acc, inner_context, inner_line, inner_offset} | stack],
      inner_context,
      inner_line,
      inner_offset
    )
  end

  defp word__10(rest, user_acc, [acc | stack], context, line, offset) do
    _ = user_acc

    word__11(
      rest,
      [List.to_string(:lists.reverse(user_acc))] ++ acc,
      stack,
      context,
      line,
      offset
    )
  end

  defp word__11(rest, acc, _stack, context, line, offset) do
    {:ok, acc, rest, context, line, offset}
  end
end
