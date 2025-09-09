defmodule Drinkingbuddychat.Messages.Message do
  use Ecto.Schema
  import Ecto.Changeset

  require Logger

  @primary_key {:id, :binary_id, autogenerate: true, source: :Id}
  @foreign_key_type :binary_id

  schema "Messages" do
    field :chat_id, :binary_id, source: :ChatId
    field :chat_participant_id, :binary_id, source: :ChatParticipantId
    field :content, :string, source: :Content
    field :created_at, :utc_datetime, source: :CreatedAt
  end

  @doc false
  def changeset(message, attrs) do
    Logger.debug("Message in change set: #{inspect(message)}")
    Logger.debug("Attributes in change set: #{inspect(attrs)}")

    message
    |> cast(attrs, [:chat_id, :content, :chat_participant_id, :created_at])
    |> validate_required([:chat_id, :content, :chat_participant_id, :created_at])
  end
end
