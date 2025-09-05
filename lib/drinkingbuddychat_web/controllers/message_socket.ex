defmodule DrinkingbuddychatWeb.MessageSocket do
  alias Drinkingbuddychat.Users.User
  alias Drinkingbuddychat.Users
  alias Drinkingbuddychat.AuthToken
  use Phoenix.Socket

  require Logger

  channel "user:*", DrinkingbuddychatWeb.InboxChannel
  channel "chat", DrinkingbuddychatWeb.ChatChannel

  @impl true
  def connect(%{"token" => token_param}, socket, _connect_info) do
    token = strip_bearer(token_param)

    with {:ok, claims} <- AuthToken.verify_and_validate(token),
    sub when is_binary(sub) <- subject_from_claims(claims),
    {:ok, user} <- fetch_user(sub) do
      {
        :ok,
        socket
        |> assign(:current_user, user.id)
        |> assign(:current_user_sub, sub)
        |> assign(:cliams, claims)
      }
    else
      {:error, reason} ->
        Logger.warning("Socket auth failed: #{inspect(reason)}")
        :error

      _ -> :error
    end
  end

  @impl true
  def id(%{assigns: %{current_user_sub: sub}}), do: "users_socket:#{sub}"
  def id(_), do: nil

  # -- helpers --

  @spec strip_bearer(binary()) :: binary()
  defp strip_bearer("Bearer " <> t), do: t
  defp strip_bearer(t), do: t

  @spec subject_from_claims(Joken.claims()) :: binary() | nil
  defp subject_from_claims(%{"kinde_subject" => s}) when is_binary(s), do: s
  defp subject_from_claims(%{"sub" => s}) when is_binary(s), do: s
  defp subject_from_claims(_), do: nil

  @spec fetch_user(binary()) :: {:ok, %User{}} | {:error, any()}
  defp fetch_user(sub) when is_binary(sub) do
    case Users.user_by_subject(sub) do
      %User{} = user -> {:ok, user}
      nil -> {:error, :not_found}
    end
  end
end
