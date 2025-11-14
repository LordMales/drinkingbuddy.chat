defmodule PostlerChat.Repo do
  use Ecto.Repo,
    otp_app: :postler_chat,
    adapter: Ecto.Adapters.Postgres

  # @impl true
  # def default_options(_op), do: [prefix: "chat"]
end
