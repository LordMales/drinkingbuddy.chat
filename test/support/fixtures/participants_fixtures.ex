defmodule Drinkingbuddychat.ParticipantsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Drinkingbuddychat.Participants` context.
  """

  @doc """
  Generate a participant.
  """
  def participant_fixture(attrs \\ %{}) do
    {:ok, participant} =
      attrs
      |> Enum.into(%{
        user_id: "some user_id"
      })
      |> Drinkingbuddychat.Participants.create_participant()

    participant
  end
end
