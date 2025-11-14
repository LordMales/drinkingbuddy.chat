defmodule PostlerChat.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      PostlerChatWeb.Telemetry,
      PostlerChat.Repo,
      {DNSCluster, query: Application.get_env(:postler_chat, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: PostlerChat.PubSub},
      # Start a worker by calling: PostlerChat.Worker.start_link(arg)
      # {PostlerChat.Worker, arg},
      # Start to serve requests, typically the last entry
      {Finch, name: PostlerChatFinch},
      PostlerChat.AuthJWKS,
      PostlerChatWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: PostlerChat.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    PostlerChatWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
