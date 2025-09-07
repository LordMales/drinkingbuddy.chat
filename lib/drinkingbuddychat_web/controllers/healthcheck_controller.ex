defmodule DrinkingbuddychatWeb.HealthcheckController do
  use DrinkingbuddychatWeb, :controller

  def index(conn, _params), do: conn |> json(:ok)
end
