defmodule DrinkingbuddychatWeb.MessageSocket do
  alias Drinkingbuddychat.Participants.Participant
  alias Drinkingbuddychat.AuthToken
  alias Drinkingbuddychat.Participants
  use Phoenix.Socket

  require Logger

  channel "user:*", DrinkingbuddychatWeb.InboxChannel
  channel "chat", DrinkingbuddychatWeb.ChatChannel

  @impl true
  def connect(%{"token" => token_param}, socket, _connect_info) do
    token = strip_bearer(token_param)

    with {:ok, claims} <- AuthToken.verify_and_validate(token),
         sub when is_binary(sub) <- subject_from_claims(claims),
         {:ok, user} <- fetch_participant(sub) do
      {
        :ok,
        socket
        |> assign(:current_user, user.id)
        |> assign(:current_user_sub, sub)
        |> assign(:claims, claims)
      }
    else
      {:error, reason} ->
        Logger.warning("Socket auth failed: #{inspect(reason)}")
        :error

      _ ->
        :error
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

  @spec fetch_participant(binary()) :: {:ok, %Participant{}} | {:error, any()}
  defp fetch_participant(user_id) when is_binary(user_id) do
    case Participants.get_participant_by_kinde_subject() do
      %Participant{} = user -> {:ok, user}
      nil -> {:error, :not_found}
    end
  end
end
