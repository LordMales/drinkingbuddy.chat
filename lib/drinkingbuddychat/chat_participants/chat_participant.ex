defmodule Drinkingbuddychat.ChatParticipants.ChatParticipant do
  use Ecto.Schema

  @primary_key {:id, :binary_id, autogenerate: true, source: :Id}
  @foreign_key_type :binary_id

  schema "ChatParticipants" do
    field :user_id, :binary_id, source: :UserId
    field :chat_id, :binary_id, source: :ChatId
  end
end
