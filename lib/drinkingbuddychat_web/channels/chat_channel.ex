defmodule DrinkingbuddychatWeb.ChatChannel do
  alias Drinkingbuddychat.Messages.Message
  alias DrinkingbuddychatWeb.MessageJSON
  alias DrinkingbuddychatWeb.Endpoint
  use DrinkingbuddychatWeb, :channel

  @impl true
  def join("chat", _payload, socket), do: {:ok, socket}

  @impl true
  def handle_in("dm:new", %{"to" => to, "body" => body}, %{assigns: %{current_user_sub: from }} = socket) when is_binary(from) do
    body = String.trim(to_string(body || ""))

    cond do
      is_nil(to) or to == "" -> {:reply, {:error, %{reason: :missing_to}}, socket}
      body == "" -> {:reply, {:error, %{reason: :emplty_message}}, socket}
      true ->
        #create_message
        message = %Message {
          chat_id: "test",
          chat_participant_id: from,
          content: body,
          id: "new_id",
          created_at: DateTime.utc_now()
        }

        payload = MessageJSON.show(message)

        Endpoint.broadcast("user:#{from}", "message:created", payload)
        push(socket, "message:created", payload)

        {:reply, {:ok, payload}, socket}
    end
  end
end
