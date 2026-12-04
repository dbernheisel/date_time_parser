import Config

config :elixir, :time_zone_database, Tz.TimeZoneDatabase

# Every locale, so that test/date_time_parser/locale_vocabulary_test.exs covers each of them, and
# the rest of the suite runs with all of them active.
config :date_time_parser, locales: :all
