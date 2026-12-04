import Config

config :elixir, :time_zone_database, Tz.TimeZoneDatabase

config :date_time_parser, locales: [:en, :fr, :de, :es, :pt, :it, :nl]
