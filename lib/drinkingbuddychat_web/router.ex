defmodule DrinkingbuddychatWeb.Router do
  use DrinkingbuddychatWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  pipeline :auth do
    plug DrinkingbuddychatWeb.AuthPlug
  end

  scope "/api", DrinkingbuddychatWeb do
    #pipe_through [:api]
    pipe_through [:api, :auth]
    resources "/messages", MessageController, except: [:new, :edit]
    match :options, "/messages", MessageController, :options
    match :get, "/messages/getForChat/:chatId", MessageController, :getForChat
  end

  scope "/", DrinkingbuddychatWeb do
    get "/health", HealthcheckController, :index
  end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:drinkingbuddychat, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through [:fetch_session, :protect_from_forgery]

      live_dashboard "/dashboard", metrics: DrinkingbuddychatWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
