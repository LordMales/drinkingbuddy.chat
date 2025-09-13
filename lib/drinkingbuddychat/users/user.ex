defmodule Drinkingbuddychat.Users.User do
  use Ecto.Schema

  @primary_key {:id, :binary_id, autogenerate: true, source: :Id}
  @foreign_key_type :binary_id

  schema "Users" do
    field :kinde_subject, :string, source: :KindeSubject
    field :display_name, :string,  source: :DisplayName
  end
end
