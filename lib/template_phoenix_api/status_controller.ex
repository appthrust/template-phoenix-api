defmodule TemplatePhoenixAPI.StatusController do
  use Phoenix.Controller, formats: [:json]

  def index(conn, _params) do
    json(conn, %{
      service: "phoenix-api",
      databaseConfigured: System.get_env("DATABASE_URL") != nil
    })
  end
end
