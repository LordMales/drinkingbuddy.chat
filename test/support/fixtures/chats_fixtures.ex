defmodule Drinkingbuddychat.ChatsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Drinkingbuddychat.Chats` context.
  """

  @doc """
  Generate a chat.
  """
  def chat_fixture(attrs \\ %{}) do
    {:ok, chat} =
      attrs
      |> Enum.into(%{
        title: "some title"
      })
      |> Drinkingbuddychat.Chats.create_chat()

    chat
  end
end
