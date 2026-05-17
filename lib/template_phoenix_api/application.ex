defmodule TemplatePhoenixAPI.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      TemplatePhoenixAPI.Endpoint
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: TemplatePhoenixAPI.Supervisor)
  end
end
