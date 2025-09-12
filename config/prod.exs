import Config

# Configures Swoosh API Client
config :swoosh, api_client: Swoosh.ApiClient.Req

# Disable Swoosh Local Memory Storage
config :swoosh, local: false

# Do not print debug messages in production
config :logger, level: :info

config :drinkingbuddychat, Drinkingbuddychat.Auth,
  issuer: "https://drinkingbuddy.kinde.com",
  audience: "drinkingbuddy.kinde.prod"

config :drinkingbuddychat, DrinkingbuddychatWeb.Endpoint,
  # keep adapter here too if not already
  force_ssl: [hsts: true, rewrite_on: [:x_forwarded_proto], exclude: ["/socket/websocket"]],
  check_origin: ["//*.manuelgraf.at"]

# Runtime production configuration, including reading
# of environment variables, is done on config/runtime.exs.
