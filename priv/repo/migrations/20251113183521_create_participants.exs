defmodule Drinkingbuddychat.Repo.Migrations.CreateParticipants do
  use Ecto.Migration

  def change do
    create table(:participants, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :user_id, :string, null: false
      add :chat_id, references(:chats, on_delete: :nothing, type: :binary_id)

      timestamps(type: :utc_datetime)
    end

    create index(:participants, [:chat_id])
    create index(:participants, [:user_id])
    create index(:participants, [:user_id, :chat_id])
  end
end
