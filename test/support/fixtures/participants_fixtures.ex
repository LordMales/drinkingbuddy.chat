defmodule PostlerChat.ParticipantsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `PostlerChat.Participants` context.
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
      |> PostlerChat.Participants.create_participant()

    participant
  end
end
