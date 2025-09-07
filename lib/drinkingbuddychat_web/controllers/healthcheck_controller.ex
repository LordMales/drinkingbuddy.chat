defmodule DrinkingbuddychatWeb.HealthcheckController do
  alias Drinkingbuddychat.Messages
  use DrinkingbuddychatWeb, :controller

  def index(conn, _params), do: conn |> send_resp(200, "ok")

  def check_conn(conn, _params) do
    _messages = Messages.list_messages()
    conn |> json(:ok)
  end
end
