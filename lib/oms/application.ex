defmodule OMS.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      OMSWeb.Telemetry,
      OMS.Repo,
      {DNSCluster, query: Application.get_env(:oms, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: OMS.PubSub},
      # Start a worker by calling: OMS.Worker.start_link(arg)
      # {OMS.Worker, arg},
      # Start to serve requests, typically the last entry
      OMSWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: OMS.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    OMSWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
