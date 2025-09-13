defmodule DrinkingbuddychatWeb.ChatChannel do
  alias DrinkingbuddychatWeb.ChangesetJSON
  alias Drinkingbuddychat.ChatParticipants
  alias Drinkingbuddychat.Messages
  alias Drinkingbuddychat.Messages.Message
  alias DrinkingbuddychatWeb.MessageJSON
  alias DrinkingbuddychatWeb.Endpoint
  use DrinkingbuddychatWeb, :channel

  require Logger

  @impl true
  def join("chat", _payload, socket), do: {:ok, socket}

  @impl true
  def handle_in("dm:new", %{"chatId" => chat_id, "body" => body}, %{assigns: %{current_user_sub: from }} = socket) when is_binary(from) do
    body = String.trim(to_string(body || ""))

    cond do
      is_nil(chat_id) or chat_id == "" -> {:reply, {:error, %{reason: :missing_to}}, socket}
      body == "" -> {:reply, {:error, %{reason: :emplty_message}}, socket}
      true ->

        { sender_id, sender_name } = ChatParticipants.by_kinde_subject_and_chat_id(from, chat_id)
        receiver_subjects = ChatParticipants.get_receiver(chat_id, sender_id)

        message = %{
          chat_id: chat_id,
          chat_participant_id: sender_id,
          content: body,
          created_at: DateTime.utc_now()
        }

        Logger.debug("Message: #{inspect(message)}")

        with {:ok, created_message} <- Messages.create_message(message) do
          payload = MessageJSON.show(created_message, sender_name)

          Enum.each(receiver_subjects, fn subject ->
            Logger.debug("subject: #{subject}")
            Endpoint.broadcast("user:#{subject}", "message:created", payload)
          end)

          payload = %{ payload | isSender: true }
          push(socket, "message:created", payload)
          {:reply, {:ok, payload}, socket}
        else
          {:error, changeset} -> {:reply, {:error, ChangesetJSON.error(changeset)}, socket}
          other -> {:reply, {:error, inspect(other)}, socket}
        end

    end
  end
end
