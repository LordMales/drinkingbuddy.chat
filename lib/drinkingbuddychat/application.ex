defmodule Drinkingbuddychat.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      DrinkingbuddychatWeb.Telemetry,
      Drinkingbuddychat.Repo,
      {DNSCluster, query: Application.get_env(:drinkingbuddychat, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Drinkingbuddychat.PubSub},
      # Start a worker by calling: Drinkingbuddychat.Worker.start_link(arg)
      # {Drinkingbuddychat.Worker, arg},
      # Start to serve requests, typically the last entry
      {Finch, name: DrinkingbuddychatFinch},
      Drinkingbuddychat.AuthJWKS,
      DrinkingbuddychatWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Drinkingbuddychat.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    DrinkingbuddychatWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
