defmodule PostlerChat.AuthJWKS do
  require Logger
  use JokenJwks.DefaultStrategyTemplate

  def init_opts(_opts) do
    issuer =
      Application.fetch_env!(:postler_chat, PostlerChat.Auth)
      |> Keyword.fetch!(:issuer)

    Logger.debug("In init opts...\n    issuer: #{issuer}")

    [
      jwks_url: "#{issuer}/.well-known/jwks.json",
      refresh_interval: 60_000
    ]
  end
end
