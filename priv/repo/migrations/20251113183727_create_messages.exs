defmodule Drinkingbuddychat.Repo.Migrations.CreateMessages do
  use Ecto.Migration

  def change do
    create table(:messages, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :body, :string
      add :sender_id, references(:participants, on_delete: :nothing, type: :binary_id)
      add :chat_id, references(:chats, on_delete: :nothing, type: :binary_id)

      timestamps(type: :utc_datetime)
    end

    create index(:messages, [:sender_id])
    create index(:messages, [:chat_id])
  end
end
