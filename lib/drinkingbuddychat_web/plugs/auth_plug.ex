defmodule DrinkingbuddychatWeb.AuthPlug do
  import Plug.Conn
  require Logger
  alias Drinkingbuddychat.AuthToken

  def init(opts), do: opts

  def call(conn, _opts) do
    with [token] <- get_req_header(conn, "authorization"),
         {:ok, claims} <- clean_token(token) |> AuthToken.verify_and_validate() do
      assign(conn, :current_user, %{
        sub: claims["sub"],
        claims: claims
      })
    else
      {:error, reason} ->
        Logger.warning("JWT verification failed: #{inspect(reason)}")
        conn |> send_resp(401, "Unauthorized") |> halt()

      _ ->
        conn |> send_resp(401, "Unauthorized") |> halt()
    end
  end

  defp clean_token(token) when is_binary(token) do
    String.split(token, " ")
    |> Enum.at(1)
  end
end
