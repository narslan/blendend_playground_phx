# This file is responsible for configuring your application
# and its dependencies with the aid of the Config module.
#
# This configuration file is loaded before any dependency and
# is restricted to this project.

# General application configuration
import Config

config :blendend_playground_phx,
  generators: [timestamp_type: :utc_datetime]

config :blendend_font,
  font_paths: ["priv/latin_fonts", "priv/han_fonts"],
  include_system_fonts: false

# Configure the endpoint
config :blendend_playground_phx, BlendendPlaygroundPhxWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: BlendendPlaygroundPhxWeb.ErrorHTML, json: BlendendPlaygroundPhxWeb.ErrorJSON],
    layout: false
  ],
  pubsub_server: BlendendPlaygroundPhx.PubSub,
  live_view: [signing_salt: "1UBeu5lR"]

# Configure esbuild (the version is required)
config :esbuild,
  version: "0.25.4",
  blendend_playground_phx: [
    args:
      ~w(js/app.js css/app.css --bundle --target=es2022 --outdir=../priv/static/assets --external:/fonts/* --external:/images/* --alias:@=.),
    cd: Path.expand("../assets", __DIR__),
    env: %{"NODE_PATH" => [Path.expand("../deps", __DIR__), Mix.Project.build_path()]}
  ]

# Configure Elixir's Logger
config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

# Use Jason for JSON parsing in Phoenix
config :phoenix, :json_library, Jason

# Import environment specific config. This must remain at the bottom
# of this file so it overrides the configuration defined above.
import_config "#{config_env()}.exs"
