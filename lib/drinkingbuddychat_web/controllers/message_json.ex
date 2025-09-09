defmodule DrinkingbuddychatWeb.MessageJSON do
  alias Drinkingbuddychat.Messages.Message

  @doc """
  Renders a list of messages.
  """
  def index(%{messages: messages}) do
    for(message <- messages, do: data(message))
  end

  @doc """
  Renders a single message.
  """
  def show(%{message: message}) do
    data(message)
  end

  def show(%Message{} = message), do: data(message)

  defp data(%Message{} = message) do
    %{
      id: message.id,
      chatParticipantId: message.chat_participant_id,
      content: message.content,
      createdAt: message.created_at |> to_string(),
      chatId: message.chat_id,
      isSender: :false
    }
  end
end
