defmodule Drinkingbuddychat.Repo do
  use Ecto.Repo,
    otp_app: :drinkingbuddychat,
    adapter: Ecto.Adapters.Postgres

  # @impl true
  # def default_options(_op), do: [prefix: "chat"]
end
