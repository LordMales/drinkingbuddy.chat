defmodule Drinkingbuddychat.AuthToken do
  use Joken.Config, default_signer: nil

  add_hook(JokenJwks, strategy: Drinkingbuddychat.AuthJWKS)

  @impl true
  def token_config do
    issuer = get_config!(:issuer)
    audience = get_config!(:audience)

    require Logger

    Logger.debug("In token config... \n    issuer: #{issuer}\n    audience: #{audience}")

    default_claims(skip: [:aud], default_exp: 0, default_iss: issuer)
    |> add_claim("iss", nil, &(&1 == issuer))
    |> add_claim("aud", nil, fn
      claim when is_binary(claim) -> claim == audience
      claim when is_list(claim) -> audience in claim
      _ -> false
    end)
  end

  defp get_config!(key) when is_atom(key) do
    Application.fetch_env!(:drinkingbuddychat, Drinkingbuddychat.Auth) |> Keyword.fetch!(key)
  end
end
