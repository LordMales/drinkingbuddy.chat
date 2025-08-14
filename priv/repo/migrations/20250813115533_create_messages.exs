defmodule Drinkingbuddychat.Repo.Migrations.CreateMessages do
  use Ecto.Migration

  def change do
    create table(:messages, prefix: "chat") do
      add :userId, :string
      add :content, :string
      add :receiverId, :string

      timestamps(type: :utc_datetime)
    end
  end
end
