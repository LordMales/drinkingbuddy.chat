defmodule Drinkingbuddychat.AuthHelpers do
  import Plug.Conn
  require Logger

  def require_claim(conn, field) when is_binary(field) do
    with %{claims: claims} <- conn.assigns.current_user,
         value when not is_nil(value) <- claims[field] do
      value
    else
      _ -> conn |> send_resp(401, "Unauthorized") |> halt
    end
  end

  def require_sub(conn) do
    case conn.assigns.current_user do
      %{sub: sub} ->
        Logger.debug("In require sub: #{sub}\n")
        sub

      _ ->
        conn |> send_resp(401, "Unauthorized") |> halt
    end
  end
end
