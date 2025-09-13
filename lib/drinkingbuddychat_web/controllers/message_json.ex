defmodule DrinkingbuddychatWeb.MessageJSON do
  alias Drinkingbuddychat.Messages.MessageDto
  alias Drinkingbuddychat.Messages.Message

  @doc """
  Renders a list of messages.
  """
  def index(%{messages: messages}) do
    for(message <- messages, do: data(message))
  end

  def index([%MessageDto{}] = messages) do
    for(message <- messages, do: data(message))
  end

  @doc """
  Renders a single message.
  """
  def show(%{message: message}) do
    data(message)
  end

  def show(%Message{} = message), do: data(message)
  def show(%MessageDto{} = message), do: data(message)

  def show(%Message{} = message, sender_name) when is_binary(sender_name),
    do: data(message, sender_name)

  defp data(%Message{} = message) do
    %{
      id: message.id,
      chatParticipantId: message.chat_participant_id,
      content: message.content,
      createdAt: message.created_at |> to_string(),
      chatId: message.chat_id,
      isSender: false
    }
  end

  defp data(%MessageDto{} = message) do
    %{
      id: message.id,
      chatParticipantId: message.chat_participant_id,
      content: message.content,
      createdAt: message.created_at |> to_string(),
      chatId: message.chat_id,
      isSender: message.is_sender,
      senderName: message.sender_name
    }
  end

  defp data(%Message{} = message, sender_name) when is_binary(sender_name) do
    %{
      id: message.id,
      chatParticipantId: message.chat_participant_id,
      content: message.content,
      createdAt: message.created_at |> to_string(),
      chatId: message.chat_id,
      isSender: false,
      senderName: sender_name
    }
  end
end
