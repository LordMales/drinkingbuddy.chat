defmodule DrinkingbuddychatWeb.InboxChannel do
  use DrinkingbuddychatWeb, :channel

  require Logger

  @impl true
  def join("user:" <> id, _payload, %{assigns: %{current_user_sub: user}} = socket) when id == user do
    {:ok, socket}
  end

  def join(_, _, _) do
    { :error, :could_not_join }
  end
end
