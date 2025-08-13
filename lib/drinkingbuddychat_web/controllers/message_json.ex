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

  defp data(%Message{} = message) do
    %{
      id: message.id,
      user_id: message.userId,
      content: message.content,
      receiver_id: message.receiverId
    }
  end
end
