defmodule DrinkingbuddychatWeb.MessageController do
  use DrinkingbuddychatWeb, :controller
  require Logger

  alias Drinkingbuddychat.Messages

  action_fallback DrinkingbuddychatWeb.FallbackController

  def index(conn, _params) do
    subject = Drinkingbuddychat.AuthHelpers.require_sub(conn)
    Logger.debug("User: #{inspect(subject)}\n")

    messages = Messages.list_messages()
    render(conn, :index, messages: messages)
  end

  # def create(
  #       conn,
  #       %{"content" => _, "userId" => _, "receiverId" => _} = body
  #     ) do
  #   with {:ok, %Message{} = message} <- Messages.create_message(body) do
  #     conn
  #     |> put_status(:created)
  #     |> put_resp_header("location", ~p"/api/messages/#{message}")
  #     |> render(:show, message: message)
  #   end
  # end

  # def show(conn, %{"id" => id}) do
  #   message = Messages.get_message!(id)
  #   render(conn, :show, message: message)
  # end

  # def update(conn, %{"id" => id, "message" => message_params}) do
  #   message = Messages.get_message!(id)

  #   with {:ok, %Message{} = message} <- Messages.update_message(message, message_params) do
  #     render(conn, :show, message: message)
  #   end
  # end

  # def delete(conn, %{"id" => id}) do
  #   message = Messages.get_message!(id)

  #   with {:ok, %Message{}} <- Messages.delete_message(message) do
  #     send_resp(conn, :no_content, "")
  #   end
  # end
end
