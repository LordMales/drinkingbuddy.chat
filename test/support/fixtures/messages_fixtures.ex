defmodule Drinkingbuddychat.MessagesFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Drinkingbuddychat.Messages` context.
  """

  @doc """
  Generate a message.
  """
  def message_fixture(attrs \\ %{}) do
    {:ok, message} =
      attrs
      |> Enum.into(%{
        content: "some content",
        user_id: "some user_id"
      })
      |> Drinkingbuddychat.Messages.create_message()

    message
  end

  @doc """
  Generate a message.
  """
  def message_fixture(attrs \\ %{}) do
    {:ok, message} =
      attrs
      |> Enum.into(%{
        body: "some body"
      })
      |> Drinkingbuddychat.Messages.create_message()

    message
  end
end
