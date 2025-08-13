defmodule Drinkingbuddychat.Messages.Message do
  use Ecto.Schema
  import Ecto.Changeset

  schema "messages" do
    field :userId, :string
    field :content, :string
    field :receiverId, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(message, attrs) do
    message
    |> cast(attrs, [:userId, :content, :receiverId])
    |> validate_required([:userId, :content, :receiverId])
  end
end
