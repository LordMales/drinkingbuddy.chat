defmodule PostlerChatWeb.HealthcheckController do
  alias PostlerChat.Messages
  use PostlerChatWeb, :controller

  def index(conn, _params), do: conn |> send_resp(200, "ok")

  def check_conn(conn, _params) do
    _messages = Messages.list_messages()
    conn |> json(:ok)
  end
end
