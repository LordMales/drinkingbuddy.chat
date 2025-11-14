defmodule Drinkingbuddychat.Participants.Participant do
  use Ecto.Schema
  import Ecto.Changeset

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  schema "participants" do
    field :user_id, :string
    field :chat_id, :binary_id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(participant, attrs) do
    participant
    |> cast(attrs, [:user_id])
    |> validate_required([:user_id])
  end
end
