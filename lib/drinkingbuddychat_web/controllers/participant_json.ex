defmodule DrinkingbuddychatWeb.ParticipantJSON do
  alias Drinkingbuddychat.Participants.Participant

  @doc """
  Renders a list of participants.
  """
  def index(%{participants: participants}) do
    %{data: for(participant <- participants, do: data(participant))}
  end

  @doc """
  Renders a single participant.
  """
  def show(%{participant: participant}) do
    %{data: data(participant)}
  end

  defp data(%Participant{} = participant) do
    %{
      id: participant.id,
      user_id: participant.user_id
    }
  end
end
