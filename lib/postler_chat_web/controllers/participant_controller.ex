defmodule PostlerChatWeb.ParticipantController do
  use PostlerChatWeb, :controller

  alias PostlerChat.Participants
  alias PostlerChat.Participants.Participant

  action_fallback PostlerChatWeb.FallbackController

  def index(conn, _params) do
    participants = Participants.list_participants()
    render(conn, :index, participants: participants)
  end

  def create(conn, %{"participant" => participant_params}) do
    with {:ok, %Participant{} = participant} <- Participants.create_participant(participant_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/participants/#{participant}")
      |> render(:show, participant: participant)
    end
  end

  def show(conn, %{"id" => id}) do
    participant = Participants.get_participant!(id)
    render(conn, :show, participant: participant)
  end

  def update(conn, %{"id" => id, "participant" => participant_params}) do
    participant = Participants.get_participant!(id)

    with {:ok, %Participant{} = participant} <- Participants.update_participant(participant, participant_params) do
      render(conn, :show, participant: participant)
    end
  end

  def delete(conn, %{"id" => id}) do
    participant = Participants.get_participant!(id)

    with {:ok, %Participant{}} <- Participants.delete_participant(participant) do
      send_resp(conn, :no_content, "")
    end
  end
end
